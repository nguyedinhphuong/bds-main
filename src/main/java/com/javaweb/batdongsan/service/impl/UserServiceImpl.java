package com.javaweb.batdongsan.service.impl;

import com.javaweb.batdongsan.converter.UserConverter;
import com.javaweb.batdongsan.entity.Role;
import com.javaweb.batdongsan.entity.User;
import com.javaweb.batdongsan.entity.UserRole;
import com.javaweb.batdongsan.exception.AppException;
import com.javaweb.batdongsan.exception.ErrorCode;
import com.javaweb.batdongsan.model.request.user.RegisterRequest;
import com.javaweb.batdongsan.model.request.user.UserCreationRequest;
import com.javaweb.batdongsan.model.request.user.UserUpdateRequest;
import com.javaweb.batdongsan.model.response.user.UserResponse;
import com.javaweb.batdongsan.repository.RoleRepository;
import com.javaweb.batdongsan.repository.UserRepository;
import com.javaweb.batdongsan.repository.UserRoleRepository;
import com.javaweb.batdongsan.service.UserService;
import lombok.AccessLevel;
import lombok.RequiredArgsConstructor;
import lombok.experimental.FieldDefaults;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.core.context.SecurityContext;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Set;

@Service
@RequiredArgsConstructor
@FieldDefaults(level = AccessLevel.PRIVATE)
public class UserServiceImpl implements UserService {
    @Autowired
    UserRepository userRepository;
    @Autowired
    UserConverter userConverter;
    @Autowired
    RoleRepository roleRepository;
    @Autowired
    UserRoleRepository userRoleRepository;

    @Override
    public UserResponse createRequest(UserCreationRequest request) {
        if (userRepository.existsByEmail(request.getEmail())) {
            throw new AppException(ErrorCode.USER_EXISTED);
        }

        User user = userConverter.toEntity(request);
        user.setActive(true);
        userRepository.save(user);

        //  Nếu có gửi roleIds -> thêm quyền tương ứng
        if (request.getRoleIds() != null && !request.getRoleIds().isEmpty()) {
            List<Role> roles = roleRepository.findAllById(request.getRoleIds());
            for (Role role : roles) {
                UserRole userRole = new UserRole();
                userRole.setUser(user);
                userRole.setRole(role);
                userRoleRepository.save(userRole);
                user.getUserRoles().add(userRole);
            }
        } else {
            Role role = roleRepository.findByCode("CUSTOMER")
                    .orElseThrow(() -> new AppException(ErrorCode.ROLE_NOT_FOUND));

            UserRole userRole = new UserRole();
            userRole.setUser(user);
            userRole.setRole(role);
            userRoleRepository.save(userRole);
            user.getUserRoles().add(userRole);
        }

        return userConverter.toResponse(user);
    }



    @Override
    public List<UserResponse> getAllUsers() {
//        List<User> users = userRepository.findAll();
//        List<UserResponse> userResponseList = users.stream()
//                .map((user) -> userConverter.toResponse(user))
//                .toList();
//        return userResponseList;

        List<User> allUsers = userRepository.findAll();
        Set<String> protectedRoles = Set.of("ADMIN","SUPERADMIN");
        List<UserResponse> userResponseList = allUsers.stream()
                .filter(user -> user.getUserRoles().stream()
                        .noneMatch(userRole -> protectedRoles.contains(userRole.getRole().getCode())))
                .map(userConverter::toResponse)
                .toList();
        return userResponseList;
    }

    @Override
    public UserResponse getUserById(Long userId) {
        User user = userRepository.findById(userId)
                .orElseThrow(() -> new AppException(ErrorCode.USER_NOT_FOUND));
        UserResponse userResponse = userConverter.toResponse(user);
        return userResponse;
    }

    @Override
    public UserResponse updateUser(Long userId, UserUpdateRequest request) {
        User user = userRepository.findById(userId)
                .orElseThrow(() -> new AppException(ErrorCode.USER_NOT_FOUND));

        // Cập nhật thông tin cơ bản
        user = userConverter.toEntity(user, request);

        // Nếu có gửi roleIds -> cập nhật quyền
        if (request.getRoleIds() != null) {
            List<UserRole> existingRoles = userRoleRepository.findByUser(user);
            userRoleRepository.deleteAll(existingRoles);
            user.getUserRoles().clear();

            if (!request.getRoleIds().isEmpty()) {
                List<Role> newRoles = roleRepository.findAllById(request.getRoleIds());
                for (Role role : newRoles) {
                    UserRole ur = new UserRole();
                    ur.setUser(user);
                    ur.setRole(role);
                    userRoleRepository.save(ur);
                    user.getUserRoles().add(ur);
                }
            }
        }

        userRepository.save(user);
        return userConverter.toResponse(user);
    }



    @Override
    public void deleteUser(Long userId) {
        User user = userRepository.findById(userId)
                .orElseThrow(() -> new AppException(ErrorCode.USER_NOT_FOUND));
        user.setActive(false);
        userRepository.delete(user);
    }

    @Override
    public UserResponse getMyInfo() {
        SecurityContext context = SecurityContextHolder.getContext();
        String name = context.getAuthentication().getName();

        // role ra vai trò
        User user = userRepository.findUserWithRolesByName(name)
                .orElseThrow(() -> new AppException(ErrorCode.USER_NOT_FOUND));
        UserResponse userResponse = userConverter.toResponse(user);
        return userResponse;
    }

    @Override
    public UserResponse register(RegisterRequest request) {
        if(userRepository.existsByName(request.getName())){
            throw new AppException(ErrorCode.USER_EXISTED);
        }
        String roleCode = request.getRole();
        if(roleCode == null){
            roleCode = "customer";
        }

        User user = userConverter.toEntity(request);
        Role role = roleRepository.findByCode(roleCode)
                        .orElseThrow(() -> new AppException(ErrorCode.ROLE_NOT_FOUND));
        UserRole userRole = new UserRole();
        userRole.setUser(user);
        userRole.setRole(role);
        user.getUserRoles().add(userRole);
        user.setActive(true);
        userRepository.save(user);
        return userConverter.toResponse(user);
    }

    @Override
    public long getUserCount() {
        return userRepository.countAllUsers();
    }

    @Override
    public long getCustomerCount() {
        return userRepository.countCustomerUses();
    }

    @Override
    public long getAgentCount() {
        return userRepository.countAgentUsers();
    }

    @Override
    public List<UserResponse> getAllAdmins() {
        List<User> users = userRepository.findUserByRoleCode("ADMIN");
        List<UserResponse> userResponseList = users.stream()
                        .filter(user -> user.getUserRoles().stream()
                                .anyMatch(userRole -> "ADMIN".equals(userRole.getRole().getCode())))
                                .map(userConverter::toResponse)
                        .toList();
        return userResponseList;
    }

    // Cập nhật trạng thái người dùng

    public UserResponse updateUserStatus(Long userId, Boolean isActive) {
        User user = userRepository.findById(userId)
                .orElseThrow(() -> new AppException(ErrorCode.USER_NOT_FOUND));

        user.setActive(isActive);
        userRepository.save(user);

        return userConverter.toResponse(user);
    }

}
