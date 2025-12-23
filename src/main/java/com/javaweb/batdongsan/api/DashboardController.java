package com.javaweb.batdongsan.api;

import com.javaweb.batdongsan.entity.KpiDto;
import com.javaweb.batdongsan.model.response.ApiResponse;
import com.javaweb.batdongsan.service.impl.DashboardService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

import java.util.List;
import java.util.Map;

@RestController
@RequestMapping("/api/dashboard")
public class DashboardController {

    @Autowired
    private DashboardService dashboardService;

    @GetMapping("/kpis")
    public ApiResponse<List<KpiDto>> getDashboardStats() {
        return ApiResponse.<List<KpiDto>>builder()
                .code(1000)
                .message("Lấy KPI dashboard thành công")
                .result(dashboardService.getDashboardKpi())
                .build();
    }
    /**
     * Lấy tổng quan thống kê cho dashboard
     */
    @GetMapping("/overview")
    public ApiResponse<Map<String, Object>> getDashboardOverview() {
        Map<String, Object> overview = dashboardService.getDashboardOverview();
        return ApiResponse.<Map<String, Object>>builder()
                .result(overview)
                .message("Thống kê tổng quan dashboard")
                .build();
    }

    /**
     * Lấy thống kê theo loại bất động sản
     */
    @GetMapping("/statistics/by-type")
    public ApiResponse<Map<String, Long>> getStatisticsByType() {
        Map<String, Long> stats = dashboardService.getPropertyStatisticsByType();
        return ApiResponse.<Map<String, Long>>builder()
                .result(stats)
                .message("Thống kê theo loại bất động sản")
                .build();
    }

    /**
     * Lấy thống kê theo trạng thái phê duyệt
     */
    @GetMapping("/statistics/by-approval-status")
    public ApiResponse<Map<String, Long>> getStatisticsByApprovalStatus() {
        Map<String, Long> stats = dashboardService.getPropertyStatisticsByApprovalStatus();
        return ApiResponse.<Map<String, Long>>builder()
                .result(stats)
                .message("Thống kê theo trạng thái phê duyệt")
                .build();
    }

    /**
     * Lấy thống kê theo thành phố
     */
    @GetMapping("/statistics/by-city")
    public ApiResponse<Map<String, Long>> getStatisticsByCity() {
        Map<String, Long> stats = dashboardService.getPropertyStatisticsByCity();
        return ApiResponse.<Map<String, Long>>builder()
                .result(stats)
                .message("Thống kê theo thành phố")
                .build();
    }

    /**
     * Lấy thống kê theo danh mục (Cho thuê/Bán)
     */
    @GetMapping("/statistics/by-category")
    public ApiResponse<Map<String, Long>> getStatisticsByCategory() {
        Map<String, Long> stats = dashboardService.getPropertyStatisticsByCategory();
        return ApiResponse.<Map<String, Long>>builder()
                .result(stats)
                .message("Thống kê theo danh mục")
                .build();
    }

    /**
     * Lấy thống kê theo khoảng giá
     */
    @GetMapping("/statistics/by-price-range")
    public ApiResponse<Map<String, Long>> getStatisticsByPriceRange() {
        Map<String, Long> stats = dashboardService.getPropertyStatisticsByPriceRange();
        return ApiResponse.<Map<String, Long>>builder()
                .result(stats)
                .message("Thống kê theo khoảng giá")
                .build();
    }

    /**
     * Lấy thống kê theo tháng (12 tháng gần nhất)
     */
    @GetMapping("/statistics/monthly")
    public ApiResponse<Map<String, Object>> getMonthlyStatistics(
            @RequestParam(defaultValue = "12") int months) {
        Map<String, Object> stats = dashboardService.getMonthlyStatistics(months);
        return ApiResponse.<Map<String, Object>>builder()
                .result(stats)
                .message("Thống kê theo tháng")
                .build();
    }

    /**
     * Lấy thống kê top thành phố có nhiều BĐS nhất
     */
    @GetMapping("/statistics/top-cities")
    public ApiResponse<Map<String, Long>> getTopCities(
            @RequestParam(defaultValue = "10") int limit) {
        Map<String, Long> stats = dashboardService.getTopCities(limit);
        return ApiResponse.<Map<String, Long>>builder()
                .result(stats)
                .message("Top thành phố có nhiều BĐS nhất")
                .build();
    }

    /**
     * Lấy thống kê giá trung bình theo loại
     */
    @GetMapping("/statistics/average-price-by-type")
    public ApiResponse<Map<String, Double>> getAveragePriceByType() {
        Map<String, Double> stats = dashboardService.getAveragePriceByType();
        return ApiResponse.<Map<String, Double>>builder()
                .result(stats)
                .message("Giá trung bình theo loại BĐS")
                .build();
    }

    /**
     * Lấy thống kê diện tích trung bình
     */
    @GetMapping("/statistics/average-area")
    public ApiResponse<Map<String, Double>> getAverageAreaStatistics() {
        Map<String, Double> stats = dashboardService.getAverageAreaStatistics();
        return ApiResponse.<Map<String, Double>>builder()
                .result(stats)
                .message("Diện tích trung bình theo loại")
                .build();
    }
}