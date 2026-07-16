package com.summerproject.recommendation.controller;

import com.summerproject.common.ProductDto;
import com.summerproject.recommendation.client.ProductCatalogClient;
import com.summerproject.recommendation.service.VisitEventConsumer;
import org.springframework.data.redis.core.StringRedisTemplate;
import org.springframework.data.redis.core.ZSetOperations;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;

import java.util.*;

@RestController
public class RecommendationController {
    private final ProductCatalogClient productClient;
    private final StringRedisTemplate redisTemplate;

    public RecommendationController(ProductCatalogClient productClient, StringRedisTemplate redisTemplate) {
        this.productClient = productClient;
        this.redisTemplate = redisTemplate;
    }

    @GetMapping("/recommendations/top")
    public Map<String, Object> top() {
        List<ProductDto> catalog = productClient.products();
        Set<ZSetOperations.TypedTuple<String>> values;
        boolean redisAvailable = true;
        try {
            values = redisTemplate.opsForZSet().reverseRangeWithScores(VisitEventConsumer.RANKING_KEY, 0, 4);
        } catch (Exception ignored) {
            values = Collections.emptySet();
            redisAvailable = false;
        }
        List<Map<String, Object>> ranking = new ArrayList<>();
        if (values != null) {
            for (ZSetOperations.TypedTuple<String> value : values) {
                String[] parts = Objects.requireNonNull(value.getValue()).split("\\|", 2);
                Map<String, Object> row = new LinkedHashMap<>();
                row.put("productId", Long.valueOf(parts[0]));
                row.put("productName", parts.length > 1 ? parts[1] : "");
                row.put("visits", value.getScore() == null ? 0 : value.getScore().longValue());
                ranking.add(row);
            }
        }
        Map<String, Object> response = new LinkedHashMap<>();
        response.put("success", true);
        response.put("service", "recommendation-service");
        response.put("serviceCall", "OpenFeign + Nacos -> product-service");
        response.put("catalogSizeFromFeign", catalog.size());
        response.put("rankingSource", redisAvailable ? "RabbitMQ consumer -> Redis ZSet" : "Redis 未启动");
        response.put("ranking", ranking);
        return response;
    }

    @GetMapping("/health/demo")
    public Map<String, String> health() {
        Map<String, String> result = new LinkedHashMap<>();
        result.put("service", "recommendation-service");
        result.put("rpc", "OpenFeign");
        result.put("discovery", "Nacos");
        result.put("consumer", "RabbitMQ");
        return result;
    }
}
