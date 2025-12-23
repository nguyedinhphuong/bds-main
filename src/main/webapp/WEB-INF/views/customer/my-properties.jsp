<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Tin của tôi - Quản lý bài đăng</title>

    <!-- Bootstrap 5 CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Bootstrap Icons -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.0/font/bootstrap-icons.css">
    <!-- Font Awesome -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <!-- SweetAlert2 -->
    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>

    <style>
        :root {
            --primary-color: #3498db;
            --primary-light: #5dade2;
            --primary-dark: #2980b9;
            --secondary-color: #2c3e50;
            --success-color: #27ae60;
            --warning-color: #f39c12;
            --danger-color: #e74c3c;
            --light-color: #f8f9fa;
            --dark-color: #343a40;
            --gray-color: #6c757d;
            --gray-light: #e9ecef;
            --border-radius: 8px;
            --box-shadow: 0 2px 12px rgba(0, 0, 0, 0.08);
            --box-shadow-hover: 0 4px 20px rgba(0, 0, 0, 0.12);
            --transition: all 0.3s ease;
        }

        body {
            background-color: #f8fafc;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }

        /* ===== NAVIGATION ===== */
        .navbar-custom {
            background: linear-gradient(135deg, var(--primary-dark) 0%, var(--primary-color) 100%);
            padding: 1rem 0;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
        }

        .navbar-brand {
            font-size: 1.5rem;
            letter-spacing: -0.5px;
        }

        .navbar-nav .nav-link {
            font-weight: 500;
            padding: 0.5rem 1rem;
            border-radius: var(--border-radius);
            transition: var(--transition);
            margin: 0 0.2rem;
        }

        .navbar-nav .nav-link:hover {
            background-color: rgba(255, 255, 255, 0.1);
        }

        .navbar-nav .nav-link.active {
            background-color: rgba(255, 255, 255, 0.2);
            font-weight: 600;
        }

        #btn-logout {
            border-width: 2px;
            font-weight: 500;
            transition: var(--transition);
        }

        #btn-logout:hover {
            background-color: white;
            color: var(--primary-color);
        }

        .main-container {
            max-width: 1400px;
            margin: 2rem auto;
            padding: 0 1rem;
        }

        .page-header {
            background: white;
            padding: 2rem;
            border-radius: 12px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.05);
            margin-bottom: 2rem;
        }

        .page-header h1 {
            font-size: 1.875rem;
            font-weight: 700;
            color: #1e293b;
            margin-bottom: 0.5rem;
        }

        .page-header p {
            color: var(--secondary-color);
            margin-bottom: 0;
        }

        .stats-card {
            background: white;
            border-radius: 12px;
            padding: 1.5rem;
            box-shadow: 0 2px 8px rgba(0,0,0,0.05);
            transition: transform 0.2s;
        }

        .stats-card:hover {
            transform: translateY(-2px);
            box-shadow: 0 4px 12px rgba(0,0,0,0.1);
        }

        .stats-card .icon {
            width: 50px;
            height: 50px;
            border-radius: 10px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 1.5rem;
        }

        .stats-card.total .icon {
            background: #dbeafe;
            color: var(--primary-color);
        }

        .stats-card.pending .icon {
            background: #fef3c7;
            color: var(--warning-color);
        }

        .stats-card.approved .icon {
            background: #d1fae5;
            color: var(--success-color);
        }

        .stats-card.rejected .icon {
            background: #fee2e2;
            color: var(--danger-color);
        }

        .properties-table-card {
            background: white;
            border-radius: 12px;
            padding: 1.5rem;
            box-shadow: 0 2px 8px rgba(0,0,0,0.05);
        }

        .table-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 1.5rem;
        }

        .table-header h5 {
            font-weight: 600;
            color: #1e293b;
            margin: 0;
        }

        .filter-section {
            display: flex;
            gap: 0.5rem;
        }

        .property-image {
            width: 80px;
            height: 60px;
            object-fit: cover;
            border-radius: 8px;
            border: 2px solid #e2e8f0;
        }

        .property-title {
            font-weight: 600;
            color: #1e293b;
            margin-bottom: 0.25rem;
        }

        .property-details {
            font-size: 0.875rem;
            color: var(--secondary-color);
        }

        .badge {
            padding: 0.375rem 0.75rem;
            font-weight: 500;
            font-size: 0.75rem;
        }

        .action-buttons {
            display: flex;
            gap: 0.5rem;
        }

        .btn-icon {
            width: 32px;
            height: 32px;
            padding: 0;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            border-radius: 6px;
        }

        .table > :not(caption) > * > * {
            padding: 1rem 0.75rem;
            vertical-align: middle;
        }

        #empty-state {
            display: none;
            text-align: center;
            padding: 3rem;
        }

        #empty-state i {
            font-size: 4rem;
            color: #cbd5e1;
            margin-bottom: 1rem;
        }

        #empty-state h5 {
            color: #64748b;
            margin-bottom: 0.5rem;
        }

        #empty-state p {
            color: #94a3b8;
        }
    </style>
