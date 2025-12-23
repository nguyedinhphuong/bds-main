package com.javaweb.batdongsan.repository;

import com.javaweb.batdongsan.entity.ActivityLog;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.time.LocalDateTime;
import java.util.List;

@Repository
public interface ActivityLogRepository extends JpaRepository<ActivityLog, Long> {

    Page<ActivityLog> findByUserId(Long userId, Pageable pageable);

    Page<ActivityLog> findByModule(String module, Pageable pageable);

    Page<ActivityLog> findByAction(String action, Pageable pageable);

    Page<ActivityLog> findByCreatedAtBetween(LocalDateTime start, LocalDateTime end, Pageable pageable);

    List<ActivityLog> findTop10ByUserIdOrderByCreatedAtDesc(Long userId);
}