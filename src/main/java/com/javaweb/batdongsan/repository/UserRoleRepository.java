package com.javaweb.batdongsan.repository;

import com.javaweb.batdongsan.entity.Role;
import com.javaweb.batdongsan.entity.User;
import com.javaweb.batdongsan.entity.UserRole;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface UserRoleRepository extends JpaRepository<UserRole,Long> {
    List<UserRole> findByUser_Name(String name);
    List<UserRole> findByRole_Code(String code);

    boolean existsByUserAndRole(User user, Role role);

    List<UserRole> findByUser(User user);
}
