package com.javaweb.batdongsan.api;

import com.javaweb.batdongsan.entity.Property;
import com.javaweb.batdongsan.model.request.property.PropertyFilterRequest;
import com.javaweb.batdongsan.model.request.property.PropertyRequest;
import com.javaweb.batdongsan.model.response.ApiResponse;
import com.javaweb.batdongsan.model.response.property.PropertyResponse;
import com.javaweb.batdongsan.service.PropertyService;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Map;

@RestController
@RequestMapping("/api/properties")
@RequiredArgsConstructor
public class PropertyController {

    private final PropertyService propertyService;

    @PostMapping(value = "/create", consumes = MediaType.MULTIPART_FORM_DATA_VALUE)
    public ResponseEntity<PropertyResponse> createProperty(@Valid @ModelAttribute PropertyRequest request) {
        PropertyResponse response = propertyService.createProperty(request);
        return ResponseEntity.ok(response);
    }

    @GetMapping("/getAllProperties")
    public List<PropertyResponse> getAllProperties() {
        return propertyService.getAllProperties();
    }

    @GetMapping("/get/{id}")
    public PropertyResponse getPropertyById(@PathVariable Long id) {
        return propertyService.getPropertyById(id);
    }

    @PutMapping("/update/{id}")
    public PropertyResponse updateProperty(@PathVariable Long id, @ModelAttribute PropertyRequest request) {
        return propertyService.updateProperty(id, request);
    }

    @DeleteMapping("/delete/{id}")
    public String deleteProperty(@PathVariable Long id) {
        propertyService.deleteProperty(id);
        return "Xóa bất động sản thành công (ID: " + id + ")";
    }

    @GetMapping("/statistics")
    public ApiResponse<Map<String, Object>> propertyStatistics() {
        ApiResponse<Map<String, Object>> response = new ApiResponse<>();
        response.setResult(propertyService.getPropertyStatistics());
        return response ;
    }

    @PostMapping("/filter")
    public ApiResponse<List<PropertyResponse>> filterProperty(@RequestBody PropertyFilterRequest propertyFilterRequest) {
        ApiResponse<List<PropertyResponse>> response = new ApiResponse<>();
        response.setResult(propertyService.getAllProperties(propertyFilterRequest));
        return response;
    }

    // duyệt bài


}
