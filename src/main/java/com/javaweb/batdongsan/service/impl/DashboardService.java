package com.javaweb.batdongsan.service.impl;

import com.javaweb.batdongsan.entity.KpiDto;
import com.javaweb.batdongsan.entity.Property;
import com.javaweb.batdongsan.repository.ProjectRepository;
import com.javaweb.batdongsan.repository.PropertyRepository;
import com.javaweb.batdongsan.repository.TransactionRepository;
import com.javaweb.batdongsan.repository.UserRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;

import java.math.BigDecimal;
import java.math.RoundingMode;
import java.text.DecimalFormat;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.YearMonth;
import java.time.format.DateTimeFormatter;
import java.util.*;
import java.util.stream.Collectors;

@Service
@RequiredArgsConstructor
public class DashboardService implements com.javaweb.batdongsan.service.DashboardService {

    private final UserRepository userRepository;
    private final ProjectRepository projectRepository;
    private final TransactionRepository transactionRepository;
    private final PropertyRepository propertyRepository;

    public List<KpiDto> getDashboardKpi() {
        List<KpiDto> kpis = new ArrayList<>();

        // Xác định khung thời gian tháng này và tháng trước
        LocalDateTime startThisMonth = LocalDate.now().withDayOfMonth(1).atStartOfDay();
        LocalDateTime endThisMonth = LocalDateTime.now();

        LocalDateTime startLastMonth = startThisMonth.minusMonths(1);
        LocalDateTime endLastMonth = endThisMonth.minusMonths(1);

        // người dùng
        long totalUser = userRepository.countTotalUsers();
        long userThisMonth = userRepository.countUsersByDateRange(startThisMonth, endThisMonth);
        long userLastMonth = userRepository.countUsersByDateRange(endLastMonth, startLastMonth);
        kpis.add(createKpi("Người dùng ", totalUser, userThisMonth, userLastMonth, "user-icon"));

        long totalProps = propertyRepository.countTotalProperties();
        long propsThisMonth = propertyRepository.countPropertiesByDateRange(startThisMonth, endThisMonth);
        long propsLastMonth = propertyRepository.countPropertiesByDateRange(startLastMonth, endLastMonth);
        kpis.add(createKpi("Bất động sản", totalProps, propsThisMonth, propsLastMonth, "home-icon"));

        long totalTrans = transactionRepository.countTotalTransactions();
        long transThisMonth = transactionRepository.countTransactionsByDateRange(startThisMonth, endThisMonth);
        long transLastMonth = transactionRepository.countTransactionsByDateRange(startLastMonth, endLastMonth);
        kpis.add(createKpi("Giao dịch", totalTrans, transThisMonth, transLastMonth, "bill-icon"));

        long totalProj = projectRepository.countTotalProjects();
        long projThisMonth = projectRepository.countProjectsByDateRange(startThisMonth, endThisMonth);
        long projLastMonth = projectRepository.countProjectsByDateRange(startLastMonth, endLastMonth);
        kpis.add(createKpi("Dự án", totalProj, projThisMonth, projLastMonth, "building-icon"));

        BigDecimal totalRev = transactionRepository.sumTotalRevenue();
        BigDecimal revThisMonth = transactionRepository.sumRevenueByDateRange(startThisMonth, endThisMonth);
        BigDecimal revLastMonth = transactionRepository.sumRevenueByDateRange(startLastMonth, endLastMonth);

        kpis.add(createRevenueKpi(totalRev, revThisMonth, revLastMonth));


        return kpis;
    }
    // Tính tón dang sl
    private KpiDto createKpi(String label, long total, long current, long previous, String icon){
            double percent = 0.0;
            if(previous > 0){
                percent = ((double) (current - previous)/previous) + 100;
            }else{
                percent = 100.0;
            }
            return new KpiDto(
                    label,
                    String.valueOf(total),
                    round(percent),
                    percent >=0 ? "UP" : "DOWN",
                    icon
            );
    }
    // Tính toán dạng doanh thu
    private KpiDto createRevenueKpi(BigDecimal total, BigDecimal current, BigDecimal previous){
        double percent = 0.0;
        if(previous.compareTo(BigDecimal.ZERO) > 0){
            BigDecimal diff = current.subtract(previous);
            percent = diff.divide(previous,4, RoundingMode.HALF_UP).multiply(new BigDecimal(100)).doubleValue();
        }else if(current.compareTo(BigDecimal.ZERO) > 0){
            percent = 100.0;
        }
        DecimalFormat df = new DecimalFormat("#.###");
        return new KpiDto(
                "Doanh thu",
                df.format(total),
                round(percent),
                percent >= 0 ? "UP" : "DOWN",
                "dollar-icon"
        );
    }
    private double round(double value){
        return (double) Math.round(value *10)/10;
    }

