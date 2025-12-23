package com.javaweb.batdongsan.service.impl;

import com.javaweb.batdongsan.converter.ActivityLogConverter;
import com.javaweb.batdongsan.entity.ActivityLog;
import com.javaweb.batdongsan.enums.ActivityType;
import com.javaweb.batdongsan.enums.ModuleType;
import com.javaweb.batdongsan.model.response.ActivityLogResponse;
import com.javaweb.batdongsan.repository.ActivityLogRepository;
import com.javaweb.batdongsan.service.ActivityLogService;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Sort;
import org.springframework.scheduling.annotation.Async;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDateTime;
import java.util.List;
import java.util.stream.Collectors;

@Service
@RequiredArgsConstructor
@Slf4j
public class ActivityLogServiceImpl implements ActivityLogService {

    private final ActivityLogRepository activityLogRepository;
    private final ActivityLogConverter activityLogConverter;

    @Override
    @Async
    @Transactional
    public void log(
            ActivityType activityType,
            ModuleType moduleType,
            Long userId,
            String userName,
            String description,
            String ipAddress,
            String userAgent
    ) {
        try {
            ActivityLog activityLog = ActivityLog.builder()
                    .userId(userId)
                    .userName(userName)
                    .action(activityType.name())
                    .module(moduleType.name())
                    .description(description)
                    .ipAddress(ipAddress)
                    .userAgent(userAgent)
                    .isSuccess(true)
                    .build();

            activityLogRepository.save(activityLog);
            log.info("Activity log saved: {} - {} by {}", activityType, moduleType, userName);
        } catch (Exception e) {
            log.error("Error saving activity log: {}", e.getMessage(), e);
        }
    }

    @Override
    @Transactional(readOnly = true)
    public Page<ActivityLogResponse> getAllLogs(Pageable pageable) {
        return activityLogRepository.findAll(pageable)
                .map(activityLogConverter::toResponse);
    }

    @Override
    @Transactional(readOnly = true)
    public Page<ActivityLogResponse> getLogsByUserId(Long userId, Pageable pageable) {
        return activityLogRepository.findByUserId(userId, pageable)
                .map(activityLogConverter::toResponse);
    }

    @Override
    @Transactional(readOnly = true)
    public Page<ActivityLogResponse> getLogsByModule(String module, Pageable pageable) {
        return activityLogRepository.findByModule(module, pageable)
                .map(activityLogConverter::toResponse);
    }

    @Override
    @Transactional(readOnly = true)
    public Page<ActivityLogResponse> getLogsByAction(String action, Pageable pageable) {
        return activityLogRepository.findByAction(action, pageable)
                .map(activityLogConverter::toResponse);
    }

    @Override
    @Transactional(readOnly = true)
    public Page<ActivityLogResponse> getLogsByDateRange(LocalDateTime start, LocalDateTime end, Pageable pageable) {
        return activityLogRepository.findByCreatedAtBetween(start, end, pageable)
                .map(activityLogConverter::toResponse);
    }

    @Override
    @Transactional(readOnly = true)
    public List<ActivityLogResponse> getRecentLogsByUser(Long userId, int limit) {
        Pageable pageable = PageRequest.of(0, limit, Sort.by("createdAt").descending());
        return activityLogRepository.findByUserId(userId, pageable)
                .getContent()
                .stream()
                .map(activityLogConverter::toResponse)
                .collect(Collectors.toList());
    }
}