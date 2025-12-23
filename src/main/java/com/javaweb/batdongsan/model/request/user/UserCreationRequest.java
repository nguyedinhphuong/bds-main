package com.javaweb.batdongsan.model.request.user;

import jakarta.validation.constraints.Size;
import lombok.*;
import lombok.experimental.FieldDefaults;

import java.util.Set;

@Data
@NoArgsConstructor
@AllArgsConstructor
@Builder
@FieldDefaults(level = AccessLevel.PRIVATE)
public class UserCreationRequest {
    @Size(min = 3, message = "USERNAME_PASSWORD_INVALID")
    String name;

    @Size(min = 3, message = "USERNAME_PASSWORD_INVALID")
    String password;
    String phone;
    String email;

    Set<Long> roleIds;
}
