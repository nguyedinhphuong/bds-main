package com.javaweb.batdongsan.entity;

import jakarta.persistence.*;
import lombok.*;
import lombok.experimental.FieldDefaults;
import lombok.experimental.SuperBuilder;
import org.hibernate.annotations.CreationTimestamp;

import java.time.LocalDateTime;

@Entity
@Data
@NoArgsConstructor
@AllArgsConstructor
@SuperBuilder
@FieldDefaults(level = AccessLevel.PRIVATE)
@Table(name = "activity_log")
public class ActivityLog extends BaseEntity {

    // ======== NGƯỜI THỰC HIỆN ========
    @Column(name = "user_id")
    Long userId;

    @Column(name = "user_name", length = 100)
    String userName;

    // ======== HÀNH ĐỘNG ========
    @Column(length = 50, nullable = false)
    String action; // CREATE, UPDATE, DELETE...

    @Column(length = 100)
    String module; // Ví dụ: PROPERTY, USER, PROJECT

    @Column
    Long entityId; // ID của đối tượng bị tác động

    // ======== MÔ TẢ ========
    @Column(columnDefinition = "TEXT")
    String description;

    // ======== THÔNG TIN YÊU CẦU ========
    @Column(length = 45)
    String ipAddress;

    @Column(length = 255)
    String userAgent;

    // ======== TRẠNG THÁI & THỜI GIAN ========
    @Column
    Boolean isSuccess = true;

    @CreationTimestamp
    @Column(nullable = false, updatable = false)
    LocalDateTime createdAt;
}
