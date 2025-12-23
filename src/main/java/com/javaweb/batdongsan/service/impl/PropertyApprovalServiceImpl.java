package com.javaweb.batdongsan.service.impl;

import com.javaweb.batdongsan.entity.Property;
import com.javaweb.batdongsan.entity.PropertyStatus;
import com.javaweb.batdongsan.entity.User;
import com.javaweb.batdongsan.exception.AppException;
import com.javaweb.batdongsan.exception.ErrorCode;
import com.javaweb.batdongsan.model.response.property.PropertyResponse;
import com.javaweb.batdongsan.converter.PropertyConverter;
import com.javaweb.batdongsan.repository.PropertyRepository;
import com.javaweb.batdongsan.repository.PropertyStatusRepository;
import com.javaweb.batdongsan.repository.UserRepository;
import com.javaweb.batdongsan.service.PropertyApprovalService;
import lombok.RequiredArgsConstructor;
import org.springframework.security.core.Authentication;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDateTime;
import java.util.*;
import java.util.stream.Collectors;

@Service
@RequiredArgsConstructor
public class PropertyApprovalServiceImpl implements PropertyApprovalService {

    private final PropertyRepository propertyRepository;
    private final PropertyStatusRepository statusRepository;
    private final UserRepository userRepository;
    private final PropertyConverter propertyConverter;

    // Các constants cho status names
    private static final String STATUS_PENDING = "pending";
    private static final String STATUS_ACTIVE = "active";
    private static final String STATUS_REJECTED = "rejected";
    private static final String STATUS_PAUSED = "paused";
    private static final String STATUS_APPROVED = "approved";
    private static final String STATUS_COMPLETED = "completed";
    private static final String STATUS_EXPIRED = "expired";

    private User getCurrentUser() {
        Authentication authentication = SecurityContextHolder.getContext().getAuthentication();
        String username = authentication.getName();
        return userRepository.findByName(username)
                .orElseThrow(() -> new AppException(ErrorCode.USER_NOT_FOUND));
    }

    private PropertyStatus getStatusByName(String statusName) {
        return statusRepository.findByNameIgnoreCase(statusName)
                .orElseThrow(() -> new RuntimeException("Không tìm thấy trạng thái: " + statusName));
    }

    // ========== CÁC METHOD HIỆN TẠI ==========
    // (giữ nguyên các method hiện tại)

    @Override
    @Transactional
    public PropertyResponse approveProperty(Long propertyId) {
        User admin = getCurrentUser();
        Property property = propertyRepository.findById(propertyId)
                .orElseThrow(() -> new RuntimeException("Không tìm thấy bất động sản với ID: " + propertyId));

        // Kiểm tra trạng thái hiện tại
        if (property.getApprovalStatus() == null ||
                !STATUS_PENDING.equalsIgnoreCase(property.getApprovalStatus().getName())) {
            throw new RuntimeException("Chỉ có thể duyệt bài đăng đang ở trạng thái chờ duyệt");
        }

        // Lấy status "active"
        PropertyStatus activeStatus = getStatusByName(STATUS_ACTIVE);

        property.setApprovalStatus(activeStatus);
        property.setApprovedDate(LocalDateTime.now());
        property.setApprovedBy(admin.getName());
        property.setRejectReason(null);


        property = propertyRepository.save(property);
        return propertyConverter.toResponse(property);
    }

    @Override
    @Transactional
    public PropertyResponse rejectProperty(Long propertyId, String reason) {
        User admin = getCurrentUser();
        Property property = propertyRepository.findById(propertyId)
                .orElseThrow(() -> new RuntimeException("Không tìm thấy bất động sản với ID: " + propertyId));

        // Kiểm tra trạng thái hiện tại
        if (property.getApprovalStatus() == null ||
                !STATUS_PENDING.equalsIgnoreCase(property.getApprovalStatus().getName())) {
            throw new RuntimeException("Chỉ có thể từ chối bài đăng đang ở trạng thái chờ duyệt");
        }

        // Lấy status "rejected"
        PropertyStatus rejectedStatus = getStatusByName(STATUS_REJECTED);

        property.setApprovalStatus(rejectedStatus);
        property.setRejectReason(reason);
        property.setApprovedBy(admin.getName());
        property.setApprovedDate(LocalDateTime.now());


        property = propertyRepository.save(property);
        return propertyConverter.toResponse(property);
    }

    @Override
    @Transactional
    public PropertyResponse pauseProperty(Long propertyId) {
        User admin = getCurrentUser();
        Property property = propertyRepository.findById(propertyId)
                .orElseThrow(() -> new RuntimeException("Không tìm thấy bất động sản với ID: " + propertyId));

        // Kiểm tra trạng thái hiện tại
        if (property.getApprovalStatus() == null ||
                !STATUS_ACTIVE.equalsIgnoreCase(property.getApprovalStatus().getName())) {
            throw new RuntimeException("Chỉ có thể tạm dừng bài đăng đang hiển thị");
        }

        // Lấy status "paused"
        PropertyStatus pausedStatus = getStatusByName(STATUS_PAUSED);

        property.setApprovalStatus(pausedStatus);

        property = propertyRepository.save(property);
        return propertyConverter.toResponse(property);
    }

