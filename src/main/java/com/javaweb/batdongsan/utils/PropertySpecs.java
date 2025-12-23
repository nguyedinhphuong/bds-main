package com.javaweb.batdongsan.utils;

import com.javaweb.batdongsan.entity.Property;
import org.springframework.data.jpa.domain.Specification;

public class PropertySpecs {
    public static Specification<Property> hasStatus(String status) {
        return (root, query, cb) -> status == null || status.isEmpty()
                ? cb.conjunction()
                : cb.equal(root.join("status").get("name"), status);
    }

    public static Specification<Property> containsKeyword(String keyword) {
        return (root, query, cb) -> keyword == null || keyword.isEmpty()
                ? cb.conjunction()
                : cb.or(
                cb.like(cb.lower(root.get("title")), "%" + keyword.toLowerCase() + "%"),
                cb.like(cb.lower(root.get("address")), "%" + keyword.toLowerCase() + "%")
        );
    }
}