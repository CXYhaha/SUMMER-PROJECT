package com.summerproject.product.service;

import com.fasterxml.jackson.core.type.TypeReference;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.summerproject.common.ProductDto;
import com.summerproject.common.VisitEvent;
import com.summerproject.product.config.RabbitConfig;
import com.summerproject.product.entity.Product;
import com.summerproject.product.mapper.ProductMapper;
import org.springframework.amqp.rabbit.core.RabbitTemplate;
import org.springframework.data.redis.core.StringRedisTemplate;
import org.springframework.stereotype.Service;

import java.time.Duration;
import java.time.LocalDateTime;
import java.util.List;
import java.util.stream.Collectors;

@Service
public class ProductCatalogService {
    private static final String CACHE_KEY = "summerproject:products:all";
    private final ProductMapper productMapper;
    private final StringRedisTemplate redisTemplate;
    private final RabbitTemplate rabbitTemplate;
    private final ObjectMapper objectMapper;

    public ProductCatalogService(ProductMapper productMapper, StringRedisTemplate redisTemplate,
                                 RabbitTemplate rabbitTemplate, ObjectMapper objectMapper) {
        this.productMapper = productMapper;
        this.redisTemplate = redisTemplate;
        this.rabbitTemplate = rabbitTemplate;
        this.objectMapper = objectMapper;
    }

    public CatalogResult listProducts() {
        String cached = null;
        boolean redisAvailable = true;
        try {
            cached = redisTemplate.opsForValue().get(CACHE_KEY);
        } catch (Exception ignored) {
            redisAvailable = false;
        }
        if (cached != null) {
            try {
                return new CatalogResult(objectMapper.readValue(cached, new TypeReference<List<ProductDto>>() { }), "Redis");
            } catch (Exception ignored) { }
        }
        List<ProductDto> products = productMapper.selectList(null).stream().map(this::toDto).collect(Collectors.toList());
        try {
            redisTemplate.opsForValue().set(CACHE_KEY, objectMapper.writeValueAsString(products), Duration.ofMinutes(10));
        } catch (Exception ignored) {
            redisAvailable = false;
        }
        return new CatalogResult(products, redisAvailable ? "MySQL + MyBatis Plus" : "MySQL + MyBatis Plus（Redis 未启动）");
    }

    public boolean publishVisit(Long id) {
        Product product = productMapper.selectById(id);
        if (product == null) return false;
        rabbitTemplate.convertAndSend(RabbitConfig.EVENT_EXCHANGE, RabbitConfig.VISIT_ROUTING_KEY,
                new VisitEvent(product.getId(), product.getShangpinmingcheng(), LocalDateTime.now()));
        return true;
    }

    private ProductDto toDto(Product product) {
        ProductDto dto = new ProductDto();
        dto.setId(product.getId());
        dto.setProductNo(product.getShangpinbianhao());
        dto.setName(product.getShangpinmingcheng());
        dto.setType(product.getShangpinleixing());
        dto.setPicture(product.getTupian());
        dto.setPrice(product.getPrice());
        return dto;
    }

    public static class CatalogResult {
        private final List<ProductDto> items;
        private final String source;
        public CatalogResult(List<ProductDto> items, String source) { this.items = items; this.source = source; }
        public List<ProductDto> getItems() { return items; }
        public String getSource() { return source; }
    }
}
