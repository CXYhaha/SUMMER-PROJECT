package com.summerproject.product.entity;

import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;

@TableName("shangpinxinxi")
public class Product {
    @TableId
    private Long id;
    private String shangpinbianhao;
    private String shangpinmingcheng;
    private String shangpinleixing;
    private String tupian;
    private Float price;

    public Long getId() { return id; }
    public void setId(Long id) { this.id = id; }
    public String getShangpinbianhao() { return shangpinbianhao; }
    public void setShangpinbianhao(String value) { this.shangpinbianhao = value; }
    public String getShangpinmingcheng() { return shangpinmingcheng; }
    public void setShangpinmingcheng(String value) { this.shangpinmingcheng = value; }
    public String getShangpinleixing() { return shangpinleixing; }
    public void setShangpinleixing(String value) { this.shangpinleixing = value; }
    public String getTupian() { return tupian; }
    public void setTupian(String tupian) { this.tupian = tupian; }
    public Float getPrice() { return price; }
    public void setPrice(Float price) { this.price = price; }
}
