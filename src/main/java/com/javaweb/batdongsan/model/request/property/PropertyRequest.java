package com.javaweb.batdongsan.model.request.property;

import com.fasterxml.jackson.annotation.JsonProperty;
import com.javaweb.batdongsan.enums.Furniture;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import lombok.*;
import lombok.experimental.FieldDefaults;
import org.springframework.web.multipart.MultipartFile;

import java.math.BigDecimal;
import java.util.List;

@Data
@NoArgsConstructor
@AllArgsConstructor
@Builder
@FieldDefaults(level = AccessLevel.PRIVATE)
public class PropertyRequest {
    // ====== Thông tin cơ bản ======
    String title;
    String description;
    BigDecimal price;
    Float area;
    String address;
    String city;
    String district;

    Long cityId;
    Long districtId;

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

    // ====== Liên kết ======
    Long categoryId; // ID loại bất động sản
    Long typeId; // ID loại hình (bán/thuê)
    Long statusId; // ID trạng thái
    Long projectId; // ID dự án (nếu có)

    // ====== Hình ảnh ======
    MultipartFile[] images;
}