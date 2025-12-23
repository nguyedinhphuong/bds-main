package com.javaweb.batdongsan.converter;

import com.javaweb.batdongsan.entity.*;
import com.javaweb.batdongsan.model.request.property.PropertyRequest;
import com.javaweb.batdongsan.model.response.property.PropertyResponse;
import com.javaweb.batdongsan.model.response.property_status.PropertyStatusResponse;
import org.springframework.stereotype.Component;

import java.util.ArrayList;
import java.util.List;
import java.util.Objects;
import java.util.stream.Collectors;

@Component
public class PropertyConverter {
    private PropertyStatusResponse approvalStatus; // Object đầy đủ
    private String statusName;
    public Property toEntity(PropertyRequest request, PropertyCategory category, PropertyType type, PropertyStatus status, Project project, User user, City city, District district) {
        Property property = new Property();
// ====== THÔNG TIN CƠ BẢN  ======
        property.setTitle(request.getTitle());
        property.setDescription(request.getDescription());
        property.setPrice(request.getPrice());
        property.setArea(request.getArea());
        property.setAddress(request.getAddress());
        property.setCity(city != null ? city.getName() : request.getCity());
        property.setDistrict(district != null ? district.getName() : request.getDistrict());

        property.setRoom(request.getRoom());
        property.setBathroom(request.getBathroom());
        property.setDirection(request.getDirection());
        property.setFloorCount(request.getFloorCount()); // Số tầng
        property.setBalconyDirection(request.getBalconyDirection()); // Hướng ban công
        property.setRoadWidth(request.getRoadWidth()); // Đường vào
        property.setFrontWidth(request.getFrontWidth()); // Mặt tiền

// ====== GIÁ DỊCH VỤ (MỚI) ======
        property.setElectricPrice(request.getElectricPrice()); // Giá điện
        property.setWaterPrice(request.getWaterPrice()); // Giá nước
        property.setInternetPrice(request.getInternetPrice()); // Giá internet
        property.setFurniture(request.getFurniture());
// ====== THÔNG TIN LIÊN HỆ (MỚI) ======
        property.setContactName(request.getContactName()); // Tên liên hệ
        property.setContactPhone(request.getContactPhone()); // SĐT liên hệ
        property.setContactEmail(request.getContactEmail()); // Email liên hệ

// ====== QUAN HỆ VỚI CÁC ENTITY KHÁC  ======
        property.setCategory(category);
        property.setType(type);
        property.setStatus(status);
        property.setProject(project);
        property.setUser(user);

// ====== AUDIT FIELDS  ======
        property.setCreatedBy(user.getName());
        property.setCreatedDate(user.getCreatedDate());
        return property;
    }

    // Cập nhật method toResponse() trong PropertyConverter.java
    public PropertyResponse toResponse(Property property) {
        if (property == null) {
            return null;
        }

        PropertyResponse response = new PropertyResponse();

        // Basic fields
        response.setId(property.getId());
        response.setTitle(property.getTitle());
        response.setDescription(property.getDescription());
        response.setPrice(property.getPrice());
        response.setArea(property.getArea());
        response.setAddress(property.getAddress());
        response.setCity(property.getCity());
        response.setDistrict(property.getDistrict());
        response.setRoom(property.getRoom());
        response.setBathroom(property.getBathroom());
        response.setDirection(property.getDirection());

        // New fields
        response.setFloorCount(property.getFloorCount());
        response.setBalconyDirection(property.getBalconyDirection());
        response.setRoadWidth(property.getRoadWidth());
        response.setFrontWidth(property.getFrontWidth());
        response.setElectricPrice(property.getElectricPrice());
        response.setWaterPrice(property.getWaterPrice());
        response.setInternetPrice(property.getInternetPrice());
        response.setContactName(property.getContactName());
        response.setContactPhone(property.getContactPhone());
        response.setContactEmail(property.getContactEmail());

        // Furniture enum
        if (property.getFurniture() != null) {
            response.setFurniture(property.getFurniture());
            String furnitureLabel = switch (property.getFurniture()) {
                case TRONG -> "Trống";
                case CO_BAN -> "Cơ bản";
                case DAY_DU -> "Đầy đủ";
            };
            response.setFurnitureLabel(furnitureLabel);
        }

        // === FIX: XỬ LÝ APPROVAL STATUS ===
        if (property.getApprovalStatus() != null) {
            PropertyStatusResponse statusResponse = PropertyStatusResponse.builder()
                    .id(property.getApprovalStatus().getId())
                    .name(property.getApprovalStatus().getName())
                    .build();
            response.setApprovalStatus(statusResponse);

            response.setStatusName(property.getApprovalStatus().getName());
        } else {
            response.setStatusName("pending");
            System.out.println(" Property ID " + property.getId() + " không có approvalStatus!");
        }

        response.setRejectReason(property.getRejectReason());
        response.setApprovedDate(property.getApprovedDate());
        response.setApprovedBy(property.getApprovedBy());
        response.setSubmittedDate(property.getSubmittedDate());

        if (property.getCategory() != null) {
            response.setCategoryName(property.getCategory().getName());
        }


        if (property.getType() != null) {
            response.setTypeName(property.getType().getName());
        }

        if (property.getProject() != null) {
            response.setProjectName(property.getProject().getName());
        }

        if (property.getImages() != null && !property.getImages().isEmpty()) {
            List<String> imageUrls = property.getImages().stream()
                    .map(Image::getImageUrl)
                    .collect(Collectors.toList());
            response.setImageUrls(imageUrls);
        }

        response.setCreatedBy(property.getCreatedBy());
        response.setCreatedDate(property.getCreatedDate());
        response.setModifiedBy(property.getModifiedBy());
        response.setModifiedDate(property.getModifiedDate());

        return response;
    }
}
