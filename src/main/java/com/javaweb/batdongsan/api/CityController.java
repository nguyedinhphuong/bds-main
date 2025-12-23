package com.javaweb.batdongsan.api;


import com.javaweb.batdongsan.entity.City;
import com.javaweb.batdongsan.model.response.ApiResponse;
import com.javaweb.batdongsan.service.CityService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import java.util.List;

@RestController
@RequestMapping("/api/city/")
public class CityController {

    @Autowired
    private CityService cityService;

    @GetMapping("/getAll")
    public ApiResponse<List<City>> getAll() {
        ApiResponse<List<City>> apiResponse = new ApiResponse<>();
        apiResponse.setResult(cityService.getAllCitiesWithDistricts());
        return apiResponse;
    }

    @GetMapping("/getById")
    public ApiResponse<City> getById(Long id) {
        ApiResponse<City> apiResponse = new ApiResponse<>();
        apiResponse.setResult(cityService.getCityById(id));
        return apiResponse;
    }
}
