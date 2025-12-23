package com.javaweb.batdongsan.service;

import com.javaweb.batdongsan.enums.ActivityType;
import com.javaweb.batdongsan.enums.ModuleType;
import com.javaweb.batdongsan.model.response.ActivityLogResponse;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;

import java.time.LocalDateTime;
import java.util.List;

public interface ActivityLogService {

    void log(
            ActivityType activityType,
            ModuleType moduleType,
            Long userId,
            String userName,
            String description,
            String ipAddress,
            String userAgent
    );

    Page<ActivityLogResponse> getAllLogs(Pageable pageable);

    Page<ActivityLogResponse> getLogsByUserId(Long userId, Pageable pageable);

    Page<ActivityLogResponse> getLogsByModule(String module, Pageable pageable);

    Page<ActivityLogResponse> getLogsByAction(String action, Pageable pageable);

    Page<ActivityLogResponse> getLogsByDateRange(LocalDateTime start, LocalDateTime end, Pageable pageable);

    List<ActivityLogResponse> getRecentLogsByUser(Long userId, int limit);
}