<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Tài khoản của tôi - Pro Realty</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css">
    <link href="https://fonts.googleapis.com/css2?family=Roboto:wght@300;400;500;700;900&display=swap" rel="stylesheet">
    <style>
        :root {
            --primary-color: #0046be;
            --secondary-color: #e03c31;
            --text-main: #2C2C2C;
        }

        body {
            font-family: 'Roboto', sans-serif;
            background-color: #f4f4f4;
            font-size: 14px;
        }

        .header-wrapper {
            background: #fff;
            box-shadow: 0 1px 3px rgba(0,0,0,0.1);
            position: sticky;
            top: 0;
            z-index: 1000;
        }

        .logo-box {
            background: var(--primary-color);
            color: white;
            padding: 2px 8px;
            border-radius: 4px;
            font-weight: 900;
        }

        .account-container {
            max-width: 1200px;
            margin: 30px auto;
            padding: 0 15px;
        }

        .account-sidebar {
            background: white;
            border-radius: 8px;
            padding: 20px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.08);
        }

        .user-info {
            text-align: center;
            padding-bottom: 20px;
            border-bottom: 1px solid #eee;
            margin-bottom: 20px;
        }

        .user-avatar {
            width: 80px;
            height: 80px;
            border-radius: 50%;
            margin-bottom: 15px;
            object-fit: cover;
        }

        .nav-menu {
            list-style: none;
            padding: 0;
            margin: 0;
        }

        .nav-menu li {
            margin-bottom: 5px;
        }

        .nav-menu a {
            display: flex;
            align-items: center;
            gap: 12px;
            padding: 12px 15px;
            color: var(--text-main);
            text-decoration: none;
            border-radius: 6px;
            transition: all 0.3s;
        }

        .nav-menu a:hover,
        .nav-menu a.active {
            background: rgba(0,70,190,0.1);
            color: var(--primary-color);
        }

        .nav-menu i {
            font-size: 1.2rem;
        }

        .account-content {
            background: white;
            border-radius: 8px;
            padding: 30px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.08);
        }

        .section-title {
            font-size: 1.5rem;
            font-weight: 700;
            margin-bottom: 20px;
            padding-bottom: 10px;
            border-bottom: 2px solid var(--primary-color);
        }

        .stats-card {
            background: linear-gradient(135deg, var(--primary-color), #0056d6);
            color: white;
            padding: 20px;
            border-radius: 8px;
            text-align: center;
        }

        .stats-number {
            font-size: 2rem;
            font-weight: 700;
        }

        .property-item {
            border: 1px solid #eee;
            border-radius: 8px;
            padding: 15px;
            margin-bottom: 15px;
            display: flex;
            gap: 15px;
            transition: all 0.3s;
        }

        .property-item:hover {
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
        }

        .property-image {
            width: 120px;
            height: 90px;
            border-radius: 6px;
            object-fit: cover;
        }

        .property-info {
            flex: 1;
        }

        .property-status {
            display: inline-block;
            padding: 3px 10px;
            border-radius: 4px;
            font-size: 0.75rem;
            font-weight: 600;
        }

        .status-active {
            background: #d4edda;
            color: #155724;
        }

        .status-pending {
            background: #fff3cd;
            color: #856404;
        }

        .status-rejected {
            background: #f8d7da;
            color: #721c24;
        }

        .status-paused {
            background: #e2e3e5;
            color: #383d41;
        }

        .status-expired {
            background: #f8d7da;
            color: #721c24;
        }

        .btn-action {
            padding: 5px 12px;
            font-size: 0.85rem;
            border-radius: 4px;
        }

        /* Filter buttons */
        .filter-buttons {
            margin-bottom: 20px;
            display: flex;
            gap: 10px;
            flex-wrap: wrap;
        }

        .filter-btn {
            padding: 8px 16px;
            border: 1px solid #dee2e6;
            background: white;
            border-radius: 20px;
            cursor: pointer;
            transition: all 0.3s;
            font-size: 0.9rem;
        }

        .filter-btn:hover {
            border-color: var(--primary-color);
            color: var(--primary-color);
        }

        .filter-btn.active {
            background: var(--primary-color);
            color: white;
            border-color: var(--primary-color);
        }
    </style>
</head>
<body>
<!-- HEADER -->
<header class="header-wrapper">
    <div class="container">
        <nav class="navbar navbar-expand-lg py-3">
            <a class="navbar-brand d-flex align-items-center gap-2" href="/">
                <div class="logo-box">PRO</div>
                <span class="fw-black fs-4 text-primary">REALTY<span class="text-warning">.VN</span></span>
            </a>

            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
                <span class="navbar-toggler-icon"></span>
            </button>

            <div class="collapse navbar-collapse justify-content-end" id="navbarNav">
                <ul class="navbar-nav gap-3 fw-bold small text-uppercase">
                    <li class="nav-item"><a class="nav-link" href="">Nhà đất bán</a></li>
                    <li class="nav-item"><a class="nav-link" href="#">Nhà đất cho thuê</a></li>
                    <li class="nav-item"><a class="nav-link" href="#">Dự án</a></li>
                    <li class="nav-item"><a class="nav-link" href="#">Tin tức</a></li>
                </ul>
                <div class="ms-4 d-flex gap-2">
                    <button class="btn btn-danger btn-sm fw-bold px-3" onclick="window.location.href='/customer/post-property'">Đăng tin</button>
                    <button class="btn btn-outline-secondary btn-sm" onclick="logout()">Đăng xuất</button>
                </div>
            </div>
        </nav>
    </div>
</header>

<div class="account-container">
    <div class="row">
        <!-- SIDEBAR -->
        <div class="col-lg-3 mb-4">
            <div class="account-sidebar">
                <div class="user-info">
                    <img src="https://randomuser.me/api/portraits/men/32.jpg" alt="Avatar" class="user-avatar">
                    <h5 class="mb-1" id="accName">---</h5>
                    <p class="text-muted small mb-2" id="accEmail">nguyenvana@gmail.com</p>
                    <span class="badge bg-primary">Tài khoản Cá nhân</span>
                </div>

                <ul class="nav-menu">
                    <li><a href="#" class="active"><i class="bi bi-grid"></i> Tổng quan</a></li>
                    <li><a href="#"><i class="bi bi-bell"></i> Thông báo</a></li>
                    <li><a href="#"><i class="bi bi-list-ul"></i> Tin đăng của tôi</a></li>
                    <li><a href="#"><i class="bi bi-graph-up"></i> Thống kê tin đăng</a></li>
                    <li><a href="#"><i class="bi bi-heart"></i> Tin đã lưu</a></li>
                    <li><a href="#"><i class="bi bi-clock-history"></i> Lịch sử xem</a></li>
                    <li><a href="#"><i class="bi bi-person"></i> Thông tin cá nhân</a></li>
                    <li><a href="#"><i class="bi bi-shield-check"></i> Đổi mật khẩu</a></li>
                    <li><a href="#"><i class="bi bi-credit-card"></i> Nạp tiền</a></li>
                    <li><a href="#"><i class="bi bi-box-seam"></i> Quản lý gói dịch vụ</a></li>
                    <li><a href="#"><i class="bi bi-receipt"></i> Lịch sử giao dịch</a></li>
                    <li><a href="#"><i class="bi bi-headset"></i> Hỗ trợ / Liên hệ</a></li>
                </ul>
            </div>
        </div>

        <!-- MAIN CONTENT -->
        <div class="col-lg-9">
            <div class="account-content">
                <h4 class="section-title">Tổng quan tài khoản</h4>

                <!-- STATS -->
                <div class="row g-3 mb-4">
                    <div class="col-md-3 col-6">
                        <div class="stats-card">
                            <div class="stats-number">12</div>
                            <div>Tin đang đăng</div>
                        </div>
                    </div>
                    <div class="col-md-3 col-6">
                        <div class="stats-card" style="background: linear-gradient(135deg, #52c41a, #73d13d);">
                            <div class="stats-number">8</div>
                            <div>Tin đã duyệt</div>
                        </div>
                    </div>
                    <div class="col-md-3 col-6">
                        <div class="stats-card" style="background: linear-gradient(135deg, #FFB800, #ffd700);">
                            <div class="stats-number">1,234</div>
                            <div>Lượt xem</div>
                        </div>
                    </div>
                    <div class="col-md-3 col-6">
                        <div class="stats-card" style="background: linear-gradient(135deg, #e03c31, #ff4757);">
                            <div class="stats-number">45</div>
                            <div>Tin đã lưu</div>
                        </div>
                    </div>
                </div>

                <!-- FILTER BUTTONS -->
                <div class="filter-buttons">
                    <button class="filter-btn active" onclick="filterByStatus(null)">
                        <i class="bi bi-grid"></i> Tất cả
                    </button>
                    <button class="filter-btn" onclick="filterByStatus('active')">
                        <i class="bi bi-check-circle"></i> Đang hiển thị
                    </button>
                    <button class="filter-btn" onclick="filterByStatus('pending')">
                        <i class="bi bi-clock"></i> Chờ duyệt
                    </button>
                    <button class="filter-btn" onclick="filterByStatus('rejected')">
                        <i class="bi bi-x-circle"></i> Từ chối
                    </button>
                    <button class="filter-btn" onclick="filterByStatus('paused')">
                        <i class="bi bi-pause-circle"></i> Tạm dừng
                    </button>
                    <button class="filter-btn" onclick="filterByStatus('expired')">
                        <i class="bi bi-clock-history"></i> Hết hạn
                    </button>
                </div>

                <!-- RECENT PROPERTIES -->
                <h5 class="mb-3">Tin đăng gần đây</h5>

                <div id="propertiesContainer">
                    <!-- Properties will be loaded here by jQuery -->
                    <div class="text-center py-5">
                        <div class="spinner-border text-primary" role="status">
                            <span class="visually-hidden">Đang tải...</span>
                        </div>
                        <p class="text-muted mt-3">Đang tải tin đăng...</p>
                    </div>
                </div>

                <div class="text-center mt-3">
                    <a href="/customer/my-properties" class="btn btn-outline-primary">Xem tất cả tin đăng</a>
                </div>
            </div>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
<script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
<script src="../../../user/assets/js/account.js"></script>
</body>
</html>