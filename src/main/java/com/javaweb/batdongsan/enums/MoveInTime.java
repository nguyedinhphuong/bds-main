package com.javaweb.batdongsan.enums;

/**
 * Thời gian có thể vào ở của bất động sản cho thuê.
 */
public enum MoveInTime {
    NGAY("Ngay"),
    SAU_1_TUAN("Sau 1 tuần"),
    SAU_1_THANG("Sau 1 tháng"),
    THOA_THUAN("Thỏa thuận");

    private final String label;

    MoveInTime(String label) {
        this.label = label;
    }

    public String getLabel() {
        return label;
    }
}
