package com.summerproject.common;

import java.io.Serializable;
import java.time.LocalDateTime;

public class VisitEvent implements Serializable {
    private Long productId;
    private String productName;
    private LocalDateTime visitedAt;

    public VisitEvent() { }

    public VisitEvent(Long productId, String productName, LocalDateTime visitedAt) {
        this.productId = productId;
        this.productName = productName;
        this.visitedAt = visitedAt;
    }

    public Long getProductId() { return productId; }
    public void setProductId(Long productId) { this.productId = productId; }
    public String getProductName() { return productName; }
    public void setProductName(String productName) { this.productName = productName; }
    public LocalDateTime getVisitedAt() { return visitedAt; }
    public void setVisitedAt(LocalDateTime visitedAt) { this.visitedAt = visitedAt; }
}
