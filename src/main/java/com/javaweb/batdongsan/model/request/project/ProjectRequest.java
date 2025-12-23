package com.javaweb.batdongsan.model.request.project;

import lombok.*;
import lombok.experimental.FieldDefaults;

import java.time.LocalDate;

@Data
@NoArgsConstructor
@AllArgsConstructor
@FieldDefaults(level = AccessLevel.PRIVATE)
public class ProjectRequest {
    String name;
    String description;
    String location;
    String investor;
    LocalDate startDate;
    LocalDate endDate;
    Long userId;
}
