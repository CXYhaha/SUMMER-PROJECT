package com.summerproject.product.controller;

import com.summerproject.common.ProductDto;
import com.summerproject.product.service.ProductCatalogService;
import org.springframework.amqp.AmqpException;
import org.springframework.http.HttpStatus;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

@RestController
public class ProductController {
    private static final Logger log = LoggerFactory.getLogger(ProductController.class);
    private final ProductCatalogService catalogService;

    public ProductController(ProductCatalogService catalogService) { this.catalogService = catalogService; }

    @GetMapping("/products")
    public Map<String, Object> products() {
        ProductCatalogService.CatalogResult result = catalogService.listProducts();
        Map<String, Object> response = new LinkedHashMap<>();
        response.put("success", true);
        response.put("service", "product-service");
        response.put("cacheSource", result.getSource());
        response.put("items", result.getItems());
        return response;
    }

    @GetMapping("/internal/products")
    public List<ProductDto> internalProducts() { return catalogService.listProducts().getItems(); }

    @PostMapping("/products/{id}/visit")
    public ResponseEntity<Map<String, Object>> visit(@PathVariable Long id) {
        Map<String, Object> response = new LinkedHashMap<>();
        try {
            boolean published = catalogService.publishVisit(id);
            response.put("success", published);
            response.put("message", published ? "访问事件已发送到 RabbitMQ" : "商品不存在");
            response.put("eventBus", "RabbitMQ");
            return published ? ResponseEntity.ok(response) : ResponseEntity.notFound().build();
        } catch (AmqpException exception) {
            log.warn("RabbitMQ visit event publish failed", exception);
            response.put("success", false);
            response.put("message", "RabbitMQ 尚未连接，请先启动消息队列");
            response.put("eventBus", "RabbitMQ");
            return ResponseEntity.status(HttpStatus.SERVICE_UNAVAILABLE).body(response);
        }
    }

    @GetMapping("/health/demo")
    public Map<String, String> health() {
        Map<String, String> result = new LinkedHashMap<>();
        result.put("service", "product-service");
        result.put("database", "MySQL / MyBatis Plus");
        result.put("cache", "Redis");
        result.put("messageQueue", "RabbitMQ");
        return result;
    }
}
