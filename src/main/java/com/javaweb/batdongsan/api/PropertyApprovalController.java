package com.javaweb.batdongsan.api;

import com.javaweb.batdongsan.model.request.RejectRequest;
import com.javaweb.batdongsan.model.response.ApiResponse;
import com.javaweb.batdongsan.model.response.property.PropertyResponse;
import com.javaweb.batdongsan.service.PropertyApprovalService;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.*;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

@RestController
@RequestMapping("/api/admin/properties/approval")
@RequiredArgsConstructor
@PreAuthorize("hasAnyRole('SUPERADMIN', 'ADMIN')")
public class PropertyApprovalController {

    private final PropertyApprovalService approvalService;

    // ========== STATISTICS ==========

    /**
     * Lấy thống kê số lượng theo từng trạng thái
     */
    @GetMapping("/statistics")
    public ApiResponse<Map<String, Long>> getStatistics() {
        Map<String, Long> stats = new HashMap<>();
        stats.put("all", approvalService.countByStatus("all"));
        stats.put("pending", approvalService.countByStatus("pending"));
        stats.put("active", approvalService.countByStatus("active"));
        stats.put("rejected", approvalService.countByStatus("rejected"));
        stats.put("paused", approvalService.countByStatus("paused"));
        stats.put("completed", approvalService.countByStatus("completed"));
        stats.put("expired", approvalService.countByStatus("expired"));

        return ApiResponse.<Map<String, Long>>builder()
                .result(stats)
                .message("Thống kê trạng thái bài đăng")
                .build();
    }

    // ========== LIST PROPERTIES ==========

    /**
     * Lấy danh sách bài đăng theo trạng thái
     * @param status: pending, active, rejected, paused, completed, expired, hoặc all
     */
    @GetMapping("/list")
    public ApiResponse<List<PropertyResponse>> getPropertiesByStatus(
            @RequestParam(required = false, defaultValue = "all") String status) {
        return ApiResponse.<List<PropertyResponse>>builder()
                .result(approvalService.getPropertiesByStatus(status))
                .message("Danh sách bài đăng theo trạng thái: " + status)
                .build();
    }

    /**
     * Lấy danh sách bài đăng chờ duyệt (sắp xếp theo thời gian)
     */
    @GetMapping("/pending")
    public ApiResponse<List<PropertyResponse>> getPendingProperties() {
        return ApiResponse.<List<PropertyResponse>>builder()
                .result(approvalService.getPendingProperties())
                .message("Danh sách bài đăng chờ duyệt")
                .build();
    }

    /**
     * Lấy danh sách bài đăng đang hiển thị
     */
    @GetMapping("/active")
    public ApiResponse<List<PropertyResponse>> getActiveProperties() {
        return ApiResponse.<List<PropertyResponse>>builder()
                .result(approvalService.getPropertiesByStatus("active"))
                .message("Danh sách bài đăng đang hiển thị")
                .build();
    }

    /**
     * Lấy danh sách bài đăng bị từ chối
     */
    @GetMapping("/rejected")
    public ApiResponse<List<PropertyResponse>> getRejectedProperties() {
        return ApiResponse.<List<PropertyResponse>>builder()
                .result(approvalService.getPropertiesByStatus("rejected"))
                .message("Danh sách bài đăng bị từ chối")
                .build();
    }

    /**
     * Lấy danh sách bài đăng tạm dừng
     */
    @GetMapping("/paused")
    public ApiResponse<List<PropertyResponse>> getPausedProperties() {
        return ApiResponse.<List<PropertyResponse>>builder()
                .result(approvalService.getPropertiesByStatus("paused"))
                .message("Danh sách bài đăng tạm dừng")
                .build();
    }

    // ========== ACTIONS ==========

    /**
     * Phê duyệt bài đăng
     */
    @PostMapping("/approve/{id}")
    public ApiResponse<PropertyResponse> approveProperty(@PathVariable Long id) {
        return ApiResponse.<PropertyResponse>builder()
                .result(approvalService.approveProperty(id))
                .message("Đã phê duyệt bài đăng thành công")
                .build();
    }

    /**
     * Từ chối bài đăng
     */
    @PostMapping("/reject/{id}")
    public ApiResponse<PropertyResponse> rejectProperty(
            @PathVariable Long id,
            @RequestBody RejectRequest request) {
        return ApiResponse.<PropertyResponse>builder()
                .result(approvalService.rejectProperty(id, request.getReason()))
                .message("Đã từ chối bài đăng")
                .build();
    }

