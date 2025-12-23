package com.javaweb.batdongsan.repository;

import com.javaweb.batdongsan.entity.Property;
import com.javaweb.batdongsan.entity.PropertyStatus;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.JpaSpecificationExecutor;
import org.springframework.data.jpa.repository.Modifying;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.time.LocalDateTime;
import java.util.List;
import java.util.Optional;

@Repository
public interface PropertyRepository extends JpaRepository<Property,Long>, JpaSpecificationExecutor<Property> {
    boolean existsByAddress(String address);

    // Bất động sản hiện tại
    @Query("""
        SELECT COUNT(p) FROM Property p
        WHERE MONTH(p.createdDate) = MONTH(CURRENT_DATE)
          AND YEAR(p.createdDate) = YEAR(CURRENT_DATE)
    """)
    Long countPropertiesThisMonth();


    // Bất động sản tháng trước
    @Query(

            value = "select count(*) from property p "+
                    " where MONTH(p.createddate) = MONTH(DATE_SUB(CURRENT_DATE, INTERVAL 1 MONTH)) "+
                    "and YEAR(p.createddate) = YEAR(DATE_SUB(CURRENT_DATE, INTERVAL 1 MONTH))"
            ,

            nativeQuery = true
    )
    Long countPropertiesLastMonth();

    // Tổng bất động sản có trạng thái (active)
    @Query("select count(p) from Property p where p.status.name ='active'")
    Long countActiveProperties();

    // Tổng bất động sản có danh mụcCho thuê/bán
    @Query("SELECT COUNT(p) FROM Property p WHERE p.category.name = 'Cho thuê'")
    Long countForRentOrSaleProperties();

    @Query("SELECT p FROM Property p left join fetch p.images where p.id = :id")
    Optional<Property> findByIdWithImages(@Param("id") Long id);


// ====== Soft Delete Queries (Bypass @Where filter) ======

    /**
     * Lấy tất cả properties đã bị xóa mềm
     * Native query để bypass @Where(clause = "deleted = false")
     */
    @Query(value = "SELECT * FROM property WHERE deleted = true ORDER BY deleted_date DESC",
            nativeQuery = true)
    List<Property> findAllDeleted();

    /**
     * Tìm property bao gồm cả đã xóa
     * QUAN TRỌNG: Phải dùng native query để bypass @Where filter
     */
    @Query(value = "SELECT * FROM property WHERE id = :id",
            nativeQuery = true)
    Property findIncludingDeleted(@Param("id") Long id);

    /**
     * Hard delete - xóa vĩnh viễn khỏi database
     * Chỉ SUPERADMIN mới được dùng
     */
    @Modifying
    @Query(value = "DELETE FROM property WHERE id = :id",
            nativeQuery = true)
    void hardDelete(@Param("id") Long id);

    /**
     * Tự động xóa vĩnh viễn các properties đã ở thùng rác quá 30 ngày
     * Có thể schedule chạy định kỳ
     */
    @Modifying
    @Query(value = """
        DELETE FROM property 
        WHERE deleted = true 
          AND deleted_date < DATE_SUB(NOW(), INTERVAL 30 DAY)
        """, nativeQuery = true)
    int deleteExpiredProperties();

    /**
     * Đếm số properties trong thùng rác
     */
    @Query(value = "SELECT COUNT(*) FROM property WHERE deleted = true",
            nativeQuery = true)
    Long countDeletedProperties();


    @Query("SELECT COUNT(p) FROM Property p WHERE p.deleted = false")
    long countTotalProperties();

    @Query("SELECT COUNT(p) FROM Property p WHERE p.deleted = false AND p.createdDate BETWEEN :startDate AND :endDate")
    long countPropertiesByDateRange(LocalDateTime startDate, LocalDateTime endDate);

    // Duyệt
    /**
     * Tìm theo PropertyStatus (entity)
     */
    @Query("SELECT p FROM Property p WHERE p.approvalStatus = :status AND p.deleted = false")
    List<Property> findByApprovalStatus(@Param("status") PropertyStatus status);

    /**
     * Tìm theo tên status (string)
     */
    @Query("SELECT p FROM Property p WHERE p.approvalStatus.name = :statusName AND p.deleted = false")
    List<Property> findByApprovalStatusName(@Param("statusName") String statusName);

    /**
     * Đếm theo PropertyStatus
     */
    Long countByApprovalStatus(PropertyStatus status);

