package com.javaweb.batdongsan.service;

import com.javaweb.batdongsan.model.response.property.PropertyResponse;

import java.util.List;
import java.util.Map;

public interface PropertyApprovalService {

    // Các method hiện tại
    PropertyResponse approveProperty(Long propertyId);
    PropertyResponse rejectProperty(Long propertyId, String reason);
    PropertyResponse pauseProperty(Long propertyId);
    PropertyResponse resumeProperty(Long propertyId);
    List<PropertyResponse> getPropertiesByStatus(String statusName);
    Long countByStatus(String statusName);
    List<PropertyResponse> getPendingProperties();
    List<PropertyResponse> getUserPropertiesByStatus(Long userId, String statusName);

    // Thêm các method mới
    PropertyResponse resubmitProperty(Long propertyId);
    PropertyResponse markAsCompleted(Long propertyId);
    PropertyResponse markAsExpired(Long propertyId);
    void deleteProperty(Long propertyId);
    void restoreProperty(Long propertyId);
    PropertyResponse getPropertyDetailForAdmin(Long propertyId);
    List<PropertyResponse> searchProperties(Map<String, Object> filters, int page, int size);
    List<PropertyResponse> getRecentProperties(int limit);
//    List<PropertyResponse> getPropertiesNeedingAttention();

    // Thêm method cho thống kê nâng cao
    Map<String, Long> getApprovalStatistics();
}