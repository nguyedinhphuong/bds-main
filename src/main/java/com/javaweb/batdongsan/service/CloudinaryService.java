package com.javaweb.batdongsan.service;


import org.springframework.web.multipart.MultipartFile;

import java.util.concurrent.CompletableFuture;

public interface CloudinaryService {
    /**
     * Tải file lên Cloudinary một cách bất đồng bộ.
     * * @param file File cần upload.
     * @return CompletableFuture chứa secure URL của file đã upload.
     */
    CompletableFuture<String> uploadFile(MultipartFile file);
}
