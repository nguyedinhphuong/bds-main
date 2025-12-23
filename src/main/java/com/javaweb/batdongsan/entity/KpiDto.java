package com.javaweb.batdongsan.entity;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@AllArgsConstructor
@NoArgsConstructor
public class KpiDto {

    private String label;
    private String value;
    private Double percent;
    private String status;
    private String iconCode;
}
