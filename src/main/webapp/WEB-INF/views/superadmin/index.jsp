<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <title>Dashboard - Quản lý Bất động sản</title>
    <%@ include file ="layout/head.jsp"%>
    <style>
        .dashboard-card {
            border-radius: 10px;
            border: none;
            box-shadow: 0 4px 6px rgba(0,0,0,0.05);
            transition: all 0.3s ease;
            height: 100%;
        }
        .dashboard-card:hover {
            box-shadow: 0 10px 20px rgba(0,0,0,0.1);
        }
        .kpi-card {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            border-radius: 10px;
            padding: 20px;
            margin-bottom: 20px;
        }
        .kpi-icon {
            font-size: 2.5rem;
            opacity: 0.9;
        }
        .kpi-value {
            font-size: 2rem;
            font-weight: bold;
            margin: 10px 0;
        }
        .kpi-label {
            font-size: 0.9rem;
            opacity: 0.9;
        }
        .growth-positive {
            color: #28a745;
            font-weight: bold;
        }
        .growth-negative {
            color: #dc3545;
            font-weight: bold;
        }
        .activity-item {
            border-left: 3px solid #dee2e6;
            padding-left: 15px;
            margin-bottom: 20px;
        }
        .activity-item:hover {
            border-left-color: #0d6efd;
        }
        .chart-container {
            background: white;
            border-radius: 10px;
            padding: 20px;
        }
        .top-property-img {
            width: 60px;
            height: 60px;
            object-fit: cover;
            border-radius: 8px;
        }
        .badge-status {
            font-size: 0.75rem;
            padding: 3px 8px;
            border-radius: 20px;
        }
        .quick-stat {
            background: #f8f9fa;
            border-radius: 8px;
            padding: 15px;
            margin-bottom: 10px;
        }
        .stat-icon {
            width: 40px;
            height: 40px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            margin-right: 10px;
        }
        .stat-icon.primary {
            background: rgba(13, 110, 253, 0.1);
            color: #0d6efd;
        }
        .stat-icon.success {
            background: rgba(25, 135, 84, 0.1);
            color: #198754;
        }
        .stat-icon.warning {
            background: rgba(255, 193, 7, 0.1);
            color: #ffc107;
        }
        .stat-icon.danger {
            background: rgba(220, 53, 69, 0.1);
            color: #dc3545;
        }
        .card-title {
            color: #495057;
            font-weight: 600;
            border-bottom: 2px solid #f8f9fa;
            padding-bottom: 10px;
            margin-bottom: 20px;
        }
        .nav-tabs .nav-link {
            border: none;
            color: #6c757d;
            font-weight: 500;
            padding: 0.75rem 1.25rem;
        }
        .nav-tabs .nav-link.active {
            color: #0d6efd;
            border-bottom: 3px solid #0d6efd;
            background: transparent;
        }
    </style>
</head>

<body>

<%@ include file="layout/header.jsp" %>

<main id="main" class="main">
    <div class="pagetitle">
        <h1>Dashboard Quản trị</h1>
        <nav>
            <ol class="breadcrumb">
                <li class="breadcrumb-item"><a href="admin/index">Trang chủ</a></li>
                <li class="breadcrumb-item active">Bảng điều khiển</li>
            </ol>
        </nav>
    </div>

    <section class="section dashboard">
        <div class="row">
            <div class="col-lg-8">
                <div class="row">
                    <!-- KPI Cards -->
                    <div class="col-12">
                        <div class="row g-3" id="kpiContainer">
                        </div>
                    </div>

                    <!-- Charts Section -->
                    <div class="col-12">
                        <div class="card dashboard-card">
                            <div class="card-body">
                                <div class="d-flex justify-content-between align-items-center mb-4">
                                    <h5 class="card-title mb-0">Thống kê bài đăng theo tháng</h5>
                                    <div class="btn-group">
                                        <button type="button" class="btn btn-outline-secondary btn-sm active" onclick="loadMonthlyChart(12)">12 tháng</button>
                                        <button type="button" class="btn btn-outline-secondary btn-sm" onclick="loadMonthlyChart(6)">6 tháng</button>
                                        <button type="button" class="btn btn-outline-secondary btn-sm" onclick="loadMonthlyChart(3)">3 tháng</button>
                                    </div>
                                </div>
                                <div id="monthlyChart" style="min-height: 300px;"></div>
                            </div>
                        </div>
                    </div>

                    <!-- Distribution Charts -->
                    <div class="col-md-6">
                        <div class="card dashboard-card">
                            <div class="card-body">
                                <h5 class="card-title">Phân bố theo loại BĐS</h5>
                                <div id="typeChart" style="min-height: 250px;"></div>
                            </div>
                        </div>
                    </div>

                    <div class="col-md-6">
                        <div class="card dashboard-card">
                            <div class="card-body">
                                <h5 class="card-title">Trạng thái phê duyệt</h5>
                                <div id="statusChart" style="min-height: 250px;"></div>
                            </div>
                        </div>
                    </div>

                    <!-- Top Properties -->
                    <div class="col-12">
                        <div class="card dashboard-card">
                            <div class="card-body">
                                <h5 class="card-title">Top bài đăng mới nhất</h5>
                                <div class="table-responsive">
                                    <table class="table table-hover align-middle">
                                        <thead class="table-light">
                                        <tr>
                                            <th width="10%">Mã</th>
                                            <th width="20%">Ảnh</th>
                                            <th width="35%">Thông tin</th>
                                            <th width="15%">Giá</th>
                                            <th width="20%">Trạng thái</th>
                                        </tr>
                                        </thead>
                                        <tbody id="topPropertiesBody">
                                        </tbody>
                                    </table>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Sidebar -->
            <div class="col-lg-4">
                <!-- Quick Stats -->
                <div class="card dashboard-card mb-4">
                    <div class="card-body">
                        <h5 class="card-title">Thống kê nhanh</h5>
                        <div id="quickStats">
                        </div>
                    </div>
                </div>

                <!-- Top Cities -->
                <div class="card dashboard-card mb-4">
                    <div class="card-body">
                        <h5 class="card-title">Top thành phố</h5>
                        <div id="topCitiesChart" style="min-height: 200px;"></div>
                    </div>
                </div>

                <!-- Recent Activities -->
                <div class="card dashboard-card">
                    <div class="card-body">
                        <div class="d-flex justify-content-between align-items-center mb-3">
                            <h5 class="card-title mb-0">Hoạt động gần đây</h5>
                            <button class="btn btn-sm btn-outline-primary" onclick="loadRecentActivities()">
                                <i class="bi bi-arrow-clockwise"></i>
                            </button>
                        </div>
                        <div class="activity" id="activityList" style="max-height: 800px; overflow-y: auto;">
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>
</main>

<!-- Footer -->
<%@ include file ="layout/footer.jsp"%>

<a href="#" class="back-to-top d-flex align-items-center justify-content-center">
    <i class="bi bi-arrow-up-short"></i>
</a>

<%@ include file ="layout/script.jsp"%>

<!-- ApexCharts -->
<script src="https://cdn.jsdelivr.net/npm/apexcharts"></script>

<script src="../../../superadmin/assets/js/index.js"></script>

<script>
    // Check authentication
    const token = localStorage.getItem("accessToken");
    if(!token){
        window.location.href = "/auth/login.jsp";
    }
</script>
</body>
</html>