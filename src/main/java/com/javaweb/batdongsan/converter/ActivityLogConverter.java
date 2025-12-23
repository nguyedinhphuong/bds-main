package com.javaweb.batdongsan.converter;

import com.javaweb.batdongsan.entity.ActivityLog;
import com.javaweb.batdongsan.model.response.ActivityLogResponse;
import org.springframework.stereotype.Component;

import java.util.List;
import java.util.stream.Collectors;

@Component
public class ActivityLogConverter {

    public ActivityLogResponse toResponse(ActivityLog entity){
        if(entity == null) return null;

        ActivityLogResponse response = new ActivityLogResponse();
            response.setId(entity.getId());
            response.setUserName(entity.getUserName());
            response.setAction(entity.getAction());
            response.setModule(entity.getModule());
            response.setDescription(entity.getDescription());
            response.setIpAddress(entity.getIpAddress());
            response.setUserAgent(entity.getUserAgent());
            response.setCreatedAt(entity.getCreatedAt());
        return response;
    }

    public List<ActivityLogResponse> toResponseList(List<ActivityLog> entityList){
        if(entityList == null || entityList.isEmpty()) return List.of();
        return entityList.stream()
                .map(this::toResponse)
                .collect(Collectors.toList());
    }
}
