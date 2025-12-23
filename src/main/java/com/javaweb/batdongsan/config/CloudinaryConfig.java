package com.javaweb.batdongsan.config;

import com.cloudinary.Cloudinary;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;

import java.util.HashMap;
import java.util.Map;

@Configuration
public class CloudinaryConfig {

    @Bean
    public Cloudinary configKey() {
        Map<String, String> config = new HashMap<>();
        config.put("cloud_name", "diqhmct8x");
        config.put("api_key", "179868676314145");
        config.put("api_secret", "qixiXrtxyodqqid_EUPy5p0l2Gc");
        return new Cloudinary(config);
    }
}
