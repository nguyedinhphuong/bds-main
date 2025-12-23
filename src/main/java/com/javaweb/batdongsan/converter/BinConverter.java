package com.javaweb.batdongsan.converter;

import com.javaweb.batdongsan.entity.Property;
import com.javaweb.batdongsan.entity.PropertyStatus;
import org.springframework.stereotype.Component;
import com.javaweb.batdongsan.model.response.BinResponse;

import java.time.LocalDateTime;
import java.time.temporal.ChronoUnit;

@Component
public class BinConverter {

    private static final int DAYS_UNTIL_PERMANENT_DELETE = 30;

    public BinResponse toResponse(Property p) {
        if (p == null) return null;

        LocalDateTime expiryDate = p.getDeletedDate() != null
                ? p.getDeletedDate().plusDays(DAYS_UNTIL_PERMANENT_DELETE)
                : null;

        Integer daysRemaining = null;
        Boolean isExpiringSoon = false;

        if (expiryDate != null) {
            daysRemaining = (int) ChronoUnit.DAYS.between(LocalDateTime.now(), expiryDate);
            isExpiringSoon = daysRemaining <= 7;
        }

        // Lấy thumbnail
        String thumbnailUrl = null;
        if (p.getImages() != null && !p.getImages().isEmpty()) {
            thumbnailUrl = p.getImages().get(0).getImageUrl();
        }

        return BinResponse.builder()
                .id(p.getId())
                .title(p.getTitle())
                .address(p.getAddress())
                .city(p.getCity())
                .district(p.getDistrict())
                .price(p.getPrice())
                .area(p.getArea())

                .categoryName(p.getCategory() != null ? p.getCategory().getName() : null)
                .typeName(p.getType() != null ? p.getType().getName() : null)

                // Sử dụng approvalStatus thay vì status cũ
                .approvalStatusName(safeGetApprovalStatusName(p.getApprovalStatus()))

                .thumbnailUrl(thumbnailUrl)

                .deletedBy(p.getDeletedBy())
                .deletedDate(p.getDeletedDate())
                .deletionReason(p.getDeletionReason())

                .expiryDate(expiryDate)
                .daysRemaining(daysRemaining)
                .isExpiringSoon(isExpiringSoon)
                .build();
    }

    /**
     * Lấy tên approvalStatus một cách an toàn
     * Xử lý trường hợp proxy hoặc status đã bị xóa
     */
    private String safeGetApprovalStatusName(PropertyStatus approvalStatus) {
        if (approvalStatus == null) {
            return "Không xác định";
        }

        try {
            String name = approvalStatus.getName();
            return (name != null && !name.isEmpty()) ? name : "Không xác định";
        } catch (Exception e) {
            System.err.println("Warning: Cannot get approvalStatus name: " + e.getMessage());
            return "Trạng thái không tồn tại";
        }
    }
}