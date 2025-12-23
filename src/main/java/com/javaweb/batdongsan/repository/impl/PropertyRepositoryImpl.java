package com.javaweb.batdongsan.repository.impl;

import com.javaweb.batdongsan.entity.Property;
import com.javaweb.batdongsan.model.request.property.PropertyFilterRequest;
import com.javaweb.batdongsan.model.response.property.PropertyResponse;
import com.javaweb.batdongsan.repository.CityRepository;
import com.javaweb.batdongsan.repository.DistrictRepository;
import com.javaweb.batdongsan.repository.PropertyRepository;
import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import jakarta.persistence.Query;
import jakarta.persistence.criteria.CriteriaBuilder;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;
import org.springframework.util.StringUtils;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

@Repository
public class PropertyRepositoryImpl{

    @PersistenceContext // vùng nhớ tạm
    private EntityManager entityManager;

    @Autowired
    private CityRepository cityRepository;

    @Autowired
    private DistrictRepository districtRepository;

    public List<Property> findAllProperties(PropertyFilterRequest filter){
        StringBuilder sql =new StringBuilder(" select p from Property p where 1 = 1 ");

        Map<String, Object> params = new HashMap<>();
        // Trường select
        if(filter.getCategoryId() != null) {
            sql.append(" AND p.category.id = :categoryId ");
            params.put("categoryId", filter.getCategoryId());
        }
        if (filter.getTypeId() != null) {
            sql.append(" AND p.type.id = :typeId ");
            params.put("typeId", filter.getTypeId());
        }

        if (filter.getStatusId() != null) {
            sql.append(" AND p.status.id = :statusId ");
            params.put("statusId", filter.getStatusId());
        }

        if (filter.getProjectId() != null) {
            sql.append(" AND p.project.id = :projectId ");
            params.put("projectId", filter.getProjectId());
        }


        // Trong PropertyRepositoryImpl
        if (StringUtils.hasText(filter.getCity())) {
            String cityValue = filter.getCity().trim();
            sql.append(" AND LOWER(p.city) LIKE :city ");
            params.put("city", "%" + cityValue.toLowerCase() + "%");
        } else if (filter.getCityId() != null) {
            cityRepository.findById(filter.getCityId()).ifPresent(city -> {
                String cityName = city.getName().trim();
                sql.append(" AND LOWER(p.city) LIKE :city ");
                params.put("city", "%" + cityName.toLowerCase() + "%");
            });
        }

        if (StringUtils.hasText(filter.getDistrict())) {
            String districtValue = filter.getDistrict().trim();
            sql.append(" AND LOWER(p.district) LIKE :district ");
            params.put("district", "%" + districtValue.toLowerCase() + "%");
        } else if (filter.getDistrictId() != null) {
            districtRepository.findById(filter.getDistrictId()).ifPresent(district -> {
                String districtName = district.getName().trim();
                sql.append(" AND LOWER(p.district) LIKE :district ");
                params.put("district", "%" + districtName.toLowerCase() + "%");
            });
        }


        if(filter.getPriceFrom()!= null){
            sql.append(" AND p.price >= :priceFrom ");
            params.put("priceFrom", filter.getPriceFrom());
        }

        if(filter.getPriceTo()!= null) {
            sql.append(" AND p.price <= :priceTo ");
            params.put("priceTo", filter.getPriceTo());
        }
        if(filter.getAreaFrom()!= null){
            sql.append(" AND p.area >= : areaFrom ");
            params.put("areaFrom", filter.getAreaFrom());
        }

        if(filter.getAreaTo()!= null){
            sql.append(" AND p.area <= : areaTo ");
            params.put("areaTo", filter.getAreaTo());
        }

        if (StringUtils.hasText(filter.getCreatedBy())) {
            sql.append(" AND LOWER(p.createdBy) LIKE LOWER(:createdBy)");
            params.put("createdBy", "%" + filter.getCreatedBy().trim() + "%");
        }
        if(filter.getKeyword()!=null && !filter.getKeyword().isEmpty()) {
            sql.append(" AND (LOWER(p.title) LIKE LOWER(:keyword) OR LOWER(p.description) LIKE LOWER(:keyword) )");
            params.put("keyword", "%" + filter.getKeyword() + "%");
        }
        sql.append(" ORDER BY p.createdDate DESC");
        Query  query = entityManager.createQuery(sql.toString(),Property.class);

        for(Map.Entry<String,Object> entry : params.entrySet()) {
            query.setParameter(entry.getKey(), entry.getValue());
        }
        return query.getResultList();
    }




}
