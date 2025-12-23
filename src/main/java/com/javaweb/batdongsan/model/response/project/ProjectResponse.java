package com.javaweb.batdongsan.model.response.project;

import lombok.*;
import lombok.experimental.FieldDefaults;

import java.time.LocalDate;

@Data
@NoArgsConstructor
@AllArgsConstructor
@FieldDefaults(level = AccessLevel.PRIVATE)
public class ProjectResponse {
    Long id;
    String name;
    String description;
    String location;
    String investor;
    LocalDate startDate;
    LocalDate endDate;
    String createdBy;
    String userName;
}