    @Override
    @Transactional
    public PropertyResponse resumeProperty(Long propertyId) {
        User admin = getCurrentUser();
        Property property = propertyRepository.findById(propertyId)
                .orElseThrow(() -> new RuntimeException("Không tìm thấy bất động sản với ID: " + propertyId));

        // Kiểm tra trạng thái hiện tại
        if (property.getApprovalStatus() == null ||
                !STATUS_PAUSED.equalsIgnoreCase(property.getApprovalStatus().getName())) {
            throw new RuntimeException("Chỉ có thể kích hoạt lại bài đăng đang tạm dừng");
        }

        // Lấy status "active"
        PropertyStatus activeStatus = getStatusByName(STATUS_ACTIVE);

        property.setApprovalStatus(activeStatus);

        property = propertyRepository.save(property);
        return propertyConverter.toResponse(property);
    }

    @Override
    public List<PropertyResponse> getPropertiesByStatus(String statusName) {
        List<Property> properties;

        if (statusName == null || "all".equalsIgnoreCase(statusName)) {
            properties = propertyRepository.findAll();
        } else {
            properties = propertyRepository.findByApprovalStatusName(statusName);
        }

        return properties.stream()
                .map(propertyConverter::toResponse)
                .collect(Collectors.toList());
    }

    @Override
    public Long countByStatus(String statusName) {
        if (statusName == null || "all".equalsIgnoreCase(statusName)) {
            return propertyRepository.count();
        }
        return propertyRepository.countByApprovalStatusName(statusName);
    }

    @Override
    public List<PropertyResponse> getPendingProperties() {
        List<Property> properties = propertyRepository.findPendingProperties();
        return properties.stream()
                .map(propertyConverter::toResponse)
                .collect(Collectors.toList());
    }

    @Override
    public List<PropertyResponse> getUserPropertiesByStatus(Long userId, String statusName) {
        List<Property> properties;

        if (statusName == null || "all".equalsIgnoreCase(statusName)) {
            properties = propertyRepository.findByUserIdAndOptionalStatus(userId, null);
        } else {
            properties = propertyRepository.findByUserIdAndOptionalStatus(userId, statusName);
        }

        return properties.stream()
                .map(propertyConverter::toResponse)
                .collect(Collectors.toList());
    }

    // ========== CÁC METHOD MỚI ==========

    @Override
    @Transactional
    public PropertyResponse resubmitProperty(Long propertyId) {
        User user = getCurrentUser();
        Property property = propertyRepository.findById(propertyId)
                .orElseThrow(() -> new RuntimeException("Không tìm thấy bất động sản với ID: " + propertyId));

        // Kiểm tra quyền sở hữu
        if (!property.getUser().getId().equals(user.getId())) {
            throw new RuntimeException("Bạn không có quyền chỉnh sửa bài đăng này");
        }

        // Kiểm tra trạng thái hiện tại
        if (property.getApprovalStatus() == null ||
                !STATUS_REJECTED.equalsIgnoreCase(property.getApprovalStatus().getName())) {
            throw new RuntimeException("Chỉ có thể gửi duyệt lại bài đăng đã bị từ chối");
        }

        // Lấy status "pending"
        PropertyStatus pendingStatus = getStatusByName(STATUS_PENDING);

        property.setApprovalStatus(pendingStatus);
        property.setRejectReason(null);
        property.setSubmittedDate(LocalDateTime.now());

        property = propertyRepository.save(property);
        return propertyConverter.toResponse(property);
    }

    @Override
    @Transactional
    public PropertyResponse markAsCompleted(Long propertyId) {
        User admin = getCurrentUser();
        Property property = propertyRepository.findById(propertyId)
                .orElseThrow(() -> new RuntimeException("Không tìm thấy bất động sản với ID: " + propertyId));

        // Kiểm tra trạng thái hiện tại
        if (property.getApprovalStatus() == null ||
                !STATUS_ACTIVE.equalsIgnoreCase(property.getApprovalStatus().getName())) {
            throw new RuntimeException("Chỉ có thể đánh dấu hoàn thành bài đăng đang hiển thị");
        }

        // Lấy status "completed"
        PropertyStatus completedStatus = getStatusByName(STATUS_COMPLETED);

        property.setApprovalStatus(completedStatus);

        property = propertyRepository.save(property);
        return propertyConverter.toResponse(property);
    }

    @Override
    @Transactional
    public PropertyResponse markAsExpired(Long propertyId) {
        User admin = getCurrentUser();
        Property property = propertyRepository.findById(propertyId)
                .orElseThrow(() -> new RuntimeException("Không tìm thấy bất động sản với ID: " + propertyId));

        // Lấy status "expired"
        PropertyStatus expiredStatus = getStatusByName(STATUS_EXPIRED);

        property.setApprovalStatus(expiredStatus);


        property = propertyRepository.save(property);
        return propertyConverter.toResponse(property);
    }

