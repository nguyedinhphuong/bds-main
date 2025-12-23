package com.javaweb.batdongsan.api;

import com.javaweb.batdongsan.model.response.ApiResponse;
import com.javaweb.batdongsan.model.response.property.PropertyResponse;
import com.javaweb.batdongsan.service.PropertyApprovalService;
import com.javaweb.batdongsan.service.UserService;
import lombok.RequiredArgsConstructor;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.security.core.Authentication;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.web.bind.annotation.*;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

@RestController
@RequestMapping("/api/properties/user")
@RequiredArgsConstructor
@PreAuthorize("isAuthenticated()")
public class UserPropertyController {

    private final PropertyApprovalService approvalService;
    private final UserService userService;

    /**
     * Lấy tất cả tin đăng của user hiện tại
     */
    @GetMapping("/my-properties")
    public ApiResponse<List<PropertyResponse>> getMyProperties() {
        Long userId = getCurrentUserId();
        List<PropertyResponse> properties = approvalService.getUserPropertiesByStatus(userId, null);

        return ApiResponse.<List<PropertyResponse>>builder()
                .result(properties)
                .message("Danh sách tin đăng của bạn")
                .build();
    }

    /**
     * Lấy tin đăng của user theo trạng thái
     */
    @GetMapping("/my-properties/status/{status}")
    public ApiResponse<List<PropertyResponse>> getMyPropertiesByStatus(
            @PathVariable String status) {
        Long userId = getCurrentUserId();
        List<PropertyResponse> properties = approvalService.getUserPropertiesByStatus(userId, status);

        return ApiResponse.<List<PropertyResponse>>builder()
                .result(properties)
                .message("Tin đăng " + status)
                .build();
    }

    /**
     * Lấy tin đăng chờ duyệt của user
     */
    @GetMapping("/my-properties/pending")
    public ApiResponse<List<PropertyResponse>> getMyPendingProperties() {
        Long userId = getCurrentUserId();
        List<PropertyResponse> properties = approvalService.getUserPropertiesByStatus(userId, "pending");

        return ApiResponse.<List<PropertyResponse>>builder()
                .result(properties)
                .message("Tin đăng chờ duyệt")
                .build();
    }

    /**
     * Lấy tin đăng đang hiển thị của user
     */
    @GetMapping("/my-properties/active")
    public ApiResponse<List<PropertyResponse>> getMyActiveProperties() {
        Long userId = getCurrentUserId();
        List<PropertyResponse> properties = approvalService.getUserPropertiesByStatus(userId, "active");

        return ApiResponse.<List<PropertyResponse>>builder()
                .result(properties)
                .message("Tin đăng đang hiển thị")
                .build();
    }

    /**
     * Lấy tin đăng bị từ chối của user
     */
    @GetMapping("/my-properties/rejected")
    public ApiResponse<List<PropertyResponse>> getMyRejectedProperties() {
        Long userId = getCurrentUserId();
        List<PropertyResponse> properties = approvalService.getUserPropertiesByStatus(userId, "rejected");

        return ApiResponse.<List<PropertyResponse>>builder()
                .result(properties)
                .message("Tin đăng bị từ chối")
                .build();
    }

    /**
     * Lấy thống kê tin đăng của user (MỚI)
     */
    @GetMapping("/statistics")
    public ApiResponse<Map<String, Object>> getMyPropertyStatistics() {
        Long userId = getCurrentUserId();

        // Lấy tất cả properties
        List<PropertyResponse> allProperties = approvalService.getUserPropertiesByStatus(userId, null);

        // Đếm theo trạng thái
        long totalCount = allProperties.size();
        long activeCount = allProperties.stream()
                .filter(p -> "active".equalsIgnoreCase(p.getApprovalStatus().getName()))
                .count();
        long pendingCount = allProperties.stream()
                .filter(p -> "pending".equalsIgnoreCase(p.getApprovalStatus().getName()))
                .count();
        long rejectedCount = allProperties.stream()
                .filter(p -> "rejected".equalsIgnoreCase(p.getApprovalStatus().getName()))
                .count();
        long pausedCount = allProperties.stream()
                .filter(p -> "paused".equalsIgnoreCase(p.getApprovalStatus().getName()))
                .count();
        long expiredCount = allProperties.stream()
                .filter(p -> "expired".equalsIgnoreCase(p.getApprovalStatus().getName()))
                .count();

//        // Tính tổng lượt xem
//        long totalViews = allProperties.stream()
//                .mapToLong(p -> p.getViewCount() != null ? p.getViewCount() : 0)
//                .sum();

        Map<String, Object> stats = new HashMap<>();
        stats.put("totalProperties", totalCount);
        stats.put("activeProperties", activeCount);
        stats.put("pendingProperties", pendingCount);
        stats.put("rejectedProperties", rejectedCount);
        stats.put("pausedProperties", pausedCount);
        stats.put("expiredProperties", expiredCount);
//        stats.put("totalViews", totalViews);
        stats.put("savedProperties", 0L); // TODO: Implement saved properties feature

        return ApiResponse.<Map<String, Object>>builder()
                .result(stats)
                .message("Thống kê tin đăng của bạn")
                .build();
    }

    /**
     * Xóa tin đăng của user (Soft delete)
     */
    @DeleteMapping("/my-properties/{id}")
    public ApiResponse<Void> deleteMyProperty(@PathVariable Long id) {
        Long userId = getCurrentUserId();

        // TODO: Verify ownership before delete
        // propertyService.deleteProperty(id, userId);

        return ApiResponse.<Void>builder()
                .message("Đã xóa tin đăng thành công")
                .build();
    }

    // ========== HELPER METHOD ==========
    private Long getCurrentUserId() {
        Authentication authentication = SecurityContextHolder.getContext().getAuthentication();
        String username = authentication.getName();

        // Lấy user info để có ID
        var userResponse = userService.getMyInfo();
        return userResponse.getId();
    }
}