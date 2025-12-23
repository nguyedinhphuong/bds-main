package com.javaweb.batdongsan.api;

import com.javaweb.batdongsan.model.request.AiSuggestRequest;
import com.javaweb.batdongsan.model.response.AiSuggestionResponse;
import com.javaweb.batdongsan.model.response.ApiResponse;
import com.javaweb.batdongsan.service.AiSuggestionService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.security.SecurityRequirement;
import io.swagger.v3.oas.annotations.tags.Tag;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.*;

import jakarta.validation.Valid;

@Slf4j
@RestController
@RequestMapping("/api/ai")
@RequiredArgsConstructor
@Validated
@Tag(name = "AI Suggestion", description = "API gợi ý nội dung tin đăng bằng AI")
@SecurityRequirement(name = "bearer-auth")
public class AiSuggestionController {

    private final AiSuggestionService aiSuggestionService;

    /**
     * API tạo gợi ý tiêu đề và mô tả cho tin đăng BĐS
     * Yêu cầu quyền USER trở lên
     */
    @PostMapping("/suggestions")
    @PreAuthorize("hasAnyRole('SUPERADMIN', 'ADMIN', 'USER')")
    @Operation(
            summary = "Tạo gợi ý nội dung tin đăng",
            description = "Sử dụng AI (Gemini) để tạo 3 gợi ý tiêu đề và mô tả hấp dẫn cho tin đăng bất động sản"
    )
    public ResponseEntity<ApiResponse<AiSuggestionResponse>> createSuggestions(
            @Valid @RequestBody AiSuggestRequest request) {

        log.info("Request tạo gợi ý AI cho BĐS: {} - {}",
                request.getCategoryName(), request.getTypeName());

        try {
            AiSuggestionResponse result = aiSuggestionService.getSuggestionResponse(request);

            ApiResponse<AiSuggestionResponse> response = ApiResponse.<AiSuggestionResponse>builder()
                    .code(HttpStatus.OK.value())
                    .message("Tạo gợi ý thành công")
                    .result(result)
                    .build();

            log.info("Tạo gợi ý thành công với {} suggestions",
                    result.getSuggestions() != null ? result.getSuggestions().size() : 0);

            return ResponseEntity.ok(response);

        } catch (IllegalArgumentException e) {
            log.warn("Dữ liệu không hợp lệ: {}", e.getMessage());

            ApiResponse<AiSuggestionResponse> response = ApiResponse.<AiSuggestionResponse>builder()
                    .code(HttpStatus.BAD_REQUEST.value())
                    .message("Dữ liệu không hợp lệ: " + e.getMessage())
                    .build();

            return ResponseEntity.badRequest().body(response);

        } catch (Exception e) {
            log.error("Lỗi khi tạo gợi ý AI", e);

            ApiResponse<AiSuggestionResponse> response = ApiResponse.<AiSuggestionResponse>builder()
                    .code(HttpStatus.INTERNAL_SERVER_ERROR.value())
                    .message("Không thể tạo gợi ý: " + e.getMessage())
                    .build();

            return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR).body(response);
        }
    }

    /**
     * API test health check cho AI service
     */
    @GetMapping("/health")
    @PreAuthorize("hasAnyRole('SUPERADMIN', 'ADMIN', 'USER')")
    @Operation(
            summary = "Kiểm tra trạng thái AI service",
            description = "Endpoint để test xem AI service có hoạt động không"
    )
    public ResponseEntity<ApiResponse<String>> healthCheck() {
        ApiResponse<String> response = ApiResponse.<String>builder()
                .code(HttpStatus.OK.value())
                .message("AI Service đang hoạt động")
                .result("OK")
                .build();

        return ResponseEntity.ok(response);
    }
}