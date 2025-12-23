package com.javaweb.batdongsan.api;

import com.javaweb.batdongsan.entity.District;
import com.javaweb.batdongsan.model.response.ApiResponse;
import com.javaweb.batdongsan.service.DistrictService;
import lombok.RequiredArgsConstructor;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import java.util.List;

@RestController
@RequestMapping("/api/district")
@RequiredArgsConstructor
public class DistrictController {

    @Autowired private DistrictService  districtService;

    @GetMapping("/getAll")
    public ApiResponse<List<District>> getAllDistricts() {
        ApiResponse<List<District>> apiResponse = new ApiResponse<>();
        apiResponse.setResult(districtService.getAllDistricts());
        return apiResponse;
    }
}
