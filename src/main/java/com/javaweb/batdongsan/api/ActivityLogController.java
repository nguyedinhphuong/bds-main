package com.javaweb.batdongsan.api;

import com.javaweb.batdongsan.model.response.ActivityLogResponse;
import com.javaweb.batdongsan.model.response.ApiResponse;
import com.javaweb.batdongsan.service.ActivityLogService;
import lombok.RequiredArgsConstructor;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Sort;
import org.springframework.format.annotation.DateTimeFormat;
import org.springframework.http.ResponseEntity;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.*;

import java.time.LocalDateTime;
import java.util.List;

@RestController
@RequestMapping("/api/activity-logs")
@RequiredArgsConstructor
public class ActivityLogController {

    private final ActivityLogService activityLogService;

    /**
     * Lấy danh sách tất cả activity logs (có phân trang)
     */
    @GetMapping("/getAllLogs")
    @PreAuthorize("hasAnyRole('ADMIN','SUPERADMIN')")
    public ResponseEntity<ApiResponse<Page<ActivityLogResponse>>> getAllLogs(
            @RequestParam(defaultValue = "0") int page,
            @RequestParam(defaultValue = "20") int size,
            @RequestParam(defaultValue = "createdAt") String sortBy,
            @RequestParam(defaultValue = "DESC") String sortDir
    ) {
        Sort sort = sortDir.equalsIgnoreCase("ASC")
                ? Sort.by(sortBy).ascending()
                : Sort.by(sortBy).descending();

        Pageable pageable = PageRequest.of(page, size, sort);
        Page<ActivityLogResponse> logs = activityLogService.getAllLogs(pageable);

        return ResponseEntity.ok(
                ApiResponse.<Page<ActivityLogResponse>>builder()
                        .code(1000)
                        .message("Lấy danh sách activity logs thành công")
                        .result(logs)
                        .build()
        );
    }

    /**
     * Lấy activity logs theo userId
     */
    @GetMapping("/user/{userId}")
    @PreAuthorize("hasAnyRole('ADMIN','SUPERADMIN') or #userId == authentication.principal.id")
    public ResponseEntity<ApiResponse<Page<ActivityLogResponse>>> getLogsByUser(
            @PathVariable Long userId,
            @RequestParam(defaultValue = "0") int page,
            @RequestParam(defaultValue = "20") int size
    ) {
        Pageable pageable = PageRequest.of(page, size, Sort.by("createdAt").descending());
        Page<ActivityLogResponse> logs = activityLogService.getLogsByUserId(userId, pageable);

        return ResponseEntity.ok(
                ApiResponse.<Page<ActivityLogResponse>>builder()
                        .code(1000)
                        .message("Lấy logs của user thành công")
                        .result(logs)
                        .build()
        );
    }

    /**
     * Lấy logs gần đây của user (không phân trang)
     */
    @GetMapping("/user/{userId}/recent")
    @PreAuthorize("hasAnyRole('ADMIN','SUPERADMIN') or #userId == authentication.principal.id")
    public ResponseEntity<ApiResponse<List<ActivityLogResponse>>> getRecentLogsByUser(
            @PathVariable Long userId,
            @RequestParam(defaultValue = "10") int limit
    ) {
        List<ActivityLogResponse> logs = activityLogService.getRecentLogsByUser(userId, limit);

        return ResponseEntity.ok(
                ApiResponse.<List<ActivityLogResponse>>builder()
                        .code(1000)
                        .message("Lấy logs gần đây thành công")
                        .result(logs)
                        .build()
        );
    }

    /**
     * Lấy activity logs theo module
     */
    @GetMapping("/module/{module}")
    @PreAuthorize("hasAnyRole('ADMIN','SUPERADMIN')")

    public ResponseEntity<ApiResponse<Page<ActivityLogResponse>>> getLogsByModule(
            @PathVariable String module,
            @RequestParam(defaultValue = "0") int page,
            @RequestParam(defaultValue = "20") int size
    ) {
        Pageable pageable = PageRequest.of(page, size, Sort.by("createdAt").descending());
        Page<ActivityLogResponse> logs = activityLogService.getLogsByModule(module, pageable);

        return ResponseEntity.ok(
                ApiResponse.<Page<ActivityLogResponse>>builder()
                        .code(1000)
                        .message("Lấy logs theo module thành công")
                        .result(logs)
                        .build()
        );
    }

    /**
     * Lấy activity logs theo action
     */
    @GetMapping("/action/{action}")
    @PreAuthorize("hasAnyRole('ADMIN','SUPERADMIN')")
    public ResponseEntity<ApiResponse<Page<ActivityLogResponse>>> getLogsByAction(
            @PathVariable String action,
            @RequestParam(defaultValue = "0") int page,
            @RequestParam(defaultValue = "20") int size
    ) {
        Pageable pageable = PageRequest.of(page, size, Sort.by("createdAt").descending());
        Page<ActivityLogResponse> logs = activityLogService.getLogsByAction(action, pageable);

        return ResponseEntity.ok(
                ApiResponse.<Page<ActivityLogResponse>>builder()
                        .code(1000)
                        .message("Lấy logs theo action thành công")
                        .result(logs)
                        .build()
        );
    }

    /**
     * Lấy activity logs theo khoảng thời gian
     */
    @GetMapping("/date-range")
    @PreAuthorize("hasAnyRole('ADMIN','SUPERADMIN')")
    public ResponseEntity<ApiResponse<Page<ActivityLogResponse>>> getLogsByDateRange(
            @RequestParam @DateTimeFormat(iso = DateTimeFormat.ISO.DATE_TIME) LocalDateTime startDate,
            @RequestParam @DateTimeFormat(iso = DateTimeFormat.ISO.DATE_TIME) LocalDateTime endDate,
            @RequestParam(defaultValue = "0") int page,
            @RequestParam(defaultValue = "20") int size
    ) {
        Pageable pageable = PageRequest.of(page, size, Sort.by("createdAt").descending());
        Page<ActivityLogResponse> logs = activityLogService.getLogsByDateRange(startDate, endDate, pageable);

        return ResponseEntity.ok(
                ApiResponse.<Page<ActivityLogResponse>>builder()
                        .code(1000)
                        .message("Lấy logs theo khoảng thời gian thành công")
                        .result(logs)
                        .build()
        );
    }
}
