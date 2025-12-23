package com.javaweb.batdongsan.model.response.property;

import com.javaweb.batdongsan.enums.Furniture;
import com.javaweb.batdongsan.model.response.property_status.PropertyStatusResponse;
import lombok.*;
import lombok.experimental.FieldDefaults;

import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.List;

@Data
@NoArgsConstructor
@AllArgsConstructor
@Builder
@FieldDefaults(level = AccessLevel.PRIVATE)
public class PropertyResponse {
    // ====== ID ======
    Long id;

    // ====== Thông tin cơ bản ======
    String title;
    String description;
    BigDecimal price;
    Float area;
    String address;
    String city;
    String district;

    // ====== Thông tin chi tiết ======
    Integer room; // Số phòng ngủ
    Integer bathroom; // Số phòng tắm
    Integer floorCount; // Số tầng
    String direction; // Hướng nhà
    String balconyDirection; // Hướng ban công

    Float roadWidth; // Đường vào (m)
    Float frontWidth; // Mặt tiền (m)

    String electricPrice; // Mức giá điện
    String waterPrice; // Mức giá nước
    String internetPrice; // Mức giá internet

    // ====== Thông tin liên hệ ======
    String contactName; // Tên người hoặc sàn liên hệ
    String contactPhone; // Số điện thoại
    String contactEmail; // Email

    // ====== Nội thất ======
    Furniture furniture; // Enum: TRONG, CO_BAN, DAY_DU
    String furnitureLabel; // Label của furniture để hiển thị

    // ====== Thông tin liên kết (tên) ======
    String categoryName; // Tên loại BĐS
    String typeName; // Tên loại hình
    String statusName; // Tên trạng thái
    String projectName; // Tên dự án

    // ====== Thông tin người đăng ======
    Long userId; // ID người đăng
    String userName; // Tên người đăng

    // ====== Audit fields ======
    String createdBy;
    LocalDateTime createdDate;
    String modifiedBy;
    LocalDateTime modifiedDate;

    // ====== Hình ảnh ======
    List<String> imageUrls = new ArrayList<>();

    private PropertyStatusResponse approvalStatus; // Trạng thái phê duyệt
    private String rejectReason; // Lý do từ chối
    private LocalDateTime approvedDate; // Ngày phê duyệt
    private String approvedBy; // Admin đã duyệt
    private LocalDateTime submittedDate; // Ngày submit
}