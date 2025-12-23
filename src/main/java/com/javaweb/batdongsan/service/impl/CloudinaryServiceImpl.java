package com.javaweb.batdongsan.service.impl;

import com.cloudinary.Cloudinary;
import com.cloudinary.utils.ObjectUtils;
import com.javaweb.batdongsan.config.AsyncConfig;
import com.javaweb.batdongsan.service.CloudinaryService;
import lombok.RequiredArgsConstructor;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.scheduling.annotation.Async;
import org.springframework.stereotype.Service;
import org.springframework.web.multipart.MultipartFile;

import java.io.IOException;
import java.util.Map;
import java.util.Objects;
import java.util.concurrent.CompletableFuture;

@Service
@RequiredArgsConstructor
public class CloudinaryServiceImpl implements CloudinaryService {

    private static final Logger logger = LoggerFactory.getLogger(CloudinaryServiceImpl.class);
    private final Cloudinary cloudinary;

    @Async(AsyncConfig.CLOUDINARY_EXECUTOR)
    @Override
    public CompletableFuture<String> uploadFile(MultipartFile file) {
//CompletableFuture<String> Cho phép Controller trả lời ngay lập tức (HTTP 202 Accepted) mà không chờ upload xong.
        if(file == null || file.isEmpty() || Objects.requireNonNull(file.getOriginalFilename()).isEmpty()) {
            logger.warn("Attempted to upload a null or empty file. Returning null.");
            return CompletableFuture.completedFuture(null);
        }

        try {
            Map<String, Object> params = ObjectUtils.asMap("resource_type", "auto");
            @SuppressWarnings("rawtypes")
            Map uploadResult = cloudinary.uploader().upload(file.getBytes(), params);

            Object secureUrl = uploadResult.get("secure_url");
            if (secureUrl == null) {
                // Ném ngoại lệ, CompletableFuture sẽ tự động bọc lỗi này.
                throw new RuntimeException("Upload failed: secure_url is missing.");
            }

            String url = secureUrl.toString();
            logger.info("Successfully uploaded file: {}", url);
            // 3. Trả về kết quả trong CompletableFuture
            return CompletableFuture.completedFuture(url);

        }catch (IOException e) {
            logger.error("Error processing or uploading file: {}", file.getOriginalFilename(), e);
            // Trả về một CompletableFuture báo lỗi
            return CompletableFuture.failedFuture(new RuntimeException("Lỗi đọc hoặc upload file.", e));
        }
    }
}
