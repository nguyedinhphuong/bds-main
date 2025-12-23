package com.javaweb.batdongsan.model.request;

import lombok.*;
import lombok.experimental.FieldDefaults;

@Data
@NoArgsConstructor
@AllArgsConstructor
@Builder
@FieldDefaults(level = AccessLevel.PRIVATE)
public class BinFilterRequest {
    String keyword;
    Long typeId;
    Long categoryId;
    String city;
    String district;
    Integer daysUntilExpiry;
}
