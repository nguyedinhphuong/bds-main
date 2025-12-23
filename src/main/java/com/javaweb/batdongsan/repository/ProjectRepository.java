package com.javaweb.batdongsan.repository;


import com.javaweb.batdongsan.entity.Project;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.stereotype.Repository;

import java.time.LocalDateTime;

@Repository
public interface ProjectRepository  extends JpaRepository<Project, Long> {

    @Query("SELECT COUNT(p) FROM Project p")
    long countTotalProjects();

    @Query("SELECT COUNT(p) FROM Project p WHERE p.createdDate BETWEEN :startDate AND :endDate")
    long countProjectsByDateRange(LocalDateTime startDate, LocalDateTime endDate);
}

