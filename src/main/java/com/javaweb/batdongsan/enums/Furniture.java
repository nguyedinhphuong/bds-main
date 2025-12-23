package com.javaweb.batdongsan.enums;
/**
 * Mức độ nội thất của bất động sản.
 */
public enum Furniture {
    TRONG("Trống"),
    CO_BAN("Cơ bản"),
    DAY_DU("Đầy đủ");

    private final String label;

    Furniture(String label) {
        this.label = label;
    }
    public String getLabel() {
        return label;
    }
}
