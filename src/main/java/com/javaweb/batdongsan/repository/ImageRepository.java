package com.javaweb.batdongsan.repository;

import com.javaweb.batdongsan.entity.Image;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Modifying;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

@Repository
public interface ImageRepository extends JpaRepository<Image, Long> {
    /**
     * Xóa tất cả images của một property
     * QUAN TRỌNG: Phải dùng native query và xóa trước property để tránh foreign key constraint
     */
    @Modifying
    @Query(value = "DELETE FROM image WHERE property_id = :propertyId", nativeQuery = true)
    int deleteByPropertyId(@Param("propertyId") Long propertyId);
}