    @Override
    @Transactional
    public void deleteProperty(Long propertyId) {
        User admin = getCurrentUser();
        Property property = propertyRepository.findById(propertyId)
                .orElseThrow(() -> new RuntimeException("Không tìm thấy bất động sản với ID: " + propertyId));

        // Soft delete: đánh dấu là deleted
        property.setDeleted(true);
        property.setDeletedBy(admin.getName());

        propertyRepository.save(property);
    }

    @Override
    @Transactional
    public void restoreProperty(Long propertyId) {
        User admin = getCurrentUser();
        Property property = propertyRepository.findById(propertyId)
                .orElseThrow(() -> new RuntimeException("Không tìm thấy bất động sản với ID: " + propertyId));

        // Khôi phục bài đăng
        property.setDeleted(false);
        property.setDeletedBy(null);

        propertyRepository.save(property);
    }

    @Override
    public PropertyResponse getPropertyDetailForAdmin(Long propertyId) {
        Property property = propertyRepository.findById(propertyId)
                .orElseThrow(() -> new RuntimeException("Không tìm thấy bất động sản với ID: " + propertyId));
        return propertyConverter.toResponse(property);
    }

    @Override
    public List<PropertyResponse> searchProperties(Map<String, Object> filters, int page, int size) {
        // Simple search implementation - có thể cải tiến sau
        String keyword = (String) filters.get("keyword");
        String status = (String) filters.get("status");

        List<Property> properties;
        if (keyword != null && !keyword.isEmpty()) {
            // Simple search - có thể cải tiến bằng JPA Specification
            properties = propertyRepository.findAll().stream()
                    .filter(p -> p.getTitle().toLowerCase().contains(keyword.toLowerCase()) ||
                            p.getAddress().toLowerCase().contains(keyword.toLowerCase()))
                    .collect(Collectors.toList());
        } else if (status != null) {
            properties = propertyRepository.findByApprovalStatusName(status);
        } else {
            properties = propertyRepository.findAll();
        }

        // Phân trang đơn giản
        int start = page * size;
        int end = Math.min(start + size, properties.size());

        if (start > properties.size()) {
            return Collections.emptyList();
        }

        return properties.subList(start, end).stream()
                .map(propertyConverter::toResponse)
                .collect(Collectors.toList());
    }

    @Override
    public List<PropertyResponse> getRecentProperties(int limit) {
        List<Property> properties = propertyRepository.findAll().stream()
                .sorted((p1, p2) -> p2.getCreatedDate().compareTo(p1.getCreatedDate()))
                .limit(limit)
                .collect(Collectors.toList());

        return properties.stream()
                .map(propertyConverter::toResponse)
                .collect(Collectors.toList());
    }

//    @Override
//    public List<PropertyResponse> getPropertiesNeedingAttention() {
//        LocalDateTime now = LocalDateTime.now();
//        LocalDateTime weekLater = now.plusDays(7);
//
//        List<Property> properties = propertyRepository.findAll().stream()
//                .filter(p -> p.getExpiredDate() != null)
//                .filter(p -> p.getExpiredDate().isAfter(now) && p.getExpiredDate().isBefore(weekLater))
//                .filter(p -> "active".equals(p.getApprovalStatus().getName()))
//                .sorted((p1, p2) -> p1.getExpiredDate().compareTo(p2.getExpiredDate()))
//                .collect(Collectors.toList());
//
//        return properties.stream()
//                .map(propertyConverter::toResponse)
//                .collect(Collectors.toList());
//    }

    @Override
    public Map<String, Long> getApprovalStatistics() {
        Map<String, Long> stats = new HashMap<>();

        // Thêm các trạng thái cơ bản
        stats.put("all", propertyRepository.count());
        stats.put("pending", propertyRepository.countByApprovalStatusName("pending"));
        stats.put("active", propertyRepository.countByApprovalStatusName("active"));
        stats.put("rejected", propertyRepository.countByApprovalStatusName("rejected"));
        stats.put("paused", propertyRepository.countByApprovalStatusName("paused"));
        stats.put("completed", propertyRepository.countByApprovalStatusName("completed"));
        stats.put("expired", propertyRepository.countByApprovalStatusName("expired"));

        // Thêm các thống kê bổ sung
        stats.put("deleted", propertyRepository.countDeletedProperties());

        return stats;
    }

    // ========== HELPER METHODS ==========

    public Map<String, Long> getUserPropertyStatistics(Long userId) {
        Map<String, Long> stats = new HashMap<>();

        stats.put("total", propertyRepository.countByUserIdAndOptionalStatus(userId, null));
        stats.put("pending", propertyRepository.countByUserIdAndStatusName(userId, "pending"));
        stats.put("active", propertyRepository.countByUserIdAndStatusName(userId, "active"));
        stats.put("rejected", propertyRepository.countByUserIdAndStatusName(userId, "rejected"));
        stats.put("paused", propertyRepository.countByUserIdAndStatusName(userId, "paused"));
        stats.put("completed", propertyRepository.countByUserIdAndStatusName(userId, "completed"));
        stats.put("expired", propertyRepository.countByUserIdAndStatusName(userId, "expired"));

        return stats;
    }
}