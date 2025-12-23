package com.javaweb.batdongsan.repository;

import com.javaweb.batdongsan.entity.User;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.time.LocalDateTime;
import java.util.List;
import java.util.Optional;

@Repository
public interface UserRepository extends JpaRepository<User, Long> {
    boolean existsByName(String name);
    boolean existsByEmail(String email);
    Optional<User> findByEmail(String email);
    Optional<User> findByName(String name);

    @Query("""
        select u from User u left join fetch  u.userRoles ur
            left join fetch ur.role
                where u.name = :name
    """)
    Optional<User> findUserWithRolesByName(@Param("name") String name);

    @Query("SELECT COUNT(u) FROM User u")
    long countAllUsers();

    @Query("select count(u) from User u join u.userRoles ur join ur.role r where r.code = 'CUSTOMER'")
    long countCustomerUses();

    @Query("select count(u) from User u join u.userRoles ur join ur.role r where r.code = 'AGENT'")
    long countAgentUsers();

    @Query("select u from User u JOIN u.userRoles ur JOIN ur.role r WHERE r.code ='ADMIN' ")
    List<User> findUserByRoleCode(String roleCode);


    @Query("SELECT COUNT(u) FROM User u WHERE u.active = true")
    long countTotalUsers();

    @Query("SELECT COUNT(u) FROM User u WHERE u.createdDate BETWEEN :startDate AND :endDate")
    long countUsersByDateRange(LocalDateTime startDate, LocalDateTime endDate);

}
