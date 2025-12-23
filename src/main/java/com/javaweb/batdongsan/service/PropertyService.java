package com.javaweb.batdongsan.service;

import com.javaweb.batdongsan.entity.Property;
import com.javaweb.batdongsan.model.request.property.PropertyFilterRequest;
import com.javaweb.batdongsan.model.request.property.PropertyRequest;
import com.javaweb.batdongsan.model.response.property.PropertyResponse;
import jakarta.validation.Valid;

import java.util.List;
import java.util.Map;

public interface PropertyService {
    PropertyResponse createProperty(PropertyRequest request);
    List<PropertyResponse> getAllProperties();
    PropertyResponse getPropertyById(Long id);
    PropertyResponse updateProperty(Long id, PropertyRequest request);
    void deleteProperty(Long id);

    // lấy tăng hoặc giảm bao nhiêu % so với thg trucows
    Map<String, Object> getPropertyStatistics();

    List<PropertyResponse> getAllProperties(PropertyFilterRequest filter);
}
