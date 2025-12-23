package com.javaweb.batdongsan.service.impl;

import com.javaweb.batdongsan.entity.District;
import com.javaweb.batdongsan.repository.DistrictRepository;
import com.javaweb.batdongsan.service.DistrictService;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
@RequiredArgsConstructor
public class DistrictServiceImpl implements DistrictService {
    private final DistrictRepository districtRepository;

    @Override
    public List<District> getAllDistricts() {
        return districtRepository.findAll();
    }
}
