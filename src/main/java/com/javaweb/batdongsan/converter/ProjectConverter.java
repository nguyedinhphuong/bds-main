package com.javaweb.batdongsan.converter;

import com.javaweb.batdongsan.entity.Project;
import com.javaweb.batdongsan.entity.User;
import com.javaweb.batdongsan.model.request.project.ProjectRequest;
import com.javaweb.batdongsan.model.response.project.ProjectResponse;
import org.springframework.security.core.parameters.P;
import org.springframework.stereotype.Component;

@Component
public class ProjectConverter {

    public Project toEntity(ProjectRequest request, User user){
        Project project = new Project();

        project.setName(request.getName());
        project.setDescription(request.getDescription());
        project.setLocation(request.getLocation());
        project.setInvestor(request.getInvestor());
        project.setStartDate(request.getStartDate());
        project.setEndDate(request.getEndDate());
        project.setUser(user);

        return project;
    }

    public void updateEntity(Project project, ProjectRequest request, User user) {
        project.setName(request.getName());
        project.setDescription(request.getDescription());
        project.setLocation(request.getLocation());
        project.setInvestor(request.getInvestor());
        project.setStartDate(request.getStartDate());
        project.setEndDate(request.getEndDate());
        if (user != null) {
            project.setUser(user);
        }
    }

    public ProjectResponse toResponse(Project project) {
        return new ProjectResponse(
                project.getId(),
                project.getName(),
                project.getDescription(),
                project.getLocation(),
                project.getInvestor(),
                project.getStartDate(),
                project.getEndDate(),
                project.getCreatedBy(),
                project.getUser() != null ? project.getUser().getName() : null
        );
    }
}
