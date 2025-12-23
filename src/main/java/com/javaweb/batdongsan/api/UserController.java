package com.javaweb.batdongsan.api;

import com.javaweb.batdongsan.entity.User;
import com.javaweb.batdongsan.model.request.user.RegisterRequest;
import com.javaweb.batdongsan.model.request.user.UserCreationRequest;
import com.javaweb.batdongsan.model.request.user.UserUpdateRequest;
import com.javaweb.batdongsan.model.response.ApiResponse;
import com.javaweb.batdongsan.model.response.user.UserResponse;
import com.javaweb.batdongsan.repository.UserRepository;
import com.javaweb.batdongsan.service.UserService;
import com.javaweb.batdongsan.service.impl.UserServiceImpl;
import jakarta.validation.Valid;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.security.core.Authentication;
import org.springframework.web.bind.annotation.*;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

@RestController
@RequestMapping("/api/users")
@CrossOrigin(origins = "*")
public class UserController {

    @Autowired
    private UserService userService;
    @Autowired
    private UserServiceImpl userServiceImpl;

// Tao tk nguoi dung
    @PostMapping("/create")
    public ApiResponse<UserResponse> createUser(@RequestBody  @Valid UserCreationRequest request) {
        ApiResponse<UserResponse> response = new ApiResponse<>();
        response.setResult(userService.createRequest(request));
        response.setMessage("Tạo tài khoản người dùng thành công");
        return response;
    }

    @PostMapping("/register")
    public ApiResponse<UserResponse> register(@RequestBody @Valid RegisterRequest request){
        ApiResponse<UserResponse> response = new ApiResponse<>();
        response.setResult(userService.register(request));
        response.setMessage("register successfully");
        return response;
    }


    @GetMapping("/getAllUsers")
    public ResponseEntity<ApiResponse<List<UserResponse>>> getAllUsers(){
        List<UserResponse> users = userServiceImpl.getAllUsers();

        ApiResponse<List<UserResponse>> response = ApiResponse.<List<UserResponse>>builder()
                .code(1000)
                .result(users)
                .build();

        return ResponseEntity.ok(response);
    }

    @GetMapping("/{id}")
    public ApiResponse<UserResponse> getUserById(@PathVariable Long id){
        ApiResponse<UserResponse> response = new ApiResponse<>();
        response.setResult(userService.getUserById(id));
        return response;
    }
    @GetMapping("/getMyInfo")
    public ApiResponse<UserResponse> getMyInfo(){
        ApiResponse<UserResponse> response = new ApiResponse<>();
        response.setResult(userService.getMyInfo());
        return response;
    }

    @PutMapping("/{id}")
    public ApiResponse<UserResponse> updateUser(@PathVariable Long id, @RequestBody @Valid UserUpdateRequest request) {
        ApiResponse<UserResponse> response = new ApiResponse<>();
        response.setResult(userService.updateUser(id,request));
        response.setMessage("User updated successfully");
        return response;
    }

    @DeleteMapping("/{id}")
    public ApiResponse<String> deleteUserById(@PathVariable Long id) {
        ApiResponse<String> response = new ApiResponse<>();
        userService.deleteUser(id);
        response.setResult("User deleted successfully");
        return response;
    }

    @PutMapping("/{id}/status")
    public ResponseEntity<UserResponse> updateStatus(
            @PathVariable Long id,
            @RequestParam Boolean active
    ){
        UserResponse response = userServiceImpl.updateUserStatus(id, active);
        return ResponseEntity.ok(response);
    }

    @GetMapping("/statistic/count")
    public ResponseEntity<ApiResponse<Long>> getUserCount(){
        long count = userServiceImpl.getUserCount();
        return ResponseEntity.ok(ApiResponse.<Long>builder()
                        .result(count)
                        .message("Số lượng người dùng: " + count)
                .build()
        );
    }

    @GetMapping("/statistic/role")
    public ResponseEntity<ApiResponse<Map<String, Long>>> getRoleStats(){
        Map<String, Long> stats = new HashMap<>();
        stats.put("customerCount", userServiceImpl.getCustomerCount());
        stats.put("agentCount", userServiceImpl.getAgentCount());

        return ResponseEntity.ok(ApiResponse.<Map<String, Long>>builder()
                        .result(stats)
                        .message("Thống kê tc")
                .build());
    }

    @GetMapping("/admins")
    @PreAuthorize("hasRole('SUPERADMIN')")
    public ResponseEntity<ApiResponse<List<UserResponse>>> getAllAdmins() {
        List<UserResponse> admins = userServiceImpl.getAllAdmins();

        ApiResponse<List<UserResponse>> response = ApiResponse.<List<UserResponse>>builder()
                        .code(1000)
                        .result(admins)
                        .build();
        return ResponseEntity.ok(response);
    }

}