    @Override
    public Map<String, Object> getDashboardOverview() {
        Map<String, Object> overview = new HashMap<>();

        // tong bds
        Long totalProperties = propertyRepository.countTotalProperties();
        overview.put("totalProperties", totalProperties);

        // bds tháng này
        Long thisMonthProperties = propertyRepository.countPropertiesThisMonth();
        overview.put("thisMonthProperties", thisMonthProperties);

        // bds tháng trước
        Long lastMonthProperties = propertyRepository.countPropertiesLastMonth();
        overview.put("lastMonthProperties", lastMonthProperties);

        // Tính tỷ lệ tăng trưởng
        double growthRate = 0.0;
        if (lastMonthProperties != null && lastMonthProperties > 0) {
            growthRate = ((thisMonthProperties - lastMonthProperties) / (double) lastMonthProperties) * 100;
        } else if (thisMonthProperties > 0) {
            growthRate = 100.0;
        }
        overview.put("growthRate", Math.round(growthRate * 100.0) / 100.0);

        // Tổng số users
        long totalUsers = userRepository.countTotalUsers();
        overview.put("totalUsers", totalUsers);

        // bds đang active
        Long activeProperties = propertyRepository.countActiveProperties();
        overview.put("activeProperties", activeProperties);

        // bds cho thuê
        Long rentalProperties = propertyRepository.countForRentOrSaleProperties();
        overview.put("rentalProperties", rentalProperties);

        // bds bị xóa
        Long deletedProperties = propertyRepository.countDeletedProperties();
        overview.put("deletedProperties", deletedProperties);



        return overview;
    }

    @Override
    public Map<String, Long> getPropertyStatisticsByType() {
        List<Property> properties = propertyRepository.findAll();

        return properties.stream()
                .filter(p -> p.getType() != null)
                .collect(Collectors.groupingBy(
                        p -> p.getType().getName(),
                        Collectors.counting()
                ));
    }

    @Override
    public Map<String, Long> getPropertyStatisticsByApprovalStatus() {
        List<Property> properties = propertyRepository.findAll();

        return properties.stream()
                .filter(p -> p.getApprovalStatus() != null)
                .collect(Collectors.groupingBy(
                        p -> p.getApprovalStatus().getName(),
                        Collectors.counting()
                ));
    }

    @Override
    public Map<String, Long> getPropertyStatisticsByCity() {
        List<Property> properties = propertyRepository.findAll();

        return properties.stream()
                .filter(p -> p.getCity() != null && !p.getCity().trim().isEmpty())
                .collect(Collectors.groupingBy(
                        Property::getCity,
                        Collectors.counting()
                ));
    }

    @Override
    public Map<String, Long> getPropertyStatisticsByCategory() {
        List<Property> properties = propertyRepository.findAll();

        return properties.stream()
                .filter(p -> p.getCategory() != null)
                .collect(Collectors.groupingBy(
                        p -> p.getCategory().getName(),
                        Collectors.counting()
                ));
    }

    @Override
    public Map<String, Long> getPropertyStatisticsByPriceRange() {
        List<Property> properties = propertyRepository.findAll();

        Map<String, Long> priceRanges = new LinkedHashMap<>();
        priceRanges.put("Dưới 1 tỷ", 0L);
        priceRanges.put("1-3 tỷ", 0L);
        priceRanges.put("3-5 tỷ", 0L);
        priceRanges.put("5-10 tỷ", 0L);
        priceRanges.put("10-20 tỷ", 0L);
        priceRanges.put("Trên 20 tỷ", 0L);
        priceRanges.put("Chưa xác định", 0L);

        for (Property property : properties) {
            if (property.getPrice() == null) {
                priceRanges.put("Chưa xác định",
                        priceRanges.get("Chưa xác định") + 1);
                continue;
            }

            double price = property.getPrice().doubleValue();

            if (price < 1_000_000_000) {
                priceRanges.put("Dưới 1 tỷ", priceRanges.get("Dưới 1 tỷ") + 1);
            } else if (price < 3_000_000_000L) {
                priceRanges.put("1-3 tỷ", priceRanges.get("1-3 tỷ") + 1);
            } else if (price < 5_000_000_000L) {
                priceRanges.put("3-5 tỷ", priceRanges.get("3-5 tỷ") + 1);
            } else if (price < 10_000_000_000L) {
                priceRanges.put("5-10 tỷ", priceRanges.get("5-10 tỷ") + 1);
            } else if (price < 20_000_000_000L) {
                priceRanges.put("10-20 tỷ", priceRanges.get("10-20 tỷ") + 1);
            } else {
                priceRanges.put("Trên 20 tỷ", priceRanges.get("Trên 20 tỷ") + 1);
            }
        }

        return priceRanges;
    }

