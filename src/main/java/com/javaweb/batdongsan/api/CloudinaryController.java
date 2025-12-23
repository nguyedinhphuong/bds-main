package com.javaweb.batdongsan.api;

import com.javaweb.batdongsan.model.response.ApiResponse;
import com.javaweb.batdongsan.service.CloudinaryService;
import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;

import java.util.Collections;
import java.util.Map;
import java.util.concurrent.CompletableFuture; // <-- Quan trọng!

@RestController
@RequestMapping("/api/cloudinary")
@RequiredArgsConstructor
public class CloudinaryController {

    private final CloudinaryService cloudinaryService;

    @PostMapping("/upload")
    public CompletableFuture<ResponseEntity<ApiResponse<Map<String, String>>>> uploadFile(@RequestParam("file") MultipartFile file) {

        CompletableFuture<String> uploadFuture = cloudinaryService.uploadFile(file);

        return uploadFuture
                // Khi upload thành công: Trả về HTTP 200 OK
                .thenApply(url -> {
                    // Dữ liệu trả về
                    Map<String, String> data = Collections.singletonMap("url", url);

                    // Xây dựng Response Entity
                    ApiResponse<Map<String, String>> apiResponse = ApiResponse.<Map<String, String>>builder()
                            .code(HttpStatus.OK.value())
                            .message("Upload file thành công.")
                            .result(data)
                            .build();

                    return ResponseEntity.ok(apiResponse);
                })
                // Khi upload thất bại (nếu CloudinaryService ném exception)
                .exceptionally(ex -> {
                    // Log lỗi (thực tế nên dùng Logger)
                    System.err.println("Upload failed in Controller: " + ex.getMessage());

                    // Trả về HTTP 500 Internal Server Error
                    ApiResponse<Map<String, String>> apiResponse = ApiResponse.<Map<String, String>>builder()
                            .code(HttpStatus.INTERNAL_SERVER_ERROR.value())
                            .message("Upload file thất bại do lỗi hệ thống: " + ex.getMessage())
                            .result(null)
                            .build();

                    return new ResponseEntity<>(apiResponse, HttpStatus.INTERNAL_SERVER_ERROR);
                });
    }
}