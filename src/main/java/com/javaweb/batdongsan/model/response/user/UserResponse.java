package com.javaweb.batdongsan.model.response.user;

import com.javaweb.batdongsan.model.response.role.RoleResponse;
import lombok.*;
import lombok.experimental.FieldDefaults;

import java.time.LocalDateTime;
import java.util.Set;

@Data
@NoArgsConstructor
@AllArgsConstructor
@Builder
@FieldDefaults(level = AccessLevel.PRIVATE)
public class UserResponse {
    Long id;
    String name;
    String phone;
    String email;
    Set<RoleResponse> roles;
    LocalDateTime createdDate;
    LocalDateTime modifiedDate;
    Boolean active;

}
