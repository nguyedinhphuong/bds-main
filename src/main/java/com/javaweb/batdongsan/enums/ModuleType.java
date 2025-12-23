package com.javaweb.batdongsan.enums;

import lombok.Getter;

@Getter
public enum ModuleType {

    PROPERTY("Bất động sản"),
    PROJECT("Dự án"),
    CUSTOMER("Khách hàng"),
    TRANSACTION("Giao dịch"),
    CONTRACT("Hợp đồng"),
    SYSTEM("Hệ thống"),
    OTHER("Khác"),
    AUTH("Quyền");
    private final String label;

    ModuleType(String label) {
        this.label = label;
    }
}
