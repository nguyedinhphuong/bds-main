package com.javaweb.batdongsan.config;


import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.scheduling.annotation.EnableAsync;
import org.springframework.scheduling.concurrent.ThreadPoolTaskExecutor;

import java.util.concurrent.Executor;

@Configuration
@EnableAsync
public class AsyncConfig {

    // Thread Pook chạy đa luồng
    public static final String CLOUDINARY_EXECUTOR = "cloudinaryExecutor";

    @Bean(name = CLOUDINARY_EXECUTOR)
    public Executor cloudinaryExecutor() {

        ThreadPoolTaskExecutor executor = new ThreadPoolTaskExecutor();

        // SỐ luồng tối thiểu được tạo
        executor.setCorePoolSize(5);

        //Số luồng tối da
        executor.setMaxPoolSize(10);

        // Kích thucows hàng đợi thêm luồng mới
        executor.setQueueCapacity(100);
        executor.setThreadNamePrefix("Cloudinary-Upload-");
        executor.initialize();

        return executor;
    }
}
