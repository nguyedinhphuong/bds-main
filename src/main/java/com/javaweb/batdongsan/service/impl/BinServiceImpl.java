package com.javaweb.batdongsan.service.impl;

import com.javaweb.batdongsan.converter.BinConverter;
import com.javaweb.batdongsan.entity.Property;
import com.javaweb.batdongsan.model.response.BinResponse;
import com.javaweb.batdongsan.repository.ImageRepository;
import com.javaweb.batdongsan.repository.PropertyRepository;
import com.javaweb.batdongsan.service.BinService;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;
import java.util.stream.Collectors;

@Service
@RequiredArgsConstructor
@Slf4j
public class BinServiceImpl implements BinService {

    private final PropertyRepository propertyRepository;
    private final BinConverter binConverter;
    private final ImageRepository imageRepository;

    @Override
    @Transactional(readOnly = true)
    public List<BinResponse> getDeletedProperties() {
        log.info("Fetching all deleted properties from database");

        List<Property> deletedProperties = propertyRepository.findAllDeleted();
        log.info("Found {} deleted properties", deletedProperties.size());

        return deletedProperties.stream()
                .map(property -> {
                    try {
                        return binConverter.toResponse(property);
                    } catch (Exception e) {
                        log.error("Error converting property ID: {} to BinResponse", property.getId(), e);
                        return null;
                    }
                })
                .filter(response -> response != null)
                .collect(Collectors.toList());
    }

    @Override
    @Transactional
    public void restore(Long id) {
        Property property = propertyRepository.findIncludingDeleted(id);

        if (property == null) {
            log.error("Property not found with ID: {}", id);
            throw new RuntimeException("Không tìm thấy bất động sản với ID: " + id);
        }

        if (Boolean.FALSE.equals(property.getDeleted())) {
            log.warn("Attempting to restore non-deleted property ID: {}", id);
            throw new RuntimeException("Bất động sản chưa bị xóa, không thể khôi phục ID: " + id);
        }

        // Khôi phục property về trạng thái trước khi xóa
        property.setDeleted(false);
        property.setDeletedDate(null);
        property.setDeletedBy(null);
        property.setDeletionReason(null);

        // Giữ nguyên approvalStatus - không reset về pending
        // Vì property có thể đã là active/paused trước khi bị xóa

        propertyRepository.save(property);
        log.info("Successfully restored property ID: {} with approvalStatus: {}",
                id, property.getApprovalStatus() != null ? property.getApprovalStatus().getName() : "null");
    }

    @Override
    @Transactional
    public void restoreMultiple(List<Long> ids) {
        if (ids == null || ids.isEmpty()) {
            log.warn("Restore multiple called with empty ID list");
            throw new RuntimeException("Danh sách ID không được để trống");
        }

        int successCount = 0;
        int failCount = 0;

        for (Long id : ids) {
            try {
                restore(id);
                successCount++;
            } catch (Exception e) {
                log.error("Failed to restore property ID: {}, error: {}", id, e.getMessage());
                failCount++;
            }
        }

        log.info("Restore multiple completed: {} success, {} failed out of {} total",
                successCount, failCount, ids.size());

        if (failCount > 0) {
            throw new RuntimeException(String.format(
                    "Khôi phục hoàn tất: %d thành công, %d thất bại", successCount, failCount));
        }
    }

    @Override
    @Transactional
    public void permanentDelete(Long id) {
        Property property = propertyRepository.findIncludingDeleted(id);

        if (property == null) {
            log.error("Property not found for permanent deletion with ID: {}", id);
            throw new RuntimeException("Không tìm thấy bất động sản với ID: " + id);
        }

        if (Boolean.FALSE.equals(property.getDeleted())) {
            log.warn("Attempting to permanently delete non-deleted property ID: {}", id);
            throw new RuntimeException("Chỉ có thể xóa vĩnh viễn bất động sản đã ở thùng rác");
        }

        // Xóa tất cả ảnh liên quan
        int deletedImages = imageRepository.deleteByPropertyId(id);
        log.info("Deleted {} images for property ID: {}", deletedImages, id);

        // Xóa vĩnh viễn property
        propertyRepository.hardDelete(id);
        log.info("Successfully permanent deleted property ID: {}", id);
    }

    @Override
    @Transactional
    public void permanentDeleteMultiple(List<Long> ids) {
        if (ids == null || ids.isEmpty()) {
            log.warn("Permanent delete multiple called with empty ID list");
            throw new RuntimeException("Danh sách ID không được để trống");
        }

        int successCount = 0;
        int failCount = 0;

        for (Long id : ids) {
            try {
                permanentDelete(id);
                successCount++;
            } catch (Exception e) {
                log.error("Failed to permanent delete property ID: {}, error: {}", id, e.getMessage());
                failCount++;
            }
        }

        log.info("Permanent delete multiple completed: {} success, {} failed out of {} total",
                successCount, failCount, ids.size());

        if (failCount > 0) {
            throw new RuntimeException(String.format(
                    "Xóa vĩnh viễn hoàn tất: %d thành công, %d thất bại", successCount, failCount));
        }
    }
}