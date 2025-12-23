package com.javaweb.batdongsan.model.request;

import jakarta.validation.constraints.*;
import lombok.*;
import lombok.experimental.FieldDefaults;

import java.math.BigDecimal;

@Data
@NoArgsConstructor
@AllArgsConstructor
@Builder
@FieldDefaults(level = AccessLevel.PRIVATE)
public class AiSuggestRequest {

    // Thông tin cơ bản
    @NotNull(message = "Giá không được để trống")
    @DecimalMin(value = "0.0", inclusive = false, message = "Giá phải lớn hơn 0")
    BigDecimal price;

    @NotNull(message = "Diện tích không được để trống")
    @DecimalMin(value = "0.0", inclusive = false, message = "Diện tích phải lớn hơn 0")
    Float area;

    @NotBlank(message = "Địa chỉ không được để trống")
    String address;

    @NotBlank(message = "Thành phố không được để trống")
    String city;

    @NotBlank(message = "Quận/Huyện không được để trống")
    String district;

    @NotBlank(message = "Loại hình không được để trống")
    String categoryName;

    // Thông tin chi tiết (tùy chọn)
    @Min(value = 0, message = "Số phòng ngủ không được âm")
    Integer room;

    @Min(value = 0, message = "Số phòng tắm không được âm")
    Integer bathroom;

    @Min(value = 0, message = "Số tầng không được âm")
    Integer floorCount;

    String direction;
    String balconyDirection;

    @DecimalMin(value = "0.0", message = "Độ rộng đường không được âm")
    Float roadWidth;

    @DecimalMin(value = "0.0", message = "Chiều rộng mặt tiền không được âm")
    Float frontWidth;

    // Loại BĐS
    String typeName;
    String statusName;
    String projectName;
    String furniture;

    // Giá dịch vụ (cho thuê)
    String electricPrice;
    String waterPrice;
    String internetPrice;

    String userName;
    String userEmail;
    String userPhone;

}