</head>
<body>
<!-- Navigation -->
<nav class="navbar navbar-expand-lg navbar-dark navbar-custom">
    <div class="container">
        <a class="navbar-brand fw-bold" href="/customer/index">
            <i class="fas fa-home me-2"></i>
        </a>
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
            <span class="navbar-toggler-icon"></span>
        </button>
        <div class="collapse navbar-collapse" id="navbarNav">
            <ul class="navbar-nav ms-auto">
                <li class="nav-item">
                    <a class="nav-link" href="/customer/index">
                        <i class="fas fa-home me-1"></i> Trang chủ
                    </a>
                </li>
                <li class="nav-item">
                    <a class="nav-link " href="/customer/post-property">
                        <i class="fas fa-plus-circle me-1"></i> Đăng tin
                    </a>
                </li>
                <li class="nav-item">
                    <a class="nav-link active" href="/customer/my-properties">
                        <i class="fas fa-list-ul me-1"></i> Tin của tôi
                    </a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="/customer/profile">
                        <i class="fas fa-user-circle me-1"></i> Tài khoản
                    </a>
                </li>
            </ul>
            <div class="d-flex align-items-center ms-3">
                <div class="text-white me-3">
                    Xin chào, <span id="user-name" class="fw-bold"></span>
                </div>
                <button id="btn-logout" class="btn btn-outline-light btn-sm">
                    <i class="fas fa-sign-out-alt me-1"></i> Đăng xuất
                </button>
            </div>
        </div>
    </div>
</nav>


<!-- Main Content -->
<div class="main-container">
    <!-- Page Header -->
    <div class="page-header">
        <div class="d-flex justify-content-between align-items-center">
            <div>
                <h1><i class="bi bi-list-check me-2"></i>Tin của tôi</h1>
                <p>Quản lý và theo dõi các bài đăng bất động sản của bạn</p>
            </div>
            <a href="/customer/post-property" class="btn btn-primary">
                <i class="bi bi-plus-circle me-2"></i>Đăng tin mới
            </a>
        </div>
    </div>

    <!-- Statistics Cards -->
    <div class="row mb-4">
        <div class="col-md-3 col-sm-6 mb-3">
            <div class="stats-card total">
                <div class="d-flex justify-content-between align-items-center">
                    <div>
                        <p class="text-muted mb-1 small">Tổng số tin</p>
                        <h3 id="stat-total" class="mb-0 fw-bold">0</h3>
                    </div>
                    <div class="icon">
                        <i class="bi bi-file-earmark-text"></i>
                    </div>
                </div>
            </div>
        </div>
        <div class="col-md-3 col-sm-6 mb-3">
            <div class="stats-card pending">
                <div class="d-flex justify-content-between align-items-center">
                    <div>
                        <p class="text-muted mb-1 small">Chờ duyệt</p>
                        <h3 id="stat-pending" class="mb-0 fw-bold">0</h3>
                    </div>
                    <div class="icon">
                        <i class="bi bi-clock-history"></i>
                    </div>
                </div>
            </div>
        </div>
        <div class="col-md-3 col-sm-6 mb-3">
            <div class="stats-card approved">
                <div class="d-flex justify-content-between align-items-center">
                    <div>
                        <p class="text-muted mb-1 small">Đã duyệt</p>
                        <h3 id="stat-approved" class="mb-0 fw-bold">0</h3>
                    </div>
                    <div class="icon">
                        <i class="bi bi-check-circle"></i>
                    </div>
                </div>
            </div>
        </div>
        <div class="col-md-3 col-sm-6 mb-3">
            <div class="stats-card rejected">
                <div class="d-flex justify-content-between align-items-center">
                    <div>
                        <p class="text-muted mb-1 small">Bị từ chối</p>
                        <h3 id="stat-rejected" class="mb-0 fw-bold">0</h3>
                    </div>
                    <div class="icon">
                        <i class="bi bi-x-circle"></i>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- Properties Table -->
    <div class="properties-table-card">
        <div class="table-header">
            <h5><i class="bi bi-table me-2"></i>Danh sách tin đăng</h5>
            <div class="filter-section">
                <select id="status-filter" class="form-select form-select-sm" style="width: 150px;">
                    <option value="all">Tất cả trạng thái</option>
                    <option value="pending">Chờ duyệt</option>
                    <option value="approved">Đã duyệt</option>
                    <option value="active">Đang hiển thị</option>
                    <option value="rejected">Bị từ chối</option>
                    <option value="paused">Tạm dừng</option>
                </select>
                <button id="btn-refresh" class="btn btn-sm btn-outline-secondary">
                    <i class="bi bi-arrow-clockwise me-1"></i>Làm mới
                </button>
            </div>
        </div>

        <!-- Table -->
        <div class="table-responsive" id="properties-table">
            <table class="table table-hover">
                <thead>
                <tr>
                    <th>Tin đăng</th>
                    <th>Giá</th>
                    <th>Diện tích</th>
                    <th>Địa điểm</th>
                    <th>Trạng thái</th>
                    <th>Ngày đăng</th>
                    <th>Thao tác</th>
                </tr>
                </thead>
                <tbody id="properties-tbody">
                <!-- Dynamic content will be loaded here -->
                </tbody>
            </table>
        </div>

        <!-- Empty State -->
        <div id="empty-state">
            <i class="bi bi-inbox"></i>
            <h5>Chưa có tin đăng nào</h5>
            <p class="mb-3">Bạn chưa đăng bất kỳ tin nào. Hãy bắt đầu đăng tin đầu tiên của bạn!</p>
            <a href="/customer/post-property" class="btn btn-primary">
                <i class="bi bi-plus-circle me-2"></i>Đăng tin ngay
            </a>
        </div>
    </div>
</div>

<script src="https://cdnjs.cloudflare.com/ajax/libs/jquery/3.7.0/jquery.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
<script src="../../../user/assets/js/my-properties.js"></script>
</body>
</html>