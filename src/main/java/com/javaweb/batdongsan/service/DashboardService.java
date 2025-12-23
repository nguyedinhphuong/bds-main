package com.javaweb.batdongsan.service;

import java.util.Map;

public interface DashboardService {

    /**
     * Lấy tổng quan dashboard
     */
    Map<String, Object> getDashboardOverview();

    /**
     * Thống kê theo loại bất động sản
     */
    Map<String, Long> getPropertyStatisticsByType();

    /**
     * Thống kê theo trạng thái phê duyệt
     */
    Map<String, Long> getPropertyStatisticsByApprovalStatus();

    /**
     * Thống kê theo thành phố
     */
    Map<String, Long> getPropertyStatisticsByCity();

    /**
     * Thống kê theo danh mục
     */
    Map<String, Long> getPropertyStatisticsByCategory();

    /**
     * Thống kê theo khoảng giá
     */
    Map<String, Long> getPropertyStatisticsByPriceRange();

    /**
     * Thống kê theo tháng
     */
    Map<String, Object> getMonthlyStatistics(int months);

    /**
     * Top thành phố có nhiều BĐS nhất
     */
    Map<String, Long> getTopCities(int limit);

    /**
     * Giá trung bình theo loại BĐS
     */
    Map<String, Double> getAveragePriceByType();

    /**
     * Diện tích trung bình theo loại
     */
    Map<String, Double> getAverageAreaStatistics();
}