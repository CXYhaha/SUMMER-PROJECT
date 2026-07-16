package com.summerproject.common;

import java.io.Serializable;

public class ProductDto implements Serializable {
    private Long id;
    private String productNo;
    private String name;
    private String type;
    private String picture;
    private Float price;

    public Long getId() { return id; }
    public void setId(Long id) { this.id = id; }
    public String getProductNo() { return productNo; }
    public void setProductNo(String productNo) { this.productNo = productNo; }
    public String getName() { return name; }
    public void setName(String name) { this.name = name; }
    public String getType() { return type; }
    public void setType(String type) { this.type = type; }
    public String getPicture() { return picture; }
    public void setPicture(String picture) { this.picture = picture; }
    public Float getPrice() { return price; }
    public void setPrice(Float price) { this.price = price; }
}
