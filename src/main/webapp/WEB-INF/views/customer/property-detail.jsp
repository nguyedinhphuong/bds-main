<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Chi tiết bất động sản - RealEstate</title>

    <!-- Bootstrap 5 CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Bootstrap Icons -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.0/font/bootstrap-icons.css">
    <!-- Font Awesome -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <!-- Lightbox for images -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/lightbox2/2.11.4/css/lightbox.min.css">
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
            padding-top: 56px;
        }

        /* ===== NAVIGATION ===== */
        .navbar-custom {
            background: linear-gradient(135deg, var(--primary-dark) 0%, var(--primary-color) 100%);
            padding: 1rem 0;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
            position: fixed;
            top: 0;
            width: 100%;
            z-index: 1030;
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

        /* ===== MAIN CONTENT ===== */
        .main-container {
            max-width: 1400px;
            margin: 2rem auto;
            padding: 0 1rem;
        }

        /* Loading overlay */
        .loading-overlay {
            position: fixed;
            top: 0;
            left: 0;
            right: 0;
            bottom: 0;
            background: rgba(255, 255, 255, 0.9);
            display: flex;
            justify-content: center;
            align-items: center;
            z-index: 9999;
        }

        /* ===== PROPERTY DETAIL SECTION ===== */
        .property-header {
            background: white;
            border-radius: 12px;
            padding: 2rem;
            box-shadow: var(--box-shadow);
            margin-bottom: 2rem;
        }

        .property-title-section {
            margin-bottom: 1.5rem;
        }

        .property-title-section h1 {
            font-size: 1.875rem;
            font-weight: 700;
            color: #1e293b;
            margin-bottom: 0.5rem;
        }

        .property-location {
            color: var(--secondary-color);
            font-size: 1rem;
        }

        .property-location i {
            color: var(--primary-color);
            margin-right: 0.5rem;
        }

        .property-badges {
            display: flex;
            gap: 0.5rem;
            flex-wrap: wrap;
            margin-bottom: 1.5rem;
        }

        .price-section {
            background: linear-gradient(135deg, #f8fafc 0%, #f1f5f9 100%);
            border-radius: var(--border-radius);
            padding: 1.5rem;
            margin-bottom: 2rem;
            border-left: 4px solid var(--primary-color);
        }

        .price-main {
            font-size: 2rem;
            font-weight: 700;
            color: var(--primary-color);
            margin-bottom: 0.5rem;
        }

        .price-per-m2 {
            color: var(--gray-color);
            font-size: 0.875rem;
        }

        .action-buttons {
            display: flex;
            gap: 1rem;
            margin-top: 2rem;
        }

        .btn-contact {
            flex: 1;
            background: var(--primary-color);
            color: white;
            border: none;
            padding: 0.75rem 1.5rem;
            font-weight: 600;
            border-radius: var(--border-radius);
            transition: var(--transition);
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 0.5rem;
        }

        .btn-contact:hover {
            background: var(--primary-dark);
            transform: translateY(-2px);
            box-shadow: var(--box-shadow-hover);
        }

        .btn-contact:disabled {
            opacity: 0.7;
            cursor: not-allowed;
        }

        .btn-favorite {
            width: 48px;
            height: 48px;
            border-radius: var(--border-radius);
            border: 2px solid var(--danger-color);
            background: white;
            color: var(--danger-color);
            display: flex;
            align-items: center;
            justify-content: center;
            transition: var(--transition);
        }

        .btn-favorite:hover, .btn-favorite.active {
            background: var(--danger-color);
            color: white;
        }

        .btn-favorite:disabled {
            opacity: 0.5;
            cursor: not-allowed;
        }

        /* ===== IMAGE GALLERY ===== */
        .gallery-container {
            margin-bottom: 2rem;
        }

        .main-image {
            width: 100%;
            height: 400px;
            object-fit: cover;
            border-radius: var(--border-radius);
            box-shadow: var(--box-shadow);
            cursor: pointer;
            transition: var(--transition);
        }

        .main-image:hover {
            transform: scale(1.01);
        }

        .thumbnail-container {
            display: flex;
            gap: 0.5rem;
            margin-top: 1rem;
            overflow-x: auto;
            padding-bottom: 0.5rem;
        }

        .thumbnail {
            width: 80px;
            height: 60px;
            object-fit: cover;
            border-radius: 6px;
            cursor: pointer;
            border: 2px solid transparent;
            transition: var(--transition);
        }

        .thumbnail:hover, .thumbnail.active {
            border-color: var(--primary-color);
        }

        .image-counter {
            position: absolute;
            bottom: 1rem;
            right: 1rem;
            background: rgba(0, 0, 0, 0.7);
            color: white;
            padding: 0.25rem 0.75rem;
            border-radius: 20px;
            font-size: 0.875rem;
        }

        /* ===== DETAILS SECTION ===== */
        .details-section {
            background: white;
            border-radius: 12px;
            padding: 2rem;
            box-shadow: var(--box-shadow);
            margin-bottom: 2rem;
        }

        .section-title {
            font-size: 1.25rem;
            font-weight: 600;
            color: #1e293b;
            margin-bottom: 1.5rem;
            padding-bottom: 0.75rem;
            border-bottom: 2px solid var(--gray-light);
        }

        .detail-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(250px, 1fr));
            gap: 1.5rem;
            margin-bottom: 2rem;
        }

        .detail-item {
            display: flex;
            align-items: flex-start;
            gap: 1rem;
        }

        .detail-icon {
            width: 40px;
            height: 40px;
            border-radius: 8px;
            background: var(--primary-light);
            color: var(--primary-color);
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 1.25rem;
            flex-shrink: 0;
        }

        .detail-content h6 {
            font-weight: 600;
            color: #1e293b;
            margin-bottom: 0.25rem;
        }

        .detail-content p {
            color: var(--gray-color);
            margin: 0;
            font-size: 0.875rem;
        }

        .description-content {
            line-height: 1.6;
            color: var(--secondary-color);
            white-space: pre-line;
        }

        .description-content img {
            max-width: 100%;
            height: auto;
            border-radius: var(--border-radius);
            margin: 1rem 0;
        }

        /* ===== CONTACT SECTION ===== */
        .contact-card {
            background: white;
            border-radius: 12px;
            padding: 2rem;
            box-shadow: var(--box-shadow);
            margin-bottom: 2rem;
            border-top: 4px solid var(--success-color);
        }

        .contact-avatar {
            width: 60px;
            height: 60px;
            border-radius: 50%;
            background: var(--primary-light);
            color: white;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 1.5rem;
            font-weight: 600;
            margin-bottom: 1rem;
        }

        .contact-info {
            margin-bottom: 1.5rem;
        }

        .contact-info h5 {
            font-weight: 600;
            color: #1e293b;
            margin-bottom: 0.5rem;
        }

        .contact-item {
            display: flex;
            align-items: center;
            gap: 0.75rem;
            margin-bottom: 0.75rem;
            color: var(--secondary-color);
        }

        .contact-item i {
            color: var(--primary-color);
            width: 20px;
        }

        .contact-note {
            font-size: 0.875rem;
            color: var(--gray-color);
            text-align: center;
            padding: 0.5rem;
            background: var(--gray-light);
            border-radius: var(--border-radius);
        }

        /* ===== SIMILAR PROPERTIES SECTION ===== */
        .similar-section {
            background: white;
            border-radius: 12px;
            padding: 2rem;
            box-shadow: var(--box-shadow);
            margin-bottom: 2rem;
        }

        .similar-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 1.5rem;
        }

        .similar-properties-container {
            position: relative;
            overflow: hidden;
        }

        .similar-properties-scroll {
            display: flex;
            gap: 1rem;
            overflow-x: auto;
            scroll-behavior: smooth;
            padding: 1rem 0.5rem;
            scrollbar-width: thin;
            scrollbar-color: var(--primary-color) var(--gray-light);
        }

        .similar-property-card {
            flex: 0 0 280px;
            background: var(--light-color);
            border-radius: var(--border-radius);
            overflow: hidden;
            box-shadow: var(--box-shadow);
            transition: var(--transition);
            cursor: pointer;
        }

        .similar-property-card:hover {
            transform: translateY(-4px);
            box-shadow: var(--box-shadow-hover);
        }

        .similar-property-image {
            width: 100%;
            height: 180px;
            object-fit: cover;
        }

        .similar-property-content {
            padding: 1rem;
        }

        .similar-property-title {
            font-weight: 600;
            color: #1e293b;
            margin-bottom: 0.5rem;
            font-size: 0.95rem;
            display: -webkit-box;
            -webkit-line-clamp: 2;
            -webkit-box-orient: vertical;
            overflow: hidden;
        }

        .similar-property-location {
            color: var(--gray-color);
            font-size: 0.875rem;
            margin-bottom: 0.5rem;
            display: -webkit-box;
            -webkit-line-clamp: 1;
            -webkit-box-orient: vertical;
            overflow: hidden;
        }

        .similar-property-price {
            color: var(--primary-color);
            font-weight: 600;
            margin-bottom: 0.75rem;
        }

        .scroll-arrows {
            position: absolute;
            top: 50%;
            transform: translateY(-50%);
            width: 40px;
            height: 40px;
            background: white;
            border: none;
            border-radius: 50%;
            box-shadow: var(--box-shadow);
            display: flex;
            align-items: center;
            justify-content: center;
            color: var(--primary-color);
            cursor: pointer;
            z-index: 10;
            opacity: 0;
            transition: var(--transition);
        }

        .similar-properties-container:hover .scroll-arrows {
            opacity: 1;
        }

        .scroll-left {
            left: -20px;
        }

        .scroll-right {
            right: -20px;
        }

        .loading-more {
            text-align: center;
            padding: 2rem;
            color: var(--gray-color);
        }

        /* ===== UTILITIES ===== */
        .property-id {
            color: var(--gray-color);
            font-size: 0.875rem;
        }

        .property-status {
            padding: 0.25rem 0.75rem;
            border-radius: 20px;
            font-size: 0.75rem;
            font-weight: 500;
            text-transform: uppercase;
        }

        .status-pending { background: #fef3c7; color: #92400e; }
        .status-active { background: #d1fae5; color: #065f46; }
        .status-sold { background: #fee2e2; color: #991b1b; }
        .status-rented { background: #dbeafe; color: #1e40af; }

        .empty-state {
            text-align: center;
            padding: 3rem;
            color: var(--gray-color);
        }

        .empty-state i {
            font-size: 4rem;
            margin-bottom: 1rem;
        }

        /* ===== RESPONSIVE ===== */
        @media (max-width: 768px) {
            .property-header {
                padding: 1rem;
            }

            .property-title-section h1 {
                font-size: 1.5rem;
            }

            .price-main {
                font-size: 1.5rem;
            }

            .action-buttons {
                flex-direction: column;
            }

            .btn-contact {
                width: 100%;
            }

            .detail-grid {
                grid-template-columns: 1fr;
            }

            .similar-property-card {
                flex: 0 0 260px;
            }

            .scroll-arrows {
                display: none;
            }

            .main-image {
                height: 300px;
            }
        }
    </style>
</head>
<body>
<!-- Navigation -->
<nav class="navbar navbar-expand-lg navbar-dark navbar-custom">
    <div class="container">
        <a class="navbar-brand fw-bold" href="/">
            <i class="fas fa-home me-2"></i>RealEstate Pro
        </a>
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
            <span class="navbar-toggler-icon"></span>
        </button>
        <div class="collapse navbar-collapse" id="navbarNav">
            <ul class="navbar-nav ms-auto">
                <li class="nav-item">
                    <a class="nav-link" href="/">
                        <i class="fas fa-home me-1"></i> Trang chủ
                    </a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="/properties">
                        <i class="fas fa-search me-1"></i> Tìm kiếm
                    </a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="/post-property">
                        <i class="fas fa-plus-circle me-1"></i> Đăng tin
                    </a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="/my-properties">
                        <i class="fas fa-list-ul me-1"></i> Tin của tôi
                    </a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="/profile">
                        <i class="fas fa-user-circle me-1"></i> Tài khoản
                    </a>
                </li>
            </ul>
            <div class="d-flex align-items-center ms-3">
                <div class="text-white me-3">
                    Xin chào, <span id="user-name" class="fw-bold">Khách</span>
                </div>
                <button id="btn-logout" class="btn btn-outline-light btn-sm d-none">
                    <i class="fas fa-sign-out-alt me-1"></i> Đăng xuất
                </button>
                <button id="btn-login" class="btn btn-outline-light btn-sm">
                    <i class="fas fa-sign-in-alt me-1"></i> Đăng nhập
                </button>
            </div>
        </div>
    </div>
</nav>

<!-- Loading Overlay -->
<div id="loading-overlay" class="loading-overlay" style="display: none;">
    <div class="text-center">
        <div class="spinner-border text-primary" style="width: 3rem; height: 3rem;" role="status">
            <span class="visually-hidden">Đang tải...</span>
        </div>
        <p class="mt-3">Đang tải thông tin bất động sản...</p>
    </div>
</div>

<!-- Main Content -->
<div class="main-container">
    <!-- Property Header -->
    <div class="property-header">
        <!-- Loading skeleton -->
        <div id="property-skeleton">
            <div class="property-title-section">
                <div class="placeholder-glow">
                    <h1 class="placeholder col-8"></h1>
                    <div class="property-location placeholder col-6"></div>
                </div>
            </div>
            <div class="property-badges">
                <span class="badge placeholder bg-secondary col-2"></span>
                <span class="badge placeholder bg-secondary col-3"></span>
                <span class="badge placeholder bg-secondary col-2"></span>
            </div>
            <div class="row">
                <div class="col-lg-8">
                    <div class="gallery-container">
                        <div class="main-image placeholder" style="height: 400px;"></div>
                        <div class="thumbnail-container mt-3">
                            <div class="thumbnail placeholder col-2" style="height: 60px;"></div>
                            <div class="thumbnail placeholder col-2" style="height: 60px;"></div>
                            <div class="thumbnail placeholder col-2" style="height: 60px;"></div>
                        </div>
                    </div>
                    <div class="details-section mt-4">
                        <h3 class="section-title placeholder col-4"></h3>
                        <div class="detail-grid">
                            <div class="detail-item placeholder"></div>
                            <div class="detail-item placeholder"></div>
                            <div class="detail-item placeholder"></div>
                            <div class="detail-item placeholder"></div>
                        </div>
                    </div>
                </div>
                <div class="col-lg-4">
                    <div class="price-section placeholder" style="height: 200px;"></div>
                    <div class="contact-card mt-4 placeholder" style="height: 300px;"></div>
                </div>
            </div>
        </div>

        <!-- Actual content (hidden initially) -->
        <div id="property-content" style="display: none;">
            <div class="property-title-section">
                <h1 id="property-title">Đang tải...</h1>
                <div class="property-location">
                    <i class="fas fa-map-marker-alt"></i>
                    <span id="property-full-address">Đang tải...</span>
                </div>
                <div class="d-flex justify-content-between align-items-center mt-2">
                    <div class="property-id">
                        Mã tin: <span id="property-id">-</span>
                    </div>
                    <div class="property-status" id="property-status-badge">
                        <span id="property-status">-</span>
                    </div>
                </div>
            </div>

            <div class="property-badges" id="property-badges">
                <!-- Badges sẽ được điền bởi JS -->
            </div>

            <div class="row">
                <div class="col-lg-8">
                    <!-- Image Gallery -->
                    <div class="gallery-container">
                        <div class="position-relative">
                            <img id="main-image" src="" alt="Ảnh chính" class="main-image">
                            <div class="image-counter" id="image-counter">
                                0/0
                            </div>
                        </div>
                        <div class="thumbnail-container" id="thumbnail-container">
                            <!-- Thumbnails sẽ được điền bởi JS -->
                        </div>
                    </div>

                    <!-- Details Section -->
                    <div class="details-section">
                        <h3 class="section-title">Thông tin chi tiết</h3>

                        <div class="detail-grid" id="property-details">
                            <!-- Chi tiết sẽ được điền bởi JS -->
                        </div>

                        <h3 class="section-title mt-4">Mô tả</h3>
                        <div class="description-content" id="property-description">
                            Đang tải mô tả...
                        </div>
                    </div>
                </div>

                <div class="col-lg-4">
                    <!-- Price & Actions -->
                    <div class="price-section">
                        <div class="price-main" id="property-price">Đang tải...</div>
                        <div class="price-per-m2" id="price-per-m2"></div>

                        <div class="action-buttons" id="action-buttons">
                            <!-- Nút sẽ được điền bởi JS -->
                        </div>
                    </div>

                    <!-- Contact Info -->
                    <div class="contact-card">
                        <div class="text-center">
                            <div class="contact-avatar" id="contact-avatar">
                                <!-- Ký tự đầu của tên liên hệ -->
                            </div>
                            <div class="contact-info">
                                <h5 id="contact-name">Đang tải...</h5>
                                <div class="contact-item">
                                    <i class="fas fa-phone"></i>
                                    <span id="contact-phone">Đang tải...</span>
                                </div>
                                <div class="contact-item">
                                    <i class="fas fa-envelope"></i>
                                    <span id="contact-email">Đang tải...</span>
                                </div>
                                <div class="contact-item">
                                    <i class="fas fa-clock"></i>
                                    <span id="contact-hours">Liên hệ từ 8:00 - 21:00</span>
                                </div>
                            </div>
                            <div class="contact-note" id="contact-note">
                                <i class="fas fa-info-circle me-1"></i>
                                Thông tin liên hệ chỉ hiển thị cho người đã đăng nhập
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- Similar Properties Section -->
    <div class="similar-section" id="similar-section" style="display: none;">
        <div class="similar-header">
            <h3 class="section-title mb-0">Bất động sản tương tự</h3>
            <span class="text-muted" id="similar-count">0 bất động sản</span>
        </div>

        <div class="similar-properties-container">
            <button class="scroll-arrows scroll-left" id="scroll-left">
                <i class="fas fa-chevron-left"></i>
            </button>

            <div class="similar-properties-scroll" id="similar-properties-scroll">
                <!-- Bất động sản tương tự sẽ được tải ở đây -->
            </div>

            <button class="scroll-arrows scroll-right" id="scroll-right">
                <i class="fas fa-chevron-right"></i>
            </button>
        </div>

        <div class="text-center mt-4">
            <button class="btn btn-outline-primary" id="btn-view-more-similar">
                <i class="fas fa-search me-2"></i>Xem thêm bất động sản
            </button>
        </div>
    </div>
</div>

<!-- Modal for showing property images -->
<div class="modal fade" id="imageModal" tabindex="-1">
    <div class="modal-dialog modal-xl">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title">Ảnh bất động sản</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
            </div>
            <div class="modal-body">
                <div id="carouselModal" class="carousel slide">
                    <div class="carousel-inner" id="carousel-inner">
                        <!-- Carousel items sẽ được điền bởi JS -->
                    </div>
                    <button class="carousel-control-prev" type="button" data-bs-target="#carouselModal" data-bs-slide="prev">
                        <span class="carousel-control-prev-icon" aria-hidden="true"></span>
                        <span class="visually-hidden">Previous</span>
                    </button>
                    <button class="carousel-control-next" type="button" data-bs-target="#carouselModal" data-bs-slide="next">
                        <span class="carousel-control-next-icon" aria-hidden="true"></span>
                        <span class="visually-hidden">Next</span>
                    </button>
                </div>
            </div>
        </div>
    </div>
</div>

<!-- Toast Container -->
<div id="toast-container" class="position-fixed top-0 end-0 p-3" style="z-index: 9999"></div>

<!-- API Configuration -->
<script>
    const CONFIG = {
        API_BASE_URL: 'http://localhost:8080/api',
        DEFAULT_IMAGE: 'https://via.placeholder.com/800x400?text=No+Image',
        ITEMS_PER_PAGE: 10
    };
</script>

<!-- JavaScript Libraries -->
<script src="https://cdnjs.cloudflare.com/ajax/libs/jquery/3.7.0/jquery.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
<script src="https://cdnjs.cloudflare.com/ajax/libs/lightbox2/2.11.4/js/lightbox.min.js"></script>

<!-- Property Detail JavaScript -->
<script>
    $(document).ready(function () {
        // Global variables
        let currentPropertyId = null;
        let isLoggedIn = false;
        let isFavorite = false;
        let currentProperty = null;
        let currentImages = [];
        let currentImageIndex = 0;
        let similarProperties = [];
        let isLoading = false;

        // ============================================
        // INITIALIZATION
        // ============================================
        function init() {
            checkLoginStatus();
            loadPropertyFromURL();
            setupEventListeners();
            updateUserInfo();
        }

        // ============================================
        // AUTHENTICATION FUNCTIONS
        // ============================================
        function checkLoginStatus() {
            const token = localStorage.getItem('accessToken');
            isLoggedIn = !!token;

            // Update UI based on login status
            if (isLoggedIn) {
                $('#user-name').text(localStorage.getItem('userName') || 'Người dùng');
                $('#btn-login').addClass('d-none');
                $('#btn-logout').removeClass('d-none');
            } else {
                $('#user-name').text('Khách');
                $('#btn-login').removeClass('d-none');
                $('#btn-logout').addClass('d-none');
            }
        }

        function updateUserInfo() {
            if (!isLoggedIn) return;

            const token = localStorage.getItem('accessToken');
            $.ajax({
                url: `${CONFIG.API_BASE_URL}/users/getMyInfo`,
                method: 'GET',
                headers: { 'Authorization': `Bearer ${token}` },
                success: function(response) {
                    if (response.code === 1000 && response.result) {
                        localStorage.setItem('userName', response.result.name || 'Người dùng');
                        localStorage.setItem('userId', response.result.id || '');
                        $('#user-name').text(response.result.name);
                    }
                },
                error: function() {
                    // Ignore errors
                }
            });
        }

        // ============================================
        // PROPERTY LOADING FUNCTIONS
        // ============================================
        function loadPropertyFromURL() {
            // Get property ID from URL
            const pathParts = window.location.pathname.split('/');
            currentPropertyId = pathParts[pathParts.length - 1];

            if (!currentPropertyId || isNaN(parseInt(currentPropertyId))) {
                showError('ID bất động sản không hợp lệ');
                return;
            }

            loadPropertyDetail(currentPropertyId);
        }

        function loadPropertyDetail(propertyId) {
            showLoading();

            $.ajax({
                url: `${CONFIG.API_BASE_URL}/properties/get/${propertyId}`,
                method: 'GET',
                success: function(response) {
                    hideLoading();

                    // Handle different response formats
                    const property = response.result || response;

                    if (!property || !property.id) {
                        showError('Không tìm thấy thông tin bất động sản');
                        return;
                    }

                    currentProperty = property;
                    renderPropertyDetail(property);
                    checkFavoriteStatus(property.id);
                    loadSimilarProperties(property);

                },
                error: function(xhr) {
                    hideLoading();
                    showError('Không thể tải thông tin bất động sản', xhr);
                }
            });
        }

        function renderPropertyDetail(property) {
            // Hide skeleton, show content
            $('#property-skeleton').hide();
            $('#property-content').show();

            // Basic information
            $('#property-title').text(property.title || 'Không có tiêu đề');
            $('#property-id').text(property.id || '-');

            // Address
            const address = formatAddress(property);
            $('#property-full-address').text(address);

            // Price
            const price = formatPrice(property.price);
            $('#property-price').text(price);

            // Price per m2
            if (property.price && property.area && property.area > 0) {
                const perM2 = (property.price / property.area).toLocaleString('vi-VN');
                $('#price-per-m2').text(`Giá: ${perM2} VNĐ/m²`);
            }

            // Status badge
            updateStatusBadge(property.status || property.statusName);

            // Badges
            renderBadges(property);

            // Images
            renderImages(property.imageUrls || []);

            // Details grid
            renderDetailsGrid(property);

            // Description
            renderDescription(property.description);

            // Contact info
            renderContactInfo(property);

            // Action buttons
            renderActionButtons();
        }

        function formatAddress(property) {
            const parts = [];

            if (property.address) parts.push(property.address);
            if (property.ward) parts.push(property.ward);
            if (property.district) parts.push(property.district);
            if (property.city) parts.push(property.city);
            if (property.province && property.province !== property.city) parts.push(property.province);

            return parts.length > 0 ? parts.join(', ') : 'Địa chỉ đang cập nhật';
        }

        function formatPrice(price) {
            if (!price && price !== 0) return 'Thỏa thuận';

            if (price >= 1000000000) {
                const billions = price / 1000000000;
                return billions % 1 === 0 ?
                    `${billions} tỷ VNĐ` :
                    `${billions.toFixed(2).replace('.00', '')} tỷ VNĐ`;
            } else if (price >= 1000000) {
                const millions = price / 1000000;
                return millions % 1 === 0 ?
                    `${millions} triệu VNĐ` :
                    `${millions.toFixed(2).replace('.00', '')} triệu VNĐ`;
            } else {
                return price.toLocaleString('vi-VN') + ' VNĐ';
            }
        }

        function updateStatusBadge(status) {
            const badge = $('#property-status-badge');
            const text = $('#property-status');

            badge.removeClass('status-pending status-active status-sold status-rented');

            switch(status?.toLowerCase()) {
                case 'pending':
                case 'chờ duyệt':
                    badge.addClass('status-pending');
                    text.text('Chờ duyệt');
                    break;
                case 'active':
                case 'đang hiển thị':
                    badge.addClass('status-active');
                    text.text('Đang hiển thị');
                    break;
                case 'sold':
                case 'đã bán':
                    badge.addClass('status-sold');
                    text.text('Đã bán');
                    break;
                case 'rented':
                case 'đã cho thuê':
                    badge.addClass('status-rented');
                    text.text('Đã cho thuê');
                    break;
                default:
                    text.text(status || 'Không xác định');
            }
        }

        function renderBadges(property) {
            const badges = $('#property-badges');
            badges.empty();

            // Type badge
            if (property.typeName) {
                badges.append(`
                    <span class="badge bg-primary">${property.typeName}</span>
                `);
            }

            // Category badge
            if (property.categoryName) {
                badges.append(`
                    <span class="badge bg-success">${property.categoryName}</span>
                `);
            }

            // Premium badge for high price properties
            if (property.price >= 5000000000) { // 5 tỷ
                badges.append(`
                    <span class="badge bg-warning">
                        <i class="fas fa-crown me-1"></i>Cao cấp
                    </span>
                `);
            }

            // New badge (less than 7 days)
            if (property.createdDate) {
                const createdDate = new Date(property.createdDate);
                const now = new Date();
                const diffDays = Math.floor((now - createdDate) / (1000 * 60 * 60 * 24));

                if (diffDays < 7) {
                    badges.append(`
                        <span class="badge bg-danger">Mới</span>
                    `);
                }
            }
        }

        function renderImages(imageUrls) {
            currentImages = imageUrls.length > 0 ? imageUrls : [CONFIG.DEFAULT_IMAGE];
            currentImageIndex = 0;

            const mainImage = $('#main-image');
            const thumbnailContainer = $('#thumbnail-container');
            const imageCounter = $('#image-counter');

            // Set main image
            mainImage.attr('src', currentImages[0]);
            mainImage.attr('alt', 'Property main image');

            // Update counter
            imageCounter.text(`1/${currentImages.length}`);

            // Clear thumbnails
            thumbnailContainer.empty();

            // Create thumbnails
            currentImages.forEach((url, index) => {
                const thumbnail = $(`
                    <img src="${url}"
                         class="thumbnail \${index === 0 ? 'active' : ''}"
                         alt="Thumbnail ${index + 1}"
                         data-index="${index}">
                `);

                thumbnail.on('click', function() {
                    const newIndex = $(this).data('index');
                    changeImage(newIndex);
                });

                thumbnailContainer.append(thumbnail);
            });

            // Setup lightbox for main image
            mainImage.on('click', function() {
                showImageModal();
            });
        }

        function changeImage(index) {
            if (index < 0 || index >= currentImages.length) return;

            currentImageIndex = index;
            $('#main-image').attr('src', currentImages[index]);
            $('#image-counter').text(`${index + 1}/${currentImages.length}`);

            // Update active thumbnail
            $('.thumbnail').removeClass('active');
            $(`.thumbnail[data-index="${index}"]`).addClass('active');
        }

        function showImageModal() {
            const carouselInner = $('#carousel-inner');
            carouselInner.empty();

            currentImages.forEach((url, index) => {
                const activeClass = index === currentImageIndex ? 'active' : '';
                carouselInner.append(`
                    <div class="carousel-item ${activeClass}">
                        <img src="${url}" class="d-block w-100" alt="Property image ${index + 1}">
                    </div>
                `);
            });

            $('#imageModal').modal('show');
        }

        function renderDetailsGrid(property) {
            const detailsGrid = $('#property-details');
            detailsGrid.empty();

            const details = [
                { icon: 'fas fa-ruler-combined', label: 'Diện tích', value: property.area ? `${property.area} m²` : 'N/A' },
                { icon: 'fas fa-bed', label: 'Phòng ngủ', value: property.room || property.bedroom ? `${property.room || property.bedroom} phòng` : 'N/A' },
                { icon: 'fas fa-bath', label: 'Phòng tắm', value: property.bathroom ? `${property.bathroom} phòng` : 'N/A' },
                { icon: 'fas fa-building', label: 'Số tầng', value: property.floorCount ? `${property.floorCount} tầng` : 'N/A' },
                { icon: 'fas fa-compass', label: 'Hướng nhà', value: property.direction || 'N/A' },
                { icon: 'fas fa-road', label: 'Mặt tiền', value: property.frontWidth ? `${property.frontWidth} m` : 'N/A' },
                { icon: 'fas fa-arrows-alt-h', label: 'Đường vào', value: property.roadWidth ? `${property.roadWidth} m` : 'N/A' },
                { icon: 'fas fa-couch', label: 'Nội thất', value: property.furniture ? getFurnitureLabel(property.furniture) : 'N/A' }
            ];

            details.forEach(detail => {
                detailsGrid.append(`
                    <div class="detail-item">
                        <div class="detail-icon">
                            <i class="${detail.icon}"></i>
                        </div>
                        <div class="detail-content">
                            <h6>${detail.label}</h6>
                            <p>${detail.value}</p>
                        </div>
                    </div>
                `);
            });
        }

        function getFurnitureLabel(furniture) {
            const labels = {
                'basic': 'Cơ bản',
                'medium': 'Khá đầy đủ',
                'full': 'Đầy đủ',
                'luxury': 'Cao cấp'
            };
            return labels[furniture.toLowerCase()] || furniture;
        }

        function renderDescription(description) {
            const descElement = $('#property-description');

            if (!description || description.trim() === '') {
                descElement.html('<p class="text-muted fst-italic">Chưa có mô tả chi tiết</p>');
                return;
            }

            // Clean and format description
            let cleanDesc = description
                .replace(/<br\s*\/?>/gi, '\n')
                .replace(/<[^>]*>/g, '')
                .trim();

            // Format as paragraphs
            const paragraphs = cleanDesc.split('\n\n').filter(p => p.trim());

            if (paragraphs.length === 0) {
                descElement.text(cleanDesc);
            } else {
                descElement.html(paragraphs.map(p => `<p>${p}</p>`).join(''));
            }
        }

        function renderContactInfo(property) {
            const contactAvatar = $('#contact-avatar');
            const contactName = $('#contact-name');
            const contactPhone = $('#contact-phone');
            const contactEmail = $('#contact-email');
            const contactNote = $('#contact-note');

            // Get contact info from property
            const name = property.contactName || property.user?.name || 'Người đăng';
            const phone = property.contactPhone || property.user?.phone || 'Đang cập nhật';
            const email = property.contactEmail || property.user?.email || 'Đang cập nhật';

            // Set avatar with first letter
            contactAvatar.text(name.charAt(0).toUpperCase());

            // Show/hide based on login status
            if (isLoggedIn) {
                contactName.text(name);
                contactPhone.text(phone);
                contactEmail.text(email);
                contactNote.hide();
            } else {
                contactName.text(name);
                contactPhone.text('Đăng nhập để xem');
                contactEmail.text('Đăng nhập để xem');
                contactNote.show();
            }
        }

        function renderActionButtons() {
            const actionButtons = $('#action-buttons');

            if (isLoggedIn) {
                actionButtons.html(`
                    <button class="btn btn-primary btn-contact" id="btn-contact">
                        <i class="fas fa-phone-alt me-1"></i>Liên hệ ngay
                    </button>
                    <button class="btn-favorite ${isFavorite ? 'active' : ''}" id="btn-favorite">
                        <i class="fas fa-heart"></i>
                    </button>
                `);

                // Bind events
                $('#btn-contact').on('click', showContactModal);
                $('#btn-favorite').on('click', toggleFavorite);

            } else {
                actionButtons.html(`
                    <button class="btn btn-primary btn-contact" id="btn-login-to-contact">
                        <i class="fas fa-sign-in-alt me-1"></i>Đăng nhập để liên hệ
                    </button>
                    <button class="btn-favorite" disabled>
                        <i class="fas fa-heart"></i>
                    </button>
                `);

                $('#btn-login-to-contact').on('click', redirectToLogin);
            }
        }

        // ============================================
        // FAVORITE FUNCTIONS
        // ============================================
        function checkFavoriteStatus(propertyId) {
            if (!isLoggedIn) {
                isFavorite = false;
                return;
            }

            const token = localStorage.getItem('accessToken');

            $.ajax({
                url: `${CONFIG.API_BASE_URL}/favorites/check/${propertyId}`,
                method: 'GET',
                headers: { 'Authorization': `Bearer ${token}` },
                success: function(response) {
                    isFavorite = response.result || false;

                    // Update favorite button
                    const favoriteBtn = $('#btn-favorite');
                    if (favoriteBtn.length) {
                        favoriteBtn.toggleClass('active', isFavorite);
                    }
                },
                error: function() {
                    // Ignore errors
                }
            });
        }

        function toggleFavorite() {
            if (!isLoggedIn) {
                showToast('Vui lòng đăng nhập để thêm vào yêu thích', 'warning');
                return;
            }

            const token = localStorage.getItem('accessToken');
            const $btn = $('#btn-favorite');

            if (isFavorite) {
                // Remove from favorites
                $.ajax({
                    url: `${CONFIG.API_BASE_URL}/favorites/remove/${currentPropertyId}`,
                    method: 'DELETE',
                    headers: { 'Authorization': `Bearer ${token}` },
                    success: function() {
                        isFavorite = false;
                        $btn.removeClass('active');
                        showToast('Đã bỏ khỏi danh sách yêu thích', 'success');
                    },
                    error: function() {
                        showToast('Có lỗi xảy ra', 'error');
                    }
                });
            } else {
                // Add to favorites
                $.ajax({
                    url: `${CONFIG.API_BASE_URL}/favorites/add`,
                    method: 'POST',
                    headers: {
                        'Authorization': `Bearer ${token}`,
                        'Content-Type': 'application/json'
                    },
                    data: JSON.stringify({ propertyId: currentPropertyId }),
                    success: function() {
                        isFavorite = true;
                        $btn.addClass('active');
                        showToast('Đã thêm vào danh sách yêu thích', 'success');
                    },
                    error: function() {
                        showToast('Có lỗi xảy ra', 'error');
                    }
                });
            }
        }

        // ============================================
        // CONTACT FUNCTIONS
        // ============================================
        function redirectToLogin() {
            const currentUrl = encodeURIComponent(window.location.href);
            window.location.href = `/login?redirect=${currentUrl}`;
        }

        function showContactModal() {
            if (!currentProperty) return;

            const name = currentProperty.contactName || currentProperty.user?.name || 'Người đăng';
            const phone = currentProperty.contactPhone || currentProperty.user?.phone || 'Không có';
            const email = currentProperty.contactEmail || currentProperty.user?.email || 'Không có';

            Swal.fire({
                title: 'Liên hệ với người đăng',
                html: `
                    <div class="text-start">
                        <p><strong>Người liên hệ:</strong> ${name}</p>
                        <p><strong>Số điện thoại:</strong> ${phone}</p>
                        <p><strong>Email:</strong> ${email}</p>
                        <hr>
                        <div class="alert alert-info">
                            <small>
                                <i class="fas fa-info-circle me-1"></i>
                                Vui lòng liên hệ trong giờ hành chính (8:00 - 21:00)
                            </small>
                        </div>
                    </div>
                `,
                icon: 'info',
                showCancelButton: true,
                confirmButtonText: 'Gọi điện',
                cancelButtonText: 'Đóng',
                showDenyButton: true,
                denyButtonText: 'Gửi email',
                width: 500
            }).then((result) => {
                if (result.isConfirmed) {
                    window.location.href = `tel:${phone}`;
                } else if (result.isDenied) {
                    window.location.href = `mailto:${email}?subject=Hỏi về bất động sản ${currentProperty.title}`;
                }
            });
        }

        // ============================================
        // SIMILAR PROPERTIES FUNCTIONS
        // ============================================
        function loadSimilarProperties(currentProperty) {
            // Show loading for similar properties
            $('#similar-section').show();
            $('#similar-properties-scroll').html('<div class="loading-more"><div class="spinner-border spinner-border-sm text-primary me-2"></div>Đang tải bất động sản tương tự...</div>');

            // Build filter based on current property
            const filter = {
                city: currentProperty.city,
                district: currentProperty.district,
                typeId: currentProperty.typeId,
                categoryId: currentProperty.categoryId,
                priceMin: currentProperty.price * 0.7,
                priceMax: currentProperty.price * 1.3,
                excludeId: currentProperty.id,
                limit: 10
            };

            $.ajax({
                url: `${CONFIG.API_BASE_URL}/properties/filter`,
                method: 'POST',
                contentType: 'application/json',
                data: JSON.stringify(filter),
                success: function(response) {
                    similarProperties = response.result || response || [];
                    renderSimilarProperties();
                },
                error: function() {
                    $('#similar-properties-scroll').html('<div class="empty-state"><p>Không thể tải bất động sản tương tự</p></div>');
                }
            });
        }

        function renderSimilarProperties() {
            const container = $('#similar-properties-scroll');
            const count = $('#similar-count');

            if (similarProperties.length === 0) {
                container.html('<div class="empty-state"><p>Không có bất động sản tương tự</p></div>');
                count.text('0 bất động sản');
                return;
            }

            count.text(`${similarProperties.length} bất động sản`);
            container.empty();

            similarProperties.forEach(property => {
                const price = formatPrice(property.price);
                const address = formatAddress(property);
                const imageUrl = property.imageUrls?.[0] || CONFIG.DEFAULT_IMAGE;

                const card = $(`
                    <div class="similar-property-card" data-id="${property.id}">
                        <img src="${imageUrl}" alt="${property.title}" class="similar-property-image">
                        <div class="similar-property-content">
                            <div class="similar-property-title">${property.title}</div>
                            <div class="similar-property-location">
                                <i class="fas fa-map-marker-alt me-1"></i>
                                ${address.substring(0, 50)}${address.length > 50 ? '...' : ''}
                            </div>
                            <div class="similar-property-price">${price}</div>
                            <div class="d-flex justify-content-between">
                                <small><i class="fas fa-ruler-combined me-1"></i>${property.area || 0}m²</small>
                                <small><i class="fas fa-bed me-1"></i>${property.room || 0} PN</small>
                                <small><i class="fas fa-bath me-1"></i>${property.bathroom || 0} PT</small>
                            </div>
                        </div>
                    </div>
                `);

                card.on('click', function() {
                    window.location.href = `/property/${property.id}`;
                });

                container.append(card);
            });

            // Setup scroll arrows
            setupScrollArrows();
        }

        function setupScrollArrows() {
            const container = $('#similar-properties-scroll')[0];
            const scrollLeftBtn = $('#scroll-left');
            const scrollRightBtn = $('#scroll-right');

            scrollLeftBtn.on('click', () => {
                container.scrollBy({ left: -300, behavior: 'smooth' });
            });

            scrollRightBtn.on('click', () => {
                container.scrollBy({ left: 300, behavior: 'smooth' });
            });

            // Update arrow visibility on scroll
            container.addEventListener('scroll', () => {
                const scrollLeft = container.scrollLeft;
                const scrollWidth = container.scrollWidth;
                const clientWidth = container.clientWidth;

                scrollLeftBtn.css('opacity', scrollLeft > 10 ? '1' : '0');
                scrollRightBtn.css('opacity', scrollLeft + clientWidth < scrollWidth - 10 ? '1' : '0');
            });

            // Initial check
            setTimeout(() => {
                scrollLeftBtn.css('opacity', '0');
                scrollRightBtn.css('opacity', container.scrollWidth > container.clientWidth ? '1' : '0');
            }, 500);
        }

        // ============================================
        // EVENT LISTENERS
        // ============================================
        function setupEventListeners() {
            // Login/Logout buttons
            $('#btn-login').on('click', () => {
                window.location.href = '/login';
            });

            $('#btn-logout').on('click', () => {
                localStorage.removeItem('accessToken');
                localStorage.removeItem('userName');
                localStorage.removeItem('userId');
                localStorage.removeItem('userRoles');
                window.location.href = '/';
            });

            // View more similar properties
            $('#btn-view-more-similar').on('click', () => {
                if (currentProperty?.city) {
                    window.location.href = `/properties?city=${encodeURIComponent(currentProperty.city)}`;
                } else {
                    window.location.href = '/properties';
                }
            });

            // Keyboard navigation
            $(document).on('keydown', (e) => {
                // Left/Right arrows for image navigation
                if (e.key === 'ArrowLeft') {
                    changeImage(currentImageIndex - 1);
                } else if (e.key === 'ArrowRight') {
                    changeImage(currentImageIndex + 1);
                }
            });

            // Share button (if added later)
            $(document).on('click', '.btn-share', function() {
                if (navigator.share) {
                    navigator.share({
                        title: currentProperty.title,
                        text: `Xem bất động sản: ${currentProperty.title}`,
                        url: window.location.href
                    });
                } else {
                    // Fallback: copy to clipboard
                    navigator.clipboard.writeText(window.location.href);
                    showToast('Đã sao chép liên kết vào clipboard', 'success');
                }
            });
        }

        // ============================================
        // UTILITY FUNCTIONS
        // ============================================
        function showLoading() {
            $('#loading-overlay').show();
        }

        function hideLoading() {
            $('#loading-overlay').hide();
        }

        function showToast(message, type = 'info') {
            let toastContainer = $('#toast-container');
            if (toastContainer.length === 0) {
                $('body').append('<div id="toast-container" class="position-fixed top-0 end-0 p-3" style="z-index: 9999"></div>');
                toastContainer = $('#toast-container');
            }

            const bgClassMap = {
                'success': 'bg-success',
                'error': 'bg-danger',
                'warning': 'bg-warning',
                'info': 'bg-info'
            };
            const bgClass = bgClassMap[type] || 'bg-info';

            const toastHtml = `
                <div class="toast align-items-center text-white ${bgClass} border-0" role="alert">
                    <div class="d-flex">
                        <div class="toast-body">${message}</div>
                        <button type="button" class="btn-close btn-close-white me-2 m-auto" data-bs-dismiss="toast"></button>
                    </div>
                </div>
            `;

            const $toast = $(toastHtml);
            toastContainer.append($toast);

            const toast = new bootstrap.Toast($toast[0], {
                autohide: true,
                delay: 3000
            });
            toast.show();

            $toast.on('hidden.bs.toast', function() {
                $(this).remove();
            });
        }

        function showError(message, xhr = null) {
            console.error('Error:', message, xhr);

            let errorMessage = message;
            if (xhr && xhr.responseJSON && xhr.responseJSON.message) {
                errorMessage = xhr.responseJSON.message;
            }

            Swal.fire({
                icon: 'error',
                title: 'Lỗi',
                text: errorMessage,
                confirmButtonText: 'Trở về trang chủ',
                allowOutsideClick: false
            }).then(() => {
                window.location.href = '/';
            });
        }

        // ============================================
        // INITIALIZE
        // ============================================
        init();
    });
</script>
</body>
</html>