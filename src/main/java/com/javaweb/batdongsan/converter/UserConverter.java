package com.javaweb.batdongsan.converter;

import com.javaweb.batdongsan.entity.Role;
import com.javaweb.batdongsan.entity.User;
import com.javaweb.batdongsan.model.request.user.RegisterRequest;
import com.javaweb.batdongsan.model.request.user.UserCreationRequest;
import com.javaweb.batdongsan.model.request.user.UserUpdateRequest;
import com.javaweb.batdongsan.model.response.role.RoleResponse;
import com.javaweb.batdongsan.model.response.user.UserResponse;
import com.javaweb.batdongsan.repository.UserRepository;
import org.modelmapper.ModelMapper;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Component;

import java.util.Set;
import java.util.stream.Collectors;

@Component
public class UserConverter {
    @Autowired
    private ModelMapper modelMapper;


    @Autowired
    private PasswordEncoder passwordEncoder;



    public UserResponse toResponse(User user){
        UserResponse.UserResponseBuilder builder = UserResponse.builder()
                .id(user.getId())
                .name(user.getName())
                .phone(user.getPhone())
                .email(user.getEmail())
                .createdDate(user.getCreatedDate())
                .modifiedDate(user.getModifiedDate())
                .active(user.getActive());
        if (user.getUserRoles() != null) {
            Set<RoleResponse> roles = user.getUserRoles().stream()
                    .map(userRole -> userRole.getRole())
                    .map(this::toRoleResponse)
                    .collect(Collectors.toSet());

            builder.roles(roles);
        } else {
            builder.roles(Set.of());
        }
        return builder.build();
    }
    private RoleResponse toRoleResponse(Role role) {
        if (role == null) {
            return null;
        }
        return RoleResponse.builder()
                .id(role.getId())
                .code(role.getCode())
                .roleName(role.getRoleName())
                .createdDate(role.getCreatedDate())
                .build();
    }
//    new user
    public User toEntity(UserCreationRequest request){
        User user = new User();
        modelMapper.map(request,user);
        user.setPassword(passwordEncoder.encode(request.getPassword()));
        return user;
    }

//    update user
    public User toEntity(User user,UserUpdateRequest request){
        if(request.getPassword() != null && !request.getPassword().isBlank()) {
            user.setPassword(request.getPassword());
        }
        if (request.getPhone() != null) {
            user.setPhone(request.getPhone());
        }
        if (request.getEmail() != null) {
            user.setEmail(request.getEmail());
        }
        if (request.getActive() != null) {
            user.setActive(request.getActive());
        }
        return user;
    }

    public User toEntity(RegisterRequest request){
        User user = new User();
        modelMapper.map(request,user);
        user.setPassword(passwordEncoder.encode(request.getPassword()));
        return user;
    }

}
