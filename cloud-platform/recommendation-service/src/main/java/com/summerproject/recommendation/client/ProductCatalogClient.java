package com.summerproject.recommendation.client;

import com.summerproject.common.ProductDto;
import org.springframework.cloud.openfeign.FeignClient;
import org.springframework.web.bind.annotation.GetMapping;

import java.util.List;

@FeignClient(name = "product-service", url = "${product.service.url:}")
public interface ProductCatalogClient {
    @GetMapping("/internal/products")
    List<ProductDto> products();
}