    /**
     * Tạm dừng bài đăng
     */
    @PostMapping("/pause/{id}")
    public ApiResponse<PropertyResponse> pauseProperty(@PathVariable Long id) {
        return ApiResponse.<PropertyResponse>builder()
                .result(approvalService.pauseProperty(id))
                .message("Đã tạm dừng bài đăng")
                .build();
    }

    /**
     * Kích hoạt lại bài đăng
     */
    @PostMapping("/resume/{id}")
    public ApiResponse<PropertyResponse> resumeProperty(@PathVariable Long id) {
        return ApiResponse.<PropertyResponse>builder()
                .result(approvalService.resumeProperty(id))
                .message("Đã kích hoạt lại bài đăng")
                .build();
    }

    // ========== NEW APIs ==========

    /**
     * Gửi yêu cầu duyệt lại bài đăng (dành cho user)
     */
    @PostMapping("/resubmit/{id}")
    @PreAuthorize("isAuthenticated()")
    public ApiResponse<PropertyResponse> resubmitProperty(@PathVariable Long id) {
        PropertyResponse response = approvalService.resubmitProperty(id);
        return ApiResponse.<PropertyResponse>builder()
                .result(response)
                .message("Đã gửi yêu cầu duyệt lại bài đăng")
                .build();
    }

    /**
     * Đánh dấu bài đăng là đã hoàn thành (đã bán/cho thuê)
     */
    @PostMapping("/complete/{id}")
    public ApiResponse<PropertyResponse> markAsCompleted(@PathVariable Long id) {
        PropertyResponse response = approvalService.markAsCompleted(id);
        return ApiResponse.<PropertyResponse>builder()
                .result(response)
                .message("Đã đánh dấu bài đăng là hoàn thành")
                .build();
    }

    /**
     * Đánh dấu bài đăng là hết hạn
     */
    @PostMapping("/expire/{id}")
    public ApiResponse<PropertyResponse> markAsExpired(@PathVariable Long id) {
        PropertyResponse response = approvalService.markAsExpired(id);
        return ApiResponse.<PropertyResponse>builder()
                .result(response)
                .message("Đã đánh dấu bài đăng là hết hạn")
                .build();
    }

    /**
     * Xóa mềm bài đăng
     */
    @DeleteMapping("/{id}")
    public ApiResponse<Void> deleteProperty(@PathVariable Long id) {
        approvalService.deleteProperty(id);
        return ApiResponse.<Void>builder()
                .message("Đã xóa bài đăng thành công")
                .build();
    }

    /**
     * Khôi phục bài đăng đã xóa
     */
    @PostMapping("/restore/{id}")
    public ApiResponse<Void> restoreProperty(@PathVariable Long id) {
        approvalService.restoreProperty(id);
        return ApiResponse.<Void>builder()
                .message("Đã khôi phục bài đăng thành công")
                .build();
    }

    // ========== DETAILS ==========

    /**
     * Lấy chi tiết bài đăng cho admin
     */
    @GetMapping("/detail/{id}")
    public ApiResponse<PropertyResponse> getPropertyDetail(@PathVariable Long id) {
        PropertyResponse property = approvalService.getPropertyDetailForAdmin(id);
        return ApiResponse.<PropertyResponse>builder()
                .result(property)
                .message("Chi tiết bài đăng")
                .build();
    }

    /**
     * Lấy bài đăng theo ID (tương thích với frontend)
     */
    @GetMapping("/{id}")
    public ApiResponse<PropertyResponse> getPropertyById(@PathVariable Long id) {
        PropertyResponse property = approvalService.getPropertyDetailForAdmin(id);
        return ApiResponse.<PropertyResponse>builder()
                .result(property)
                .message("Thông tin bài đăng")
                .build();
    }

    // ========== SEARCH ==========

    /**
     * Tìm kiếm bài đăng với nhiều bộ lọc
     */
    @GetMapping("/search")
    public ApiResponse<List<PropertyResponse>> searchProperties(
            @RequestParam(required = false) String keyword,
            @RequestParam(required = false) String status,
            @RequestParam(required = false) String type,
            @RequestParam(required = false) String category,
            @RequestParam(required = false) String city,
            @RequestParam(defaultValue = "0") int page,
            @RequestParam(defaultValue = "20") int size) {

        Map<String, Object> filters = new HashMap<>();
        if (keyword != null) filters.put("keyword", keyword);
        if (status != null) filters.put("status", status);
        if (type != null) filters.put("type", type);
        if (category != null) filters.put("category", category);
        if (city != null) filters.put("city", city);

        List<PropertyResponse> properties = approvalService.searchProperties(filters, page, size);

        return ApiResponse.<List<PropertyResponse>>builder()
                .result(properties)
                .message("Kết quả tìm kiếm")
                .build();
    }

