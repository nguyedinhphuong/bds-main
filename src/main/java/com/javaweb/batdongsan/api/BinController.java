package com.javaweb.batdongsan.api;

import com.cloudinary.Api;
import com.javaweb.batdongsan.model.request.BinFilterRequest;
import com.javaweb.batdongsan.model.response.ApiResponse;
import com.javaweb.batdongsan.model.response.BinResponse;
import com.javaweb.batdongsan.service.BinService;
import lombok.RequiredArgsConstructor;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.*;

import java.util.List;


@RestController
@RequestMapping("/api/bin")
@RequiredArgsConstructor
public class BinController {

    private final BinService binService;

    @GetMapping("/lists")
    @PreAuthorize("hasRole('SUPERADMIN')")
    public ApiResponse<List<BinResponse>> getDeletedProperties() {
        ApiResponse<List<BinResponse>> response = new ApiResponse<>();
        response.setResult(binService.getDeletedProperties());
        return response;
    }

    @PostMapping("/restore/{id}")
    @PreAuthorize("hasRole('SUPERADMIN')")
    public ApiResponse<Void> restore(@PathVariable Long id){
        binService.restore(id);
        ApiResponse<Void> response = new ApiResponse<>();
        response.setMessage("Khôi phục thành công " + id);
        return response;
    }

    @PostMapping("/restore-multiple")
    @PreAuthorize("hasRole('SUPERADMIN')")
    public ApiResponse<Void> restoreMultiple(@RequestBody List<Long> ids) {
        binService.restoreMultiple(ids);
        ApiResponse<Void> response = new ApiResponse<>();
        response.setMessage("Khôi phục thành công " + ids.size() + " mục");
        return response;
    }

    @PostMapping("/permanent-delete/{id}")
    @PreAuthorize("hasRole('SUPERADMIN')")
    public ApiResponse<Void> permanentDelete(@PathVariable Long id) {
        binService.permanentDelete(id);
        ApiResponse<Void> response = new ApiResponse<>();
        response.setMessage("Xóa vĩnh viễn thành công ID: " + id);
        return response;
    }

    @PostMapping("/permanent-delete-multiple")
    @PreAuthorize("hasRole('SUPERADMIN')")
    public ApiResponse<Void> permanentDeleteMultiple(@RequestBody List<Long> ids) {
        binService.permanentDeleteMultiple(ids);
        ApiResponse<Void> response = new ApiResponse<>();
        response.setMessage("Xóa vĩnh viễn thành công " + ids.size() + " mục");
        return response;
    }
}
