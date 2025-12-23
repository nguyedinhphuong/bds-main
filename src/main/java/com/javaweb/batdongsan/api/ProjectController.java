package com.javaweb.batdongsan.api;

import com.javaweb.batdongsan.model.request.project.ProjectRequest;
import com.javaweb.batdongsan.model.response.ApiResponse;
import com.javaweb.batdongsan.model.response.project.ProjectResponse;
import com.javaweb.batdongsan.service.ProjectService;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;
import org.springframework.security.access.prepost.PreAuthorize;
import java.util.List;

@RestController
@RequestMapping("/api/projects")
@RequiredArgsConstructor
public class ProjectController {

    private final ProjectService projectService;

    @PostMapping("/create")
    public ApiResponse<ProjectResponse> create(@RequestBody ProjectRequest request) {
        ApiResponse<ProjectResponse> response = new ApiResponse<>();
        response.setResult(projectService.create(request));
        return response;
    }

    @PutMapping("/{id}")
    public ApiResponse<ProjectResponse> update(
            @PathVariable Long id,
            @RequestBody ProjectRequest request
    ) {
        ApiResponse<ProjectResponse> response = new ApiResponse<>();
        response.setResult(projectService.update(id, request));
        return response;
    }

    @DeleteMapping("/{id}")
    public ResponseEntity<Void> delete(@PathVariable Long id) {
        projectService.delete(id);
        return ResponseEntity.noContent().build();
    }

    @GetMapping("/{id}")
    public ApiResponse<ProjectResponse> getById(@PathVariable Long id) {
        ApiResponse<ProjectResponse> response = new ApiResponse<>();
        response.setResult(projectService.getById(id));
        return response;
    }

    @GetMapping("/getAll")
    public ApiResponse<List<ProjectResponse>> getAll() {
        ApiResponse<List<ProjectResponse>> response = new ApiResponse<>();
        response.setResult(projectService.getAll());
        return response;
    }


}