    // ========== UTILITY ==========

    /**
     * Lấy bài đăng mới nhất
     */
    @GetMapping("/recent")
    public ApiResponse<List<PropertyResponse>> getRecentProperties(
            @RequestParam(defaultValue = "10") int limit) {
        List<PropertyResponse> properties = approvalService.getRecentProperties(limit);
        return ApiResponse.<List<PropertyResponse>>builder()
                .result(properties)
                .message("Bài đăng mới nhất")
                .build();
    }

    /**
     * Lấy bài đăng cần chú ý (sắp hết hạn, v.v.)
     */
//    @GetMapping("/needs-attention")
//    public ApiResponse<List<PropertyResponse>> getPropertiesNeedingAttention() {
//        List<PropertyResponse> properties = approvalService.getPropertiesNeedingAttention();
//        return ApiResponse.<List<PropertyResponse>>builder()
//                .result(properties)
//                .message("Bài đăng cần chú ý")
//                .build();
//    }

    /**
     * Đếm số lượng bài đăng theo trạng thái
     */
    @GetMapping("/count")
    public ApiResponse<Long> countByStatus(
            @RequestParam(required = false, defaultValue = "all") String status) {
        Long count = approvalService.countByStatus(status);
        return ApiResponse.<Long>builder()
                .result(count)
                .message("Số lượng bài đăng: " + status)
                .build();
    }

    /**
     * Health check cho admin API
     */
    @GetMapping("/health")
    public ResponseEntity<Map<String, Object>> healthCheck() {
        Map<String, Object> response = new HashMap<>();
        response.put("status", "UP");
        response.put("service", "Property Approval Service");
        response.put("timestamp", System.currentTimeMillis());

        // Thêm thống kê nhanh
        Map<String, Long> quickStats = new HashMap<>();
        quickStats.put("total", approvalService.countByStatus("all"));
        quickStats.put("pending", approvalService.countByStatus("pending"));
        quickStats.put("active", approvalService.countByStatus("active"));
        response.put("statistics", quickStats);

        return ResponseEntity.ok(response);
    }

    // ========== BATCH OPERATIONS ==========

    /**
     * Phê duyệt nhiều bài đăng cùng lúc
     */
    @PostMapping("/batch-approve")
    public ApiResponse<Map<String, Object>> batchApproveProperties(
            @RequestBody List<Long> propertyIds) {
        Map<String, Object> result = new HashMap<>();
        int successCount = 0;
        List<String> errors = new java.util.ArrayList<>();

        for (Long id : propertyIds) {
            try {
                approvalService.approveProperty(id);
                successCount++;
            } catch (Exception e) {
                errors.add("ID " + id + ": " + e.getMessage());
            }
        }

        result.put("successCount", successCount);
        result.put("failedCount", errors.size());
        result.put("errors", errors);

        return ApiResponse.<Map<String, Object>>builder()
                .result(result)
                .message("Đã xử lý " + successCount + "/" + propertyIds.size() + " bài đăng")
                .build();
    }

    /**
     * Từ chối nhiều bài đăng cùng lúc
     */
    @PostMapping("/batch-reject")
    public ApiResponse<Map<String, Object>> batchRejectProperties(
            @RequestBody BatchRejectRequest request) {
        Map<String, Object> result = new HashMap<>();
        int successCount = 0;
        List<String> errors = new java.util.ArrayList<>();

        for (Long id : request.getPropertyIds()) {
            try {
                approvalService.rejectProperty(id, request.getReason());
                successCount++;
            } catch (Exception e) {
                errors.add("ID " + id + ": " + e.getMessage());
            }
        }

        result.put("successCount", successCount);
        result.put("failedCount", errors.size());
        result.put("errors", errors);

        return ApiResponse.<Map<String, Object>>builder()
                .result(result)
                .message("Đã từ chối " + successCount + "/" + request.getPropertyIds().size() + " bài đăng")
                .build();
    }

    // ========== REQUEST DTOs ==========

    /**
     * DTO cho batch reject
     */
    @lombok.Data
    @lombok.NoArgsConstructor
    @lombok.AllArgsConstructor
    public static class BatchRejectRequest {
        private List<Long> propertyIds;
        private String reason;
    }
}