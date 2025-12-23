package com.javaweb.batdongsan.model.response;

import lombok.*;
import lombok.experimental.FieldDefaults;

import java.math.BigDecimal;
import java.time.LocalDateTime;

@Data
@NoArgsConstructor
@AllArgsConstructor
@Builder
@FieldDefaults(level = AccessLevel.PRIVATE)
public class BinResponse {
    Long id;
    String title;
    String address;
    String city;
    String district;
    BigDecimal price;
    Float area;

    String categoryName;
    String typeName;
    String approvalStatusName;

    String thumbnailUrl;

    String deletedBy;
    LocalDateTime deletedDate;
    String deletionReason;

    LocalDateTime expiryDate;
    Integer daysRemaining;
    Boolean isExpiringSoon;
}