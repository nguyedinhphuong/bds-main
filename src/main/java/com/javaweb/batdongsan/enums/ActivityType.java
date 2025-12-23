package com.javaweb.batdongsan.enums;

import lombok.Getter;

@Getter
public enum ActivityType {

    CREATE("Thêm mới dữ liệu"),
    UPDATE("Cập nhật dữ liệu"),
    DELETE("Xóa dữ liệu"),
    VIEW("Xem dữ liệu"),
    APPROVE("Phê duyệt"),
    REJECT("Từ chối"),
    LOGIN("Đăng nhập"),
    LOGOUT("Đăng xuất"),
    SYSTEM("Tác vụ hệ thống"),
    OTHER("Khác"),
    CUSTOM("Khách hàng"),
    LOGIN_FAILED("Đăng nhập thất bại");

    private final String label;

    ActivityType(String label) {
        this.label = label;
    }
}
