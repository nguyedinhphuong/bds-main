package com.javaweb.batdongsan.service;

import com.javaweb.batdongsan.entity.City;

import java.util.List;

public interface CityService {

    List<City> getAllCitiesWithDistricts();
    City getCityById(Long id);
}
