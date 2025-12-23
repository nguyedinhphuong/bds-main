package com.javaweb.batdongsan.service.impl;

import com.javaweb.batdongsan.converter.ProjectConverter;
import com.javaweb.batdongsan.entity.Project;
import com.javaweb.batdongsan.entity.User;
import com.javaweb.batdongsan.model.request.project.ProjectRequest;
import com.javaweb.batdongsan.model.response.project.ProjectResponse;
import com.javaweb.batdongsan.repository.ProjectRepository;
import com.javaweb.batdongsan.repository.UserRepository;
import com.javaweb.batdongsan.service.ProjectService;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.stream.Collectors;

@Service
@RequiredArgsConstructor
public class ProjectServiceImpl implements ProjectService {

    private final ProjectRepository projectRepository;
    private final UserRepository userRepository;
    private final ProjectConverter projectConverter;

    @Override
    public ProjectResponse create(ProjectRequest request) {
        User user = userRepository.findById(request.getUserId())
                .orElseThrow(() -> new RuntimeException("User not found"));


        Project project = projectConverter.toEntity(request, user);
        Project saved = projectRepository.save(project);
        return projectConverter.toResponse(saved);
    }

    @Override
    public ProjectResponse update(Long id, ProjectRequest request) {
        Project project = projectRepository.findById(id)
                .orElseThrow(() -> new RuntimeException("Project not found"));

        User user = null;
        if (request.getUserId() != null) {
            user = userRepository.findById(request.getUserId())
                    .orElseThrow(() -> new RuntimeException("User not found"));
        }

        projectConverter.updateEntity(project, request, user);
        Project updated = projectRepository.save(project);
        return projectConverter.toResponse(updated);
    }

    @Override
    public void delete(Long id) {
        projectRepository.deleteById(id);
    }

    @Override
    public ProjectResponse getById(Long id) {
        Project project = projectRepository.findById(id)
                .orElseThrow(() -> new RuntimeException("Project not found"));
        return projectConverter.toResponse(project);
    }

    @Override
    public List<ProjectResponse> getAll() {
        return projectRepository.findAll()
                .stream()
                .map(projectConverter::toResponse)
                .collect(Collectors.toList());
    }
}
