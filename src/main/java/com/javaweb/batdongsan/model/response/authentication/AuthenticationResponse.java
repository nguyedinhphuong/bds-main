package com.javaweb.batdongsan.model.response.authentication;

import com.javaweb.batdongsan.model.response.user.UserResponse;
import lombok.*;
import lombok.experimental.FieldDefaults;

import java.util.List;

@Data
@NoArgsConstructor
@AllArgsConstructor
@Builder
@FieldDefaults(level = AccessLevel.PRIVATE)
public class AuthenticationResponse {
    String token;
    boolean authenticated;
    List<String> roles;

    Long userId;

    private UserResponse user;
}