    /**
     * Đếm theo tên status
     */
    @Query("SELECT COUNT(p) FROM Property p WHERE p.approvalStatus.name = :statusName AND p.deleted = false")
    Long countByApprovalStatusName(@Param("statusName") String statusName);

    /**
     * Tìm bài đăng chờ duyệt, sắp xếp theo ngày đăng
     */
    @Query("SELECT p FROM Property p WHERE p.approvalStatus.name = 'pending' AND p.deleted = false ORDER BY p.submittedDate ASC")
    List<Property> findPendingProperties();


    /**
     * Tìm bài đăng đã duyệt và đang hiển thị (cho user xem)
     */
    @Query("SELECT p FROM Property p WHERE p.approvalStatus.name = 'active' AND p.deleted = false")
    List<Property> findActiveProperties();

    /**
     * Lấy tất cả bài đăng với status eager loading (tránh N+1)
     */
    @Query("SELECT DISTINCT p FROM Property p " +
            "LEFT JOIN FETCH p.approvalStatus " +
            "LEFT JOIN FETCH p.images " +
            "WHERE p.deleted = false")
    List<Property> findAllWithStatusAndImages();


    /**
     * User
     */

    /**
     * Lấy tất cả bài đăng của user (bao gồm cả đã xóa mềm)
     */
    @Query("SELECT p FROM Property p " +
            "LEFT JOIN FETCH p.approvalStatus " +
            "LEFT JOIN FETCH p.images " +
            "WHERE p.user.id = :userId " +
            "ORDER BY p.submittedDate DESC")
    List<Property> findAllByUserId(@Param("userId") Long userId);

    /**
     * Lấy bài đăng của user theo trạng thái (không bao gồm đã xóa)
     */
    @Query("SELECT p FROM Property p " +
            "LEFT JOIN FETCH p.approvalStatus " +
            "LEFT JOIN FETCH p.images " +
            "WHERE p.user.id = :userId " +
            "AND p.approvalStatus.name = :statusName " +
            "AND p.deleted = false " +
            "ORDER BY p.submittedDate DESC")
    List<Property> findByUserIdAndStatusName(@Param("userId") Long userId,
                                             @Param("statusName") String statusName);

    /**
     * Lấy TẤT CẢ bài đăng của user theo trạng thái (nếu statusName = null thì lấy tất cả)
     */
    @Query("SELECT p FROM Property p " +
            "LEFT JOIN FETCH p.approvalStatus " +
            "LEFT JOIN FETCH p.images " +
            "WHERE p.user.id = :userId " +
            "AND (:statusName IS NULL OR p.approvalStatus.name = :statusName) " +
            "AND p.deleted = false " +
            "ORDER BY p.submittedDate DESC")
    List<Property> findByUserIdAndOptionalStatus(@Param("userId") Long userId,
                                                 @Param("statusName") String statusName);

    /**
     * Đếm số bài đăng của user theo trạng thái
     */
    @Query("SELECT COUNT(p) FROM Property p " +
            "WHERE p.user.id = :userId " +
            "AND p.approvalStatus.name = :statusName " +
            "AND p.deleted = false")
    Long countByUserIdAndStatusName(@Param("userId") Long userId,
                                    @Param("statusName") String statusName);

    /**
     * Lấy thống kê tổng hợp của user
     */
    @Query("SELECT " +
            "COUNT(p) as total, " +
            "SUM(CASE WHEN p.approvalStatus.name = 'pending' THEN 1 ELSE 0 END) as pending, " +
            "SUM(CASE WHEN p.approvalStatus.name = 'active' THEN 1 ELSE 0 END) as active, " +
            "SUM(CASE WHEN p.approvalStatus.name = 'rejected' THEN 1 ELSE 0 END) as rejected " +
            "FROM Property p " +
            "WHERE p.user.id = :userId AND p.deleted = false")
    Object[] getUserPropertyStats(@Param("userId") Long userId);

    /**
     * Đếm tất cả bài đăng của user (nếu statusName = null)
     */
    @Query("SELECT COUNT(p) FROM Property p " +
            "WHERE p.user.id = :userId " +
            "AND (:statusName IS NULL OR p.approvalStatus.name = :statusName) " +
            "AND p.deleted = false")
    Long countByUserIdAndOptionalStatus(@Param("userId") Long userId,
                                        @Param("statusName") String statusName);





}