    @Override
    public Map<String, Object> getMonthlyStatistics(int months) {
        LocalDateTime now = LocalDateTime.now();
        LocalDateTime startDate = now.minusMonths(months - 1).withDayOfMonth(1).withHour(0).withMinute(0).withSecond(0);

        Map<String, Object> result = new HashMap<>();
        List<String> labels = new ArrayList<>();
        List<Long> data = new ArrayList<>();

        // Tạo ds thang
        for (int i = months - 1; i >= 0; i--) {
            YearMonth yearMonth = YearMonth.now().minusMonths(i);
            String monthLabel = yearMonth.format(DateTimeFormatter.ofPattern("MM/yyyy"));
            labels.add(monthLabel);
        }

        // Đếm số properties theo từng tháng
        for (int i = months - 1; i >= 0; i--) {
            LocalDateTime monthStart = now.minusMonths(i).withDayOfMonth(1).withHour(0).withMinute(0).withSecond(0);
            LocalDateTime monthEnd = monthStart.plusMonths(1).minusSeconds(1);

            long count = propertyRepository.countPropertiesByDateRange(monthStart, monthEnd);
            data.add(count);
        }

        result.put("labels", labels);
        result.put("data", data);
        result.put("totalMonths", months);

        // Tính tổng và trung bình
        long total = data.stream().mapToLong(Long::longValue).sum();
        double average = data.isEmpty() ? 0 : (double) total / data.size();

        result.put("total", total);
        result.put("average", Math.round(average * 100.0) / 100.0);

        return result;
    }

    @Override
    public Map<String, Long> getTopCities(int limit) {
        Map<String, Long> cityStats = getPropertyStatisticsByCity();

        return cityStats.entrySet().stream()
                .sorted(Map.Entry.<String, Long>comparingByValue().reversed())
                .limit(limit)
                .collect(Collectors.toMap(
                        Map.Entry::getKey,
                        Map.Entry::getValue,
                        (e1, e2) -> e1,
                        LinkedHashMap::new
                ));
    }

    @Override
    public Map<String, Double> getAveragePriceByType() {
        List<Property> properties = propertyRepository.findAll();

        return properties.stream()
                .filter(p -> p.getType() != null && p.getPrice() != null)
                .collect(Collectors.groupingBy(
                        p -> p.getType().getName(),
                        Collectors.collectingAndThen(
                                Collectors.averagingDouble(p -> p.getPrice().doubleValue()),
                                avg -> BigDecimal.valueOf(avg)
                                        .setScale(0, RoundingMode.HALF_UP)
                                        .doubleValue()
                        )
                ));
    }

    @Override
    public Map<String, Double> getAverageAreaStatistics() {
        List<Property> properties = propertyRepository.findAll();

        Map<String, Double> result = new HashMap<>();

        // Diện tích trung bình tổng
        OptionalDouble totalAvg = properties.stream()
                .filter(p -> p.getArea() != null)
                .mapToDouble(p -> p.getArea().doubleValue())
                .average();

        result.put("total", totalAvg.isPresent() ?
                Math.round(totalAvg.getAsDouble() * 100.0) / 100.0 : 0);

        // Diện tích trung bình theo loại
        Map<String, Double> byType = properties.stream()
                .filter(p -> p.getType() != null && p.getArea() != null)
                .collect(Collectors.groupingBy(
                        p -> p.getType().getName(),
                        Collectors.averagingDouble(p -> p.getArea().doubleValue())
                ));

        byType.forEach((type, avg) ->
                result.put(type, Math.round(avg * 100.0) / 100.0));

        return result;
    }


}
