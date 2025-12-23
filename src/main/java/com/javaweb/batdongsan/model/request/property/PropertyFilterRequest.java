package com.javaweb.batdongsan.model.request.property;

import lombok.Data;

import java.math.BigDecimal;

@Data
public class PropertyFilterRequest {

    Long categoryId;
    Long typeId;
    Long statusId;
    Long projectId;

    Long cityId;
    Long districtId;

    String city;
    String district;

    BigDecimal priceFrom;
    BigDecimal priceTo;

    Float areaFrom;
    Float areaTo;

    String createdBy;
    String keyword;

}
