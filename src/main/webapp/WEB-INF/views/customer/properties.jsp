
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Nhà đất bán - Pro Realty</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css">
    <link href="https://fonts.googleapis.com/css2?family=Roboto:wght@300;400;500;700;900&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.2/css/all.min.css">
    <style>
        :root {
            --primary-color: #0d6efd;
            --secondary-color: #6c757d;
            --danger-color: #dc3545;
            --warning-color: #ffc107;
            --success-color: #198754;
            --dark-color: #212529;
            --light-color: #f8f9fa;
            --border-radius: 8px;
            --box-shadow: 0 4px 12px rgba(0, 0, 0, 0.08);
        }
        
        body {
            font-family: 'Roboto', sans-serif;
            background-color: #f5f7fa;
            color: #333;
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

        .hero-section {
            background: linear-gradient(135deg, rgba(0,54,148,0.9), rgba(0,70,190,0.9)),
                        url('https://images.unsplash.com/photo-1560518883-ce09059eeffa?w=1600');
            background-size: cover;
            background-position: center;
            padding: 80px 0;
            color: white;
        }

        .hero-title {
            font-size: 2.5rem;
            font-weight: 700;
            margin-bottom: 20px;
        }
        
        .breadcrumb {
            background-color: transparent;
            padding: 15px 0;
            margin-bottom: 0;
        }
        
        /* Container chính với layout flex */
        .main-container {
            display: flex;
            gap: 25px;
            margin-top: 20px;
        }
        
        /* Sidebar cố định */
        .filter-sidebar-wrapper {
            width: 280px;
            flex-shrink: 0;
            position: sticky;
            top: 100px;
            height: calc(100vh - 120px);
            overflow-y: auto;
            padding-right: 10px;
        }
        
        .filter-sidebar {
            background-color: white;
            border-radius: var(--border-radius);
            padding: 20px;
            box-shadow: var(--box-shadow);
            margin-bottom: 25px;
        }
        
        .filter-title {
            font-weight: 700;
            margin-bottom: 20px;
            color: var(--dark-color);
            padding-bottom: 10px;
            border-bottom: 2px solid #f0f0f0;
        }
        
        .filter-group {
            margin-bottom: 25px;
        }
        
        .filter-group label {
            font-weight: 600;
            margin-bottom: 10px;
            display: block;
            color: var(--dark-color);
            font-size: 0.95rem;
        }
        
        .filter-option {
            display: inline-block;
            padding: 6px 14px;
            margin: 0 5px 10px 0;
            border: 1px solid #dee2e6;
            border-radius: 50px;
            font-size: 0.85rem;
            cursor: pointer;
            transition: all 0.2s;
        }
        
        .filter-option:hover, .filter-option.active {
            background-color: var(--primary-color);
            color: white;
            border-color: var(--primary-color);
        }
        
        /* Nội dung chính */
        .content-wrapper {
            flex-grow: 1;
            min-width: 0;
        }
        
        /* Thanh thống kê */
        .stats-bar {
            background-color: white;
            border-radius: var(--border-radius);
            padding: 15px 20px;
            margin-bottom: 25px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            box-shadow: var(--box-shadow);
            flex-wrap: wrap;
            gap: 15px;
        }
        
        .stat-item {
            display: flex;
            align-items: center;
            gap: 10px;
        }
        
        .stat-icon {
            width: 40px;
            height: 40px;
            border-radius: 50%;
            background-color: rgba(13, 110, 253, 0.1);
            display: flex;
            align-items: center;
            justify-content: center;
            color: var(--primary-color);
        }
        
        .stat-content {
            display: flex;
            flex-direction: column;
        }
        
        .stat-value {
            font-weight: 700;
            font-size: 1.2rem;
        }
        
        .stat-label {
            font-size: 0.85rem;
            color: var(--secondary-color);
        }
        
        /* Thanh sắp xếp và chế độ xem */
        .sort-bar {
            background-color: white;
            border-radius: var(--border-radius);
            padding: 15px 20px;
            margin-bottom: 25px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            box-shadow: var(--box-shadow);
            flex-wrap: wrap;
            gap: 15px;
        }
        
        .view-mode-toggle {
            display: flex;
            align-items: center;
            gap: 8px;
        }
        
        .view-mode-btn {
            width: 36px;
            height: 36px;
            display: flex;
            align-items: center;
            justify-content: center;
            border: 1px solid #dee2e6;
            border-radius: 6px;
            background-color: white;
            color: var(--secondary-color);
            transition: all 0.2s;
        }
        
        .view-mode-btn:hover, .view-mode-btn.active {
            background-color: var(--primary-color);
            color: white;
            border-color: var(--primary-color);
        }
        
        /* CHẾ ĐỘ HIỂN THỊ GRID - 3 cột */
        .properties-grid-view {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 20px;
            margin-bottom: 30px;
        }
        
        @media (max-width: 1200px) {
            .properties-grid-view {
                grid-template-columns: repeat(2, 1fr);
            }
        }
        
        @media (max-width: 768px) {
            .properties-grid-view {
                grid-template-columns: 1fr;
            }
            
            .main-container {
                flex-direction: column;
            }
            
            .filter-sidebar-wrapper {
                width: 100%;
                position: static;
                height: auto;
                margin-bottom: 20px;
            }
        }
        
        /* CHẾ ĐỘ HIỂN THỊ LIST - 1 hàng dọc */
        .properties-list-view {
            display: flex;
            flex-direction: column;
            gap: 20px;
            margin-bottom: 30px;
        }
        
        /* Ẩn/Hiển thị chế độ xem */
        .properties-grid-view {
            display: grid;
        }
        
        .properties-list-view {
            display: none;
        }
        
        /* Thẻ bất động sản - Kiểu GRID */
        .property-card-grid {
            background-color: white;
            border-radius: var(--border-radius);
            overflow: hidden;
            box-shadow: var(--box-shadow);
            transition: transform 0.3s, box-shadow 0.3s;
            cursor: pointer;
            height: 100%;
        }
        
        .property-card-grid:hover {
            transform: translateY(-5px);
            box-shadow: 0 10px 20px rgba(0, 0, 0, 0.12);
        }
        
        .property-image-grid {
            position: relative;
            height: 180px;
            overflow: hidden;
        }
        
        .property-image-grid img {
            width: 100%;
            height: 100%;
            object-fit: cover;
            transition: transform 0.5s;
        }
        
        .property-card-grid:hover .property-image-grid img {
            transform: scale(1.05);
        }
        
        /* Thẻ bất động sản - Kiểu LIST */
        .property-card-list {
            background-color: white;
            border-radius: var(--border-radius);
            overflow: hidden;
            box-shadow: var(--box-shadow);
            transition: transform 0.3s, box-shadow 0.3s;
            cursor: pointer;
            display: flex;
            height: 200px;
        }
        
        @media (max-width: 768px) {
            .property-card-list {
                flex-direction: column;
                height: auto;
            }
            
            .property-image-list {
                width: 100% !important;
                height: 180px !important;
            }
            
            .property-body-list {
                width: 100% !important;
            }
        }
        
        .property-card-list:hover {
            transform: translateY(-3px);
            box-shadow: 0 8px 16px rgba(0, 0, 0, 0.12);
        }
        
        .property-image-list {
            position: relative;
            width: 300px;
            height: 100%;
            flex-shrink: 0;
            overflow: hidden;
        }
        
        .property-image-list img {
            width: 100%;
            height: 100%;
            object-fit: cover;
            transition: transform 0.5s;
        }
        
        .property-card-list:hover .property-image-list img {
            transform: scale(1.05);
        }
        
        .property-body-list {
            flex-grow: 1;
            padding: 20px;
            display: flex;
            flex-direction: column;
        }
        
        .property-title-list {
            font-weight: 700;
            font-size: 1.1rem;
            margin-bottom: 10px;
            color: var(--dark-color);
            line-height: 1.4;
        }
        
        .property-price-list {
            font-weight: 900;
            font-size: 1.4rem;
            color: var(--danger-color);
            margin-bottom: 15px;
        }
        
        .property-description-list {
            color: var(--secondary-color);
            font-size: 0.9rem;
            line-height: 1.5;
            margin-bottom: 15px;
            flex-grow: 1;
        }
        
        /* Common styles for both views */
        .property-badges {
            position: absolute;
            top: 10px;
            left: 10px;
            display: flex;
            flex-direction: column;
            gap: 5px;
        }
        
        .badge {
            padding: 4px 8px;
            font-size: 0.7rem;
            font-weight: 600;
            border-radius: 4px;
        }
        
        .badge-vip {
            background-color: var(--warning-color);
            color: var(--dark-color);
        }
        
        .badge-hot {
            background-color: var(--danger-color);
            color: white;
        }
        
        .badge-new {
            background-color: var(--success-color);
            color: white;
        }
        
        .property-features {
            position: absolute;
            bottom: 10px;
            right: 10px;
            display: flex;
            gap: 8px;
        }
        
        .feature-item {
            background-color: rgba(0, 0, 0, 0.7);
            color: white;
            padding: 4px 8px;
            border-radius: 4px;
            font-size: 0.7rem;
            display: flex;
            align-items: center;
            gap: 4px;
        }
        
        .property-specs {
            display: flex;
            gap: 20px;
            margin-bottom: 15px;
        }
        
        .spec-item {
            display: flex;
            flex-direction: column;
            align-items: flex-start;
            gap: 3px;
        }
        
        .spec-value {
            font-weight: 700;
            color: var(--dark-color);
            font-size: 0.9rem;
        }
        
        .spec-label {
            font-size: 0.75rem;
            color: var(--secondary-color);
        }
        
        .property-footer {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding-top: 15px;
            border-top: 1px solid #eee;
        }
        
        .property-location {
            display: flex;
            align-items: center;
            gap: 5px;
            font-size: 0.9rem;
            color: var(--secondary-color);
        }
        
        .property-meta {
            display: flex;
            gap: 15px;
        }
        
        .property-meta-item {
            display: flex;
            align-items: center;
            gap: 5px;
            font-size: 0.8rem;
            color: var(--secondary-color);
        }
        
        .property-actions {
            display: flex;
            gap: 8px;
        }
        
        .action-btn {
            width: 32px;
            height: 32px;
            display: flex;
            align-items: center;
            justify-content: center;
            border-radius: 50%;
            background-color: #f8f9fa;
            color: var(--secondary-color);
            border: none;
            transition: all 0.2s;
        }
        
        .action-btn:hover {
            background-color: var(--primary-color);
            color: white;
        }
        
        /* Nút Load More */
        .load-more-container {
            display: flex;
            justify-content: center;
            margin: 30px 0;
        }
        
        .load-more-btn {
            padding: 12px 30px;
            background-color: var(--primary-color);
            color: white;
            border: none;
            border-radius: 50px;
            font-weight: 600;
            transition: all 0.3s;
        }
        
        .load-more-btn:hover {
            background-color: #0b5ed7;
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(13, 110, 253, 0.3);
        }
        
        .load-more-btn:disabled {
            background-color: #6c757d;
            cursor: not-allowed;
            transform: none;
            box-shadow: none;
        }
        
        /* Loading spinner */
        .loading-spinner {
            display: none;
            justify-content: center;
            margin: 30px 0;
        }
        
        .spinner {
            width: 40px;
            height: 40px;
            border: 4px solid rgba(13, 110, 253, 0.2);
            border-top-color: var(--primary-color);
            border-radius: 50%;
            animation: spin 1s linear infinite;
        }
        
        @keyframes spin {
            to { transform: rotate(360deg); }
        }
        
        /* Tin nổi bật */
        .featured-property {
            grid-column: 1 / -1;
            background: linear-gradient(135deg, #1e3c72 0%, #2a5298 100%);
            color: white;
            border-radius: var(--border-radius);
            overflow: hidden;
            box-shadow: var(--box-shadow);
            display: flex;
        }
        
        .featured-content {
            padding: 25px;
            display: flex;
            flex-direction: column;
            justify-content: center;
            width: 60%;
        }
        
        .featured-badge {
            background-color: var(--warning-color);
            color: var(--dark-color);
            padding: 5px 15px;
            border-radius: 50px;
            font-weight: 700;
            font-size: 0.8rem;
            display: inline-block;
            margin-bottom: 15px;
            width: fit-content;
        }
        
        .featured-title {
            font-size: 1.5rem;
            font-weight: 900;
            margin-bottom: 10px;
            line-height: 1.3;
        }
        
        .featured-price {
            font-size: 1.8rem;
            font-weight: 900;
            color: var(--warning-color);
            margin-bottom: 15px;
        }
        
        .featured-image {
            width: 40%;
            height: 300px;
        }
        
        @media (max-width: 992px) {
            .featured-property {
                flex-direction: column;
            }
            
            .featured-content {
                width: 100%;
            }
            
            .featured-image {
                width: 100%;
                height: 250px;
            }
        }
        
        /* Range slider */
        .range-slider {
            position: relative;
            height: 20px;
            margin: 20px 0;
        }
        
        .range-track {
            position: absolute;
            top: 50%;
            left: 0;
            right: 0;
            height: 4px;
            background-color: #dee2e6;
            border-radius: 2px;
            transform: translateY(-50%);
        }
        
        .range-selected {
            position: absolute;
            top: 50%;
            height: 4px;
            background-color: var(--primary-color);
            border-radius: 2px;
            transform: translateY(-50%);
        }
        
        .range-thumb {
            position: absolute;
            top: 50%;
            width: 20px;
            height: 20px;
            background-color: white;
            border: 2px solid var(--primary-color);
            border-radius: 50%;
            transform: translateY(-50%);
            cursor: pointer;
            box-shadow: 0 2px 5px rgba(0, 0, 0, 0.2);
        }
        
        .range-values {
            display: flex;
            justify-content: space-between;
            margin-top: 10px;
            font-size: 0.9rem;
        }
    </style>
</head>
<body>
     <header class="header-wrapper">
        <div class="container">
            <nav class="navbar navbar-expand-lg py-3">
                <a class="navbar-brand d-flex align-items-center gap-2" href="#">
                    <div class="logo-box">PRO</div>
                    <span class="fw-black fs-4 text-primary">REALTY<span class="text-warning">.VN</span></span>
                </a>
                
                <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
                    <span class="navbar-toggler-icon"></span>
                </button>
                
                <div class="collapse navbar-collapse justify-content-end" id="navbarNav">
                    <ul class="navbar-nav gap-3 fw-bold small text-uppercase">
                        <li class="nav-item"><a class="nav-link active" href="properties.html">Nhà đất bán</a></li>
                        <li class="nav-item"><a class="nav-link" href="rent.jsp">Nhà đất cho thuê</a></li>
                        <li class="nav-item"><a class="nav-link" href="projects.jsp">Dự án</a></li>
                        <li class="nav-item"><a class="nav-link" href="news.jsp">Tin tức</a></li>
                        <li class="nav-item"><a class="nav-link" href="#">Wiki BĐS</a></li>
                    </ul>
                    <div class="ms-4 d-flex gap-2">
                        <button class="btn btn-outline-secondary btn-sm fw-bold" onclick="window.location.href='/auth/login'">Đăng nhập</button>
                        <button class="btn btn-danger btn-sm fw-bold px-3 " onclick="window.location.href='/customer/post-property'">Đăng tin miễn phí</button>
                    </div>
                </div>
            </nav>
        </div>
    </header>

    <!-- BREADCRUMB -->
    <div class="container">
        <nav aria-label="breadcrumb">
            <ol class="breadcrumb">
                <li class="breadcrumb-item"><a href="index.jsp">Trang chủ</a></li>
                <li class="breadcrumb-item"><a href="#">Bất động sản</a></li>
                <li class="breadcrumb-item active">Nhà đất bán</li>
            </ol>
        </nav>
    </div>

    <!-- MAIN CONTENT -->
    <div class="container my-4">
        <div class="main-container">
            <!-- SIDEBAR FILTERS -->
            <div class="filter-sidebar-wrapper">
                <div class="filter-sidebar">
                    <h5 class="filter-title">Bộ lọc nâng cao</h5>
                    
                    <div class="filter-group">
                        <label>Khu vực</label>
                        <select class="form-select form-select-sm">
                            <option>Toàn quốc</option>
                            <option selected>Hà Nội</option>
                            <option>TP. Hồ Chí Minh</option>
                            <option>Đà Nẵng</option>
                        </select>
                    </div>
                    
                    <div class="filter-group">
                        <label>Quận/Huyện</label>
                        <select class="form-select form-select-sm">
                            <option>Tất cả</option>
                            <option>Ba Đình</option>
                            <option>Hoàn Kiếm</option>
                            <option>Tây Hồ</option>
                            <option>Cầu Giấy</option>
                            <option>Đống Đa</option>
                        </select>
                    </div>

                    <div class="filter-group">
                        <label>Loại hình</label>
                        <div class="form-check">
                            <input class="form-check-input" type="checkbox" id="type1" checked>
                            <label class="form-check-label small" for="type1">Căn hộ chung cư</label>
                        </div>
                        <div class="form-check">
                            <input class="form-check-input" type="checkbox" id="type2">
                            <label class="form-check-label small" for="type2">Nhà riêng</label>
                        </div>
                        <div class="form-check">
                            <input class="form-check-input" type="checkbox" id="type3">
                            <label class="form-check-label small" for="type3">Biệt thự</label>
                        </div>
                        <div class="form-check">
                            <input class="form-check-input" type="checkbox" id="type4">
                            <label class="form-check-label small" for="type4">Đất nền</label>
                        </div>
                    </div>

                    <div class="filter-group">
                        <label>Mức giá (tỷ VNĐ)</label>
                        <div class="range-slider" id="price-range-slider">
                            <div class="range-track"></div>
                            <div class="range-selected" id="price-selected"></div>
                            <div class="range-thumb" id="price-thumb-min"></div>
                            <div class="range-thumb" id="price-thumb-max"></div>
                        </div>
                        <div class="range-values">
                            <span id="price-min-value">0</span>
                            <span id="price-max-value">50+</span>
                        </div>
                    </div>

                    <div class="filter-group">
                        <label>Diện tích (m²)</label>
                        <div class="d-flex flex-wrap gap-2">
                            <span class="filter-option">Dưới 30</span>
                            <span class="filter-option active">30-50</span>
                            <span class="filter-option">50-80</span>
                            <span class="filter-option">80-100</span>
                            <span class="filter-option">100-150</span>
                        </div>
                    </div>

                    <div class="filter-group">
                        <label>Số phòng ngủ</label>
                        <div class="d-flex flex-wrap gap-2">
                            <span class="filter-option">1</span>
                            <span class="filter-option active">2</span>
                            <span class="filter-option">3</span>
                            <span class="filter-option">4+</span>
                        </div>
                    </div>

                    <div class="filter-group">
                        <label>Tiện ích</label>
                        <div class="form-check">
                            <input class="form-check-input" type="checkbox" id="util1">
                            <label class="form-check-label small" for="util1">Chỗ đậu xe</label>
                        </div>
                        <div class="form-check">
                            <input class="form-check-input" type="checkbox" id="util2">
                            <label class="form-check-label small" for="util2">Hồ bơi</label>
                        </div>
                        <div class="form-check">
                            <input class="form-check-input" type="checkbox" id="util3">
                            <label class="form-check-label small" for="util3">Phòng gym</label>
                        </div>
                    </div>

                    <button class="btn btn-primary w-100 mb-2">Áp dụng bộ lọc</button>
                    <button class="btn btn-outline-secondary w-100">Đặt lại</button>
                </div>
                
                <!-- Thông tin hỗ trợ -->
                <div class="filter-sidebar mt-3">
                    <h6 class="filter-title">Hỗ trợ trực tuyến</h6>
                    <div class="mb-3">
                        <div class="d-flex align-items-center gap-2 mb-2">
                            <div class="stat-icon">
                                <i class="bi bi-telephone"></i>
                            </div>
                            <div>
                                <div class="fw-bold">Hotline: 1900 1234</div>
                                <small class="text-secondary">8:00 - 22:00 hàng ngày</small>
                            </div>
                        </div>
                        <div class="d-flex align-items-center gap-2">
                            <div class="stat-icon">
                                <i class="bi bi-chat-dots"></i>
                            </div>
                            <div>
                                <div class="fw-bold">Chat với tư vấn viên</div>
                                <small class="text-secondary">Hỗ trợ 24/7</small>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <!-- PROPERTIES LIST -->
            <div class="content-wrapper">
                <!-- Thống kê -->
                <div class="stats-bar">
                    <div class="stat-item">
                        <div class="stat-icon">
                            <i class="bi bi-house-door"></i>
                        </div>
                        <div class="stat-content">
                            <div class="stat-value">2,548</div>
                            <div class="stat-label">Bất động sản</div>
                        </div>
                    </div>
                    <div class="stat-item">
                        <div class="stat-icon">
                            <i class="bi bi-eye"></i>
                        </div>
                        <div class="stat-content">
                            <div class="stat-value">15.2K</div>
                            <div class="stat-label">Lượt xem hôm nay</div>
                        </div>
                    </div>
                    <div class="stat-item">
                        <div class="stat-icon">
                            <i class="bi bi-star"></i>
                        </div>
                        <div class="stat-content">
                            <div class="stat-value">328</div>
                            <div class="stat-label">Tin VIP</div>
                        </div>
                    </div>
                </div>

                <!-- Thanh sắp xếp -->
                <div class="sort-bar">
                    <div class="d-flex align-items-center gap-2">
                        <span class="fw-bold" id="current-items">10</span> trong <span class="fw-bold">2,548</span> kết quả
                    </div>
                    
                    <div class="d-flex align-items-center gap-3">
                        <div class="view-mode-toggle">
                            <button class="view-mode-btn active" id="grid-view-btn" title="Chế độ lưới">
                                <i class="bi bi-grid-3x3-gap"></i>
                            </button>
                            <button class="view-mode-btn" id="list-view-btn" title="Chế độ danh sách">
                                <i class="bi bi-list-task"></i>
                            </button>
                        </div>
                        
                        <div class="d-flex gap-2 align-items-center">
                            <span class="small">Sắp xếp:</span>
                            <select class="form-select form-select-sm w-auto">
                                <option>Mới nhất</option>
                                <option>Giá thấp đến cao</option>
                                <option>Giá cao đến thấp</option>
                                <option>Diện tích</option>
                            </select>
                        </div>
                    </div>
                </div>

                <!-- Properties Grid View (Mặc định) -->
                <div class="properties-grid-view" id="properties-grid-view">
                    <!-- Property 1 -->
                    <div class="property-card-grid" onclick="window.location.href='/customer/property-detail'">
                        <div class="property-image-grid">
                            <img src="https://images.unsplash.com/photo-1613490493576-7fde63acd811?w=800" alt="">
                            <div class="property-badges">
                                <span class="badge badge-vip">VIP</span>
                            </div>
                            <div class="property-features">
                                <div class="feature-item">
                                    <i class="bi bi-camera-fill"></i> 12
                                </div>
                            </div>
                        </div>
                        <div class="property-body-list">
                            <h6 class="property-title-list">Chung cư Times City 3PN full nội thất</h6>
                            <div class="property-price-list">8.5 Tỷ</div>
                            <div class="property-specs">
                                <div class="spec-item">
                                    <span class="spec-value">120m²</span>
                                    <span class="spec-label">Diện tích</span>
                                </div>
                                <div class="spec-item">
                                    <span class="spec-value">3</span>
                                    <span class="spec-label">Phòng ngủ</span>
                                </div>
                                <div class="spec-item">
                                    <span class="spec-value">2</span>
                                    <span class="spec-label">WC</span>
                                </div>
                            </div>
                            <div class="property-footer">
                                <div class="property-location"><i class="bi bi-geo-alt"></i> Hai Bà Trưng, Hà Nội</div>
                                <div class="property-actions">
                                    <button class="action-btn" title="Yêu thích">
                                        <i class="bi bi-heart"></i>
                                    </button>
                                </div>
                            </div>
                        </div>
                    </div>

                </div>

                <!-- Properties List View (Ẩn mặc định) -->
                <div class="properties-list-view" id="properties-list-view">
                    <!-- Property 1 - List View -->
                    <div class="property-card-list" onclick="window.location.href='/customer/property-detail'">
                        <div class="property-image-list">
                            <img src="https://images.unsplash.com/photo-1613490493576-7fde63acd811?w=800" alt="">
                            <div class="property-badges">
                                <span class="badge badge-vip">VIP</span>
                            </div>
                            <div class="property-features">
                                <div class="feature-item">
                                    <i class="bi bi-camera-fill"></i> 12
                                </div>
                                <div class="feature-item">
                                    <i class="bi bi-clock-history"></i> 2h trước
                                </div>
                            </div>
                        </div>
                        <div class="property-body-list">
                            <h6 class="property-title-list">Chung cư cao cấp Times City 3PN full nội thất</h6>
                            <div class="property-price-list">8.5 Tỷ</div>
                            <p class="property-description-list">Căn hộ full nội thất cao cấp, view thoáng, gần trung tâm thương mại, trường học và bệnh viện. Thiết kế hiện đại, tiện nghi đầy đủ.</p>
                            <div class="property-specs">
                                <div class="spec-item">
                                    <span class="spec-value">120m²</span>
                                    <span class="spec-label">Diện tích</span>
                                </div>
                                <div class="spec-item">
                                    <span class="spec-value">3</span>
                                    <span class="spec-label">Phòng ngủ</span>
                                </div>
                                <div class="spec-item">
                                    <span class="spec-value">2</span>
                                    <span class="spec-label">WC</span>
                                </div>
                                <div class="spec-item">
                                    <span class="spec-value">Tầng 12</span>
                                    <span class="spec-label">Vị trí</span>
                                </div>
                                <div class="spec-item">
                                    <span class="spec-value">Đông Nam</span>
                                    <span class="spec-label">Hướng</span>
                                </div>
                            </div>
                            <div class="property-footer">
                                <div class="property-location"><i class="bi bi-geo-alt"></i> Hai Bà Trưng, Hà Nội</div>
                                <div class="property-meta">
                                    <div class="property-meta-item">
                                        <i class="bi bi-eye"></i> 245 lượt xem
                                    </div>
                                    <div class="property-meta-item">
                                        <i class="bi bi-calendar"></i> 2 ngày trước
                                    </div>
                                </div>
                                <div class="property-actions">
                                    <button class="action-btn" title="Yêu thích">
                                        <i class="bi bi-heart"></i>
                                    </button>
                                </div>
                            </div>
                        </div>
                    </div>

                    <!-- Property 2 - List View -->
                    <div class="property-card-list" onclick="window.location.href='/customer/property-detail'">
                        <div class="property-image-list">
                            <img src="https://images.unsplash.com/photo-1512917774080-9991f1c4c750?w=800" alt="">
                            <div class="property-badges">
                                <span class="badge badge-hot">HOT</span>
                            </div>
                            <div class="property-features">
                                <div class="feature-item">
                                    <i class="bi bi-camera-fill"></i> 8
                                </div>
                                <div class="feature-item">
                                    <i class="bi bi-clock-history"></i> 5h trước
                                </div>
                            </div>
                        </div>
                        <div class="property-body-list">
                            <h6 class="property-title-list">Nhà phố Thái Hà - Mặt tiền kinh doanh - Ô tô tránh</h6>
                            <div class="property-price-list">22.5 Tỷ</div>
                            <p class="property-description-list">Nhà mặt phố Thái Hà, vị trí đắc địa, mặt tiền rộng phù hợp kinh doanh đa ngành nghề. Ô tô tránh thoải mái, thiết kế 5 tầng hiện đại.</p>
                            <div class="property-specs">
                                <div class="spec-item">
                                    <span class="spec-value">85m²</span>
                                    <span class="spec-label">Diện tích</span>
                                </div>
                                <div class="spec-item">
                                    <span class="spec-value">4</span>
                                    <span class="spec-label">Phòng ngủ</span>
                                </div>
                                <div class="spec-item">
                                    <span class="spec-value">3</span>
                                    <span class="spec-label">WC</span>
                                </div>
                                <div class="spec-item">
                                    <span class="spec-value">Tầng 5</span>
                                    <span class="spec-label">Vị trí</span>
                                </div>
                                <div class="spec-item">
                                    <span class="spec-value">Tây Bắc</span>
                                    <span class="spec-label">Hướng</span>
                                </div>
                            </div>
                            <div class="property-footer">
                                <div class="property-location"><i class="bi bi-geo-alt"></i> Đống Đa, Hà Nội</div>
                                <div class="property-meta">
                                    <div class="property-meta-item">
                                        <i class="bi bi-eye"></i> 189 lượt xem
                                    </div>
                                    <div class="property-meta-item">
                                        <i class="bi bi-calendar"></i> 1 ngày trước
                                    </div>
                                </div>
                                <div class="property-actions">
                                    <button class="action-btn" title="Yêu thích">
                                        <i class="bi bi-heart"></i>
                                    </button>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Loading Spinner (ẩn ban đầu) -->
                <div class="loading-spinner" id="loading-spinner">
                    <div class="spinner"></div>
                </div>

                <!-- Nút Load More -->
                <div class="load-more-container">
                    <button class="load-more-btn" id="load-more-btn">
                        <i class="bi bi-arrow-down-circle me-2"></i>Xem thêm bất động sản
                    </button>
                </div>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        document.addEventListener('DOMContentLoaded', function() {
            // Xử lý nút Load More
            const loadMoreBtn = document.getElementById('load-more-btn');
            const loadingSpinner = document.getElementById('loading-spinner');
            const currentItemsSpan = document.getElementById('current-items');
            let currentItems = 6;
            const totalItems = 2548;
            
            // Mẫu dữ liệu bất động sản để load thêm (cho cả grid và list)
            const sampleProperties = [
                {
                    image: "https://images.unsplash.com/photo-1600573472550-8090d81ea5f9?w=800",
                    title: "Chung cư Goldmark City 3PN view hồ",
                    price: "7.2 Tỷ",
                    area: "95m²",
                    rooms: "3",
                    wc: "2",
                    location: "Hà Đông, Hà Nội",
                    description: "Căn hộ cao cấp view hồ tuyệt đẹp, full nội thất cao cấp, gần trung tâm thương mại và công viên.",
                    badges: ["new"],
                    photos: 12,
                    views: 156,
                    days: 1
                },
                {
                    image: "https://images.unsplash.com/photo-1600566753086-00f18fb6b3ea?w=800",
                    title: "Nhà phố Trung Hòa 4 tầng mặt ngõ",
                    price: "9.8 Tỷ",
                    area: "60m²",
                    rooms: "4",
                    wc: "3",
                    location: "Cầu Giấy, Hà Nội",
                    description: "Nhà mặt ngõ yên tĩnh, thiết kế 4 tầng hiện đại, sổ đỏ chính chủ, gần các trường học và bệnh viện.",
                    badges: ["vip"],
                    photos: 15,
                    views: 234,
                    days: 2
                },
                {
                    image: "https://images.unsplash.com/photo-1600566752355-35792bedcfea?w=800",
                    title: "Căn hộ Sunrise City 2PN full nội thất",
                    price: "5.5 Tỷ",
                    area: "70m²",
                    rooms: "2",
                    wc: "2",
                    location: "Quận 7, TP.HCM",
                    description: "Căn hộ cao cấp tại Sunrise City, full nội thất, view thành phố, tiện ích đầy đủ, an ninh tuyệt đối.",
                    badges: ["hot"],
                    photos: 10,
                    views: 189,
                    days: 3
                }
            ];
            
            // Hàm tạo HTML cho property card (Grid view)
            function createPropertyCardGrid(property) {
                let badgesHTML = '';
                if (property.badges.includes('vip')) {
                    badgesHTML += '<span class="badge badge-vip">VIP</span>';
                }
                if (property.badges.includes('hot')) {
                    badgesHTML += '<span class="badge badge-hot">HOT</span>';
                }
                if (property.badges.includes('new')) {
                    badgesHTML += '<span class="badge badge-new">MỚI</span>';
                }
                
                return `
                    <div class="property-card-grid" onclick="window.location.href='property-detail.html'">
                        <div class="property-image-grid">
                            <img src="${property.image}" alt="${property.title}">
                            ${badgesHTML ? `<div class="property-badges">${badgesHTML}</div>` : ''}
                            <div class="property-features">
                                <div class="feature-item">
                                    <i class="bi bi-camera-fill"></i> ${property.photos}
                                </div>
                            </div>
                        </div>
                        <div class="property-body-list">
                            <h6 class="property-title-list">${property.title}</h6>
                            <div class="property-price-list">${property.price}</div>
                            <div class="property-specs">
                                <div class="spec-item">
                                    <span class="spec-value">${property.area}</span>
                                    <span class="spec-label">Diện tích</span>
                                </div>
                                <div class="spec-item">
                                    <span class="spec-value">${property.rooms}</span>
                                    <span class="spec-label">Phòng ngủ</span>
                                </div>
                                <div class="spec-item">
                                    <span class="spec-value">${property.wc}</span>
                                    <span class="spec-label">WC</span>
                                </div>
                            </div>
                            <div class="property-footer">
                                <div class="property-location"><i class="bi bi-geo-alt"></i> ${property.location}</div>
                                <div class="property-actions">
                                    <button class="action-btn" title="Yêu thích">
                                        <i class="bi bi-heart"></i>
                                    </button>
                                </div>
                            </div>
                        </div>
                    </div>
                `;
            }
            
            // Hàm tạo HTML cho property card (List view)
            function createPropertyCardList(property) {
                let badgesHTML = '';
                if (property.badges.includes('vip')) {
                    badgesHTML += '<span class="badge badge-vip">VIP</span>';
                }
                if (property.badges.includes('hot')) {
                    badgesHTML += '<span class="badge badge-hot">HOT</span>';
                }
                if (property.badges.includes('new')) {
                    badgesHTML += '<span class="badge badge-new">MỚI</span>';
                }
                
                return `
                    <div class="property-card-list" onclick="window.location.href='property-detail.html'">
                        <div class="property-image-list">
                            <img src="${property.image}" alt="${property.title}">
                            ${badgesHTML ? `<div class="property-badges">${badgesHTML}</div>` : ''}
                            <div class="property-features">
                                <div class="feature-item">
                                    <i class="bi bi-camera-fill"></i> ${property.photos}
                                </div>
                                <div class="feature-item">
                                    <i class="bi bi-clock-history"></i> ${property.days} ngày
                                </div>
                            </div>
                        </div>
                        <div class="property-body-list">
                            <h6 class="property-title-list">${property.title}</h6>
                            <div class="property-price-list">${property.price}</div>
                            <p class="property-description-list">${property.description}</p>
                            <div class="property-specs">
                                <div class="spec-item">
                                    <span class="spec-value">${property.area}</span>
                                    <span class="spec-label">Diện tích</span>
                                </div>
                                <div class="spec-item">
                                    <span class="spec-value">${property.rooms}</span>
                                    <span class="spec-label">Phòng ngủ</span>
                                </div>
                                <div class="spec-item">
                                    <span class="spec-value">${property.wc}</span>
                                    <span class="spec-label">WC</span>
                                </div>
                                <div class="spec-item">
                                    <span class="spec-value">Tầng 12</span>
                                    <span class="spec-label">Vị trí</span>
                                </div>
                                <div class="spec-item">
                                    <span class="spec-value">Đông Nam</span>
                                    <span class="spec-label">Hướng</span>
                                </div>
                            </div>
                            <div class="property-footer">
                                <div class="property-location"><i class="bi bi-geo-alt"></i> ${property.location}</div>
                                <div class="property-meta">
                                    <div class="property-meta-item">
                                        <i class="bi bi-eye"></i> ${property.views} lượt xem
                                    </div>
                                    <div class="property-meta-item">
                                        <i class="bi bi-calendar"></i> ${property.days} ngày trước
                                    </div>
                                </div>
                                <div class="property-actions">
                                    <button class="action-btn" title="Yêu thích">
                                        <i class="bi bi-heart"></i>
                                    </button>
                                </div>
                            </div>
                        </div>
                    </div>
                `;
            }
            
            // Xử lý click nút Load More
            loadMoreBtn.addEventListener('click', function() {
                // Hiển thị loading spinner
                loadingSpinner.style.display = 'flex';
                loadMoreBtn.disabled = true;
                loadMoreBtn.innerHTML = '<i class="bi bi-hourglass-split me-2"></i>Đang tải...';
                
                // Giả lập tải dữ liệu
                setTimeout(() => {
                    // Xác định chế độ hiển thị hiện tại
                    const isGridView = document.getElementById('properties-grid-view').style.display !== 'none';
                    
                    // Thêm các property mới
                    sampleProperties.forEach(property => {
                        if (isGridView) {
                            // Thêm vào grid view
                            document.getElementById('properties-grid-view').innerHTML += createPropertyCardGrid(property);
                        } else {
                            // Thêm vào list view
                            document.getElementById('properties-list-view').innerHTML += createPropertyCardList(property);
                        }
                        currentItems++;
                    });
                    
                    // Cập nhật số lượng hiển thị
                    currentItemsSpan.textContent = currentItems;
                    
                    // Ẩn loading spinner
                    loadingSpinner.style.display = 'none';
                    loadMoreBtn.disabled = false;
                    loadMoreBtn.innerHTML = '<i class="bi bi-arrow-down-circle me-2"></i>Xem thêm bất động sản';
                    
                    // Nếu đã tải hết, ẩn nút load more
                    if (currentItems >= totalItems) {
                        loadMoreBtn.style.display = 'none';
                    }
                }, 1500);
            });
            
            // Xử lý nút yêu thích
            document.addEventListener('click', function(e) {
                if (e.target.closest('.action-btn')) {
                    e.preventDefault();
                    e.stopPropagation();
                    const btn = e.target.closest('.action-btn');
                    const icon = btn.querySelector('i');
                    if (icon.classList.contains('bi-heart')) {
                        icon.classList.remove('bi-heart');
                        icon.classList.add('bi-heart-fill');
                        icon.style.color = '#dc3545';
                    } else {
                        icon.classList.remove('bi-heart-fill');
                        icon.classList.add('bi-heart');
                        icon.style.color = '';
                    }
                }
            });
            
            // Xử lý chuyển đổi chế độ xem
            const gridViewBtn = document.getElementById('grid-view-btn');
            const listViewBtn = document.getElementById('list-view-btn');
            const gridView = document.getElementById('properties-grid-view');
            const listView = document.getElementById('properties-list-view');
            
            gridViewBtn.addEventListener('click', function() {
                this.classList.add('active');
                listViewBtn.classList.remove('active');
                gridView.style.display = 'grid';
                listView.style.display = 'none';
            });
            
            listViewBtn.addEventListener('click', function() {
                this.classList.add('active');
                gridViewBtn.classList.remove('active');
                gridView.style.display = 'none';
                listView.style.display = 'flex';
            });
            
            // Xử lý range slider giá
            const priceSlider = document.getElementById('price-range-slider');
            const priceSelected = document.getElementById('price-selected');
            const priceThumbMin = document.getElementById('price-thumb-min');
            const priceThumbMax = document.getElementById('price-thumb-max');
            const priceMinValue = document.getElementById('price-min-value');
            const priceMaxValue = document.getElementById('price-max-value');
            
            let minPrice = 0;
            let maxPrice = 50;
            
            // Vị trí ban đầu của các thumb (30% và 70%)
            let minPos = 30;
            let maxPos = 70;
            
            function updatePriceSlider() {
                // Cập nhật vị trí của selected range
                priceSelected.style.left = minPos + '%';
                priceSelected.style.right = (100 - maxPos) + '%';
                
                // Cập nhật vị trí của thumbs
                priceThumbMin.style.left = minPos + '%';
                priceThumbMax.style.left = maxPos + '%';
                
                // Tính giá trị thực
                const minValue = Math.round((minPos / 100) * maxPrice);
                const maxValue = Math.round((maxPos / 100) * maxPrice);
                
                // Cập nhật hiển thị giá trị
                priceMinValue.textContent = minValue + (minValue === maxPrice ? '+' : '');
                priceMaxValue.textContent = maxValue + (maxValue === maxPrice ? '+' : '');
            }
            
            // Khởi tạo slider
            updatePriceSlider();
            
            // Xử lý kéo thumb
            let activeThumb = null;
            
            function startDrag(e) {
                e.preventDefault();
                activeThumb = e.target;
                document.addEventListener('mousemove', dragThumb);
                document.addEventListener('mouseup', stopDrag);
            }
            
            function dragThumb(e) {
                if (!activeThumb) return;
                
                const sliderRect = priceSlider.getBoundingClientRect();
                let pos = ((e.clientX - sliderRect.left) / sliderRect.width) * 100;
                
                // Giới hạn trong phạm vi slider
                pos = Math.max(0, Math.min(100, pos));
                
                if (activeThumb === priceThumbMin) {
                    // Đảm bảo min không vượt quá max - 5%
                    minPos = Math.min(pos, maxPos - 5);
                } else {
                    // Đảm bảo max không nhỏ hơn min + 5%
                    maxPos = Math.max(pos, minPos + 5);
                }
                
                updatePriceSlider();
            }
            
            function stopDrag() {
                activeThumb = null;
                document.removeEventListener('mousemove', dragThumb);
                document.removeEventListener('mouseup', stopDrag);
            }
            
            // Thêm event listeners cho thumbs
            priceThumbMin.addEventListener('mousedown', startDrag);
            priceThumbMax.addEventListener('mousedown', startDrag);
            
            // Xử lý tùy chọn bộ lọc
            const filterOptions = document.querySelectorAll('.filter-option');
            filterOptions.forEach(option => {
                option.addEventListener('click', function() {
                    this.classList.toggle('active');
                });
            });
        });
    </script>
</body>
</html>