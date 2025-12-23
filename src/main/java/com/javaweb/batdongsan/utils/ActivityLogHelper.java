package com.javaweb.batdongsan.utils;

import com.javaweb.batdongsan.entity.User;
import com.javaweb.batdongsan.enums.ActivityType;
import com.javaweb.batdongsan.enums.ModuleType;
import com.javaweb.batdongsan.repository.UserRepository;
import com.javaweb.batdongsan.service.ActivityLogService;
import eu.bitwalker.useragentutils.UserAgent;
import jakarta.servlet.http.HttpServletRequest;
import lombok.RequiredArgsConstructor;
import org.springframework.security.core.Authentication;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.stereotype.Component;

@Component
@RequiredArgsConstructor
public class ActivityLogHelper {

    private final ActivityLogService activityLogService;
    private final UserRepository userRepository;
    private final HttpServletRequest request;

    // ========================================
    // CÁC METHOD CŨ (giữ nguyên, đã tối ưu)
    // ========================================

    public void log(ActivityType activityType, ModuleType moduleType, String description) {
        try {
            User user = getCurrentUser();
            activityLogService.log(
                    activityType,
                    moduleType,
                    user.getId(),
                    user.getName(),
                    description,
                    getIpAddress(),
                    getUserAgent()
            );
        } catch (Exception ignored) {}
    }

    public void log(ActivityType activityType, ModuleType moduleType, Long entityId, String description) {
        log(activityType, moduleType, description + " (ID: " + entityId + ")");
    }

    public void logCreate(ModuleType moduleType, Long entityId, String entityName) {
        log(ActivityType.CREATE, moduleType, entityId,
                String.format("Tạo mới %s: %s", moduleType.getLabel(), entityName));
    }

    public void logUpdate(ModuleType moduleType, Long entityId, String entityName) {
        log(ActivityType.UPDATE, moduleType, entityId,
                String.format("Cập nhật %s: %s", moduleType.getLabel(), entityName));
    }

    public void logDelete(ModuleType moduleType, Long entityId, String entityName) {
        log(ActivityType.DELETE, moduleType, entityId,
                String.format("Xóa %s: %s", moduleType.getLabel(), entityName));
    }

    public void logView(ModuleType moduleType, Long entityId) {
        log(ActivityType.VIEW, moduleType, entityId,
                String.format("Xem chi tiết %s", moduleType.getLabel()));
    }

    public void logLogin(String username) {
        activityLogService.log(
                ActivityType.LOGIN,
                ModuleType.SYSTEM,
                null,
                username,
                "Đăng nhập hệ thống",
                getIpAddress(),
                getUserAgent()
        );
    }

    public void logLogout() {
        try {
            User user = getCurrentUser();
            activityLogService.log(
                    ActivityType.LOGOUT,
                    ModuleType.SYSTEM,
                    user.getId(),
                    user.getName(),
                    "Đăng xuất khỏi hệ thống",
                    getIpAddress(),
                    getUserAgent()
            );
        } catch (Exception ignored) {}
    }

    // ========================================
    // MỚI: LOG CUSTOM – SIÊU TIỆN CHO ADMIN
    // ========================================

    /**
     * Log hành động tùy chỉnh (dùng cho duyệt, từ chối, tạm dừng, kích hoạt lại, v.v.)
     *
     * @param moduleType Loại module (thường là PROPERTY)
     * @param entityId   ID của bài đăng
     * @param actionDesc Mô tả hành động (ví dụ: "Admin duyệt bài đăng", "Từ chối - Lý do: Không đủ ảnh")
     */
    public void logCustom(ModuleType moduleType, Long entityId, String actionDesc) {
        try {
            User user = getCurrentUser();
            String fullDesc = String.format("[%s] %s (ID: %d)",
                    user.getName().toUpperCase(), actionDesc, entityId);

            activityLogService.log(
                    ActivityType.CUSTOM,     // bạn nên thêm enum này nếu chưa có
                    moduleType,
                    entityId,
                    user.getName(),
                    fullDesc,
                    getIpAddress(),
                    getUserAgent()
            );
        } catch (Exception ignored) {
            // Không làm gián đoạn flow chính
        }
    }

    /**
     * Phiên bản ngắn gọn hơn nếu chỉ cần mô tả + entityId
     */
    public void logCustom(Long entityId, String actionDesc) {
        logCustom(ModuleType.PROPERTY, entityId, actionDesc);
    }

    /**
     * Phiên bản đầy đủ nếu muốn chỉ định ActivityType cụ thể
     */
    public void logCustom(ActivityType activityType, ModuleType moduleType, Long entityId, String actionDesc) {
        try {
            User user = getCurrentUser();
            String fullDesc = String.format("%s - %s (ID: %d)", actionDesc, moduleType.getLabel(), entityId);

            activityLogService.log(
                    activityType,
                    moduleType,
                    entityId,
                    user.getName(),
                    fullDesc,
                    getIpAddress(),
                    getUserAgent()
            );
        } catch (Exception ignored) {}
    }

    // ========================================
    // PRIVATE HELPER METHODS
    // ========================================

    private User getCurrentUser() {
        Authentication auth = SecurityContextHolder.getContext().getAuthentication();
        if (auth == null || !auth.isAuthenticated() || "anonymousUser".equals(auth.getPrincipal())) {
            throw new RuntimeException("Không có người dùng đang đăng nhập");
        }

        String username = auth.getName();
        return userRepository.findByName(username)
                .orElseThrow(() -> new RuntimeException("User not found: " + username));
    }

    private String getIpAddress() {
        String[] headers = {
                "X-Forwarded-For", "X-Real-IP", "CF-Connecting-IP",
                "X-Client-IP", "X-Forwarded", "Forwarded-For", "Forwarded"
        };

        for (String h : headers) {
            String ip = request.getHeader(h);
            if (ip != null && !ip.isBlank() && !"unknown".equalsIgnoreCase(ip)) {
                return ip.split(",")[0].trim();
            }
        }
        return request.getRemoteAddr();
    }

    private String getUserAgent() {
        String ua = request.getHeader("User-Agent");
        if (ua == null || ua.isBlank()) return "Unknown";

        UserAgent agent = UserAgent.parseUserAgentString(ua);
        String browser = agent.getBrowser() != null ? agent.getBrowser().getName() : "Unknown Browser";
        String os = agent.getOperatingSystem() != null ? agent.getOperatingSystem().getName() : "Unknown OS";
        String device = agent.getOperatingSystem().getDeviceType().getName();

        return String.format("%s | %s | %s", browser, os, device);
    }
}