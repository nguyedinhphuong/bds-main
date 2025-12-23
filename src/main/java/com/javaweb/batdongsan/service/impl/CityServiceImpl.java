package com.javaweb.batdongsan.service.impl;

import com.javaweb.batdongsan.entity.City;
import com.javaweb.batdongsan.repository.CityRepository;
import com.javaweb.batdongsan.service.CityService;
import lombok.RequiredArgsConstructor;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
@RequiredArgsConstructor
public class CityServiceImpl implements CityService {

    @Autowired
    CityRepository cityRepository;
    @Override
    public List<City> getAllCitiesWithDistricts() {
        return cityRepository.findAll();
    }

    @Override
    public City getCityById(Long id) {
        return cityRepository.findById(id).orElseThrow( () -> new RuntimeException("Không tìm thấy thành phố có ID = "+ id));
    }
}
