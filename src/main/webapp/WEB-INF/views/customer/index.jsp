<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>RealEstate Pro - Hệ thống quản lý bất động sản thông minh</title>

    <!-- CSS Libraries -->
    <link href="https://cdnjs.cloudflare.com/ajax/libs/bootstrap/5.3.0/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/leaflet/1.9.4/leaflet.css" rel="stylesheet">
    <link rel="stylesheet" href="https://unpkg.com/leaflet.markercluster@1.5.3/dist/MarkerCluster.css" />
    <link rel="stylesheet" href="https://unpkg.com/leaflet.markercluster@1.5.3/dist/MarkerCluster.Default.css" />
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/toastify-js/src/toastify.min.css">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/sweetalert2@11/dist/sweetalert2.min.css">

    <!-- Custom CSS -->
    <link rel="stylesheet" href="../../../user/assets/css/main.css">
</head>
<body>
<!-- Navbar -->
<nav class="navbar navbar-expand-lg navbar-main">
    <div class="container-fluid px-4">
        <a class="navbar-brand" href="/customer/index" id="home-link">
            <i class="fas fa-home"></i>
            <span>RealEstate Pro</span>
        </a>

        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarMain">
            <i class="fas fa-bars"></i>
        </button>

        <div class="collapse navbar-collapse" id="navbarMain">
            <ul class="navbar-nav me-auto mb-2 mb-lg-0">
                <li class="nav-item">
                    <a class="nav-link active" href="#" id="nav-all">
                        <i class="fas fa-building me-1"></i>
                        <span class="nav-text">Tất cả bất động sản</span>
                    </a>
                </li>

                <li class="nav-item" id="nav-admin-container" style="display: none;">
                    <a class="nav-link" href="#" id="nav-admin">
                        <i class="fas fa-shield-alt me-1"></i>
                        <span class="nav-text">Quản trị</span>
                    </a>
                </li>
            </ul>

            <div class="d-flex align-items-center gap-3">
                <div id="auth-buttons">
                    <button class="btn btn-outline-primary btn-sm" id="btn-login">
                        <i class="fas fa-sign-in-alt me-1"></i>
                        <span>Đăng nhập</span>
                    </button>
                </div>
                <div id="user-menu" style="display: none;">
                    <div class="dropdown">
                        <button class="btn btn-light btn-sm dropdown-toggle d-flex align-items-center"
                                type="button" data-bs-toggle="dropdown">
                            <div class="user-avatar me-2" id="user-avatar">
                                <span id="user-initials">U</span>
                            </div>
                            <span id="user-name">Người dùng</span>
                        </button>
                        <ul class="dropdown-menu dropdown-menu-end">
                            <li class="dropdown-header">
                                <strong id="user-fullname">Tên người dùng</strong>
                                <small class="d-block text-muted" id="user-role">Người dùng</small>
                            </li>
                            <li><hr class="dropdown-divider"></li>
                            <li>
                                <a class="dropdown-item" href="#" id="my-profile">
                                    <i class="fas fa-user me-2"></i>
                                    <span>Hồ sơ cá nhân</span>
                                </a>
                            </li>
                            <li>
                                <a class="dropdown-item" href="/customer/my-properties" id="my-properties">
                                    <i class="fas fa-building me-2"></i>
                                    <span>Tin đăng của tôi</span>
                                </a>
                            </li>
                            <li>
                                <a class="dropdown-item" href="/customer/post-property" id="btn-create-post">
                                    <i class="fas fa-plus-circle me-2"></i>
                                    <span>Đăng tin mới</span>
                                </a>
                            </li>
                            <li><hr class="dropdown-divider"></li>
                            <li>
                                <a class="dropdown-item text-danger" href="#" id="btn-logout">
                                    <i class="fas fa-sign-out-alt me-2"></i>
                                    <span>Đăng xuất</span>
                                </a>
                            </li>
                        </ul>
                    </div>
                </div>
            </div>
        </div>
    </div>
</nav>

<!-- Main Container -->
<div class="main-container">
    <!-- Sidebar -->
    <div class="sidebar">

        <!-- Search Section -->
        <div class="search-section">
            <div class="search-box">
                <input type="text"
                       id="global-search"
                       class="search-input"
                       placeholder="Tìm kiếm bất động sản...">
                <button class="search-clear" id="btn-clear-search">
                    <i class="fas fa-times"></i>
                </button>
            </div>
        </div>

        <!-- Filter Controls -->
        <div class="filter-section">
            <div class="filter-header">
                <h6><i class="fas fa-filter me-2"></i>Bộ lọc nâng cao</h6>
                <button class="btn-link" id="btn-reset-filters">
                    <i class="fas fa-redo"></i>
                    <span>Đặt lại</span>
                </button>
            </div>

            <div class="filter-group">
                <label class="filter-label">
                    <i class="fas fa-tags me-2"></i>
                    Loại hình
                </label>
                <div class="filter-chips" id="property-type-filters">
                </div>
            </div>

            <div class="filter-group">
                <label class="filter-label">
                    <i class="fas fa-money-bill-wave me-2"></i>
                    Khoảng giá
                </label>
                <div class="price-range-slider">
                    <input type="range"
                           class="form-range"
                           id="price-range"
                           min="0"
                           max="100000000000"
                           step="1000000000">
                    <div class="price-labels">
                        <span id="price-min">0 đ</span>
                        <span id="price-max">100 tỷ</span>
                        <span id="price-current">Chọn giá</span>
                    </div>
                </div>
            </div>

            <div class="filter-group">
                <label class="filter-label">
                    <i class="fas fa-ruler-combined me-2"></i>
                    Diện tích (m²)
                </label>
                <div class="area-range">
                    <div class="area-inputs">
                        <input type="number"
                               id="area-min"
                               class="form-control"
                               placeholder="Từ"
                               min="0">
                        <span class="area-separator">-</span>
                        <input type="number"
                               id="area-max"
                               class="form-control"
                               placeholder="Đến"
                               min="0">
                    </div>
                </div>
            </div>

            <div class="filter-actions">
                <button class="btn btn-primary w-100" id="btn-apply-filters">
                    <i class="fas fa-check me-2"></i>
                    Áp dụng bộ lọc
                </button>
            </div>
        </div>

        <!-- Properties Display -->
        <div class="properties-display">
            <!-- Premium Properties Section -->
            <div class="properties-section premium-section">
                <div class="section-header">
                    <h4 class="section-title">
                        <i class="fas fa-crown me-2"></i>
                        Bất động sản cao cấp (≥ 20 tỷ)
                    </h4>
                    <div class="section-actions">
                        <button class="btn-arrow" id="btn-prev-premium">
                            <i class="fas fa-chevron-left"></i>
                        </button>
                        <button class="btn-arrow" id="btn-next-premium">
                            <i class="fas fa-chevron-right"></i>
                        </button>
                    </div>
                </div>
                <div class="properties-carousel" id="premium-carousel">
                    <div class="loading-state">
                        <div class="spinner"></div>
                        <p>Đang tải bất động sản cao cấp...</p>
                    </div>
                </div>
            </div>

            <!-- Regular Properties Section -->
            <div class="properties-section regular-section">
                <div class="section-header">
                    <h4 class="section-title">
                        <i class="fas fa-home me-2"></i>
                        Bất động sản thường
                        <small class="section-subtitle">(Sắp xếp theo ngày đăng mới nhất)</small>
                    </h4>
                    <div class="sort-controls">
                        <select class="form-select form-select-sm" id="sort-by">
                            <option value="newest">Mới nhất</option>
                            <option value="price_asc">Giá tăng dần</option>
                            <option value="price_desc">Giá giảm dần</option>
                            <option value="area_asc">Diện tích tăng dần</option>
                            <option value="area_desc">Diện tích giảm dần</option>
                        </select>
                    </div>
                </div>
                <div class="properties-grid" id="regular-grid">
                    <div class="loading-state">
                        <div class="spinner"></div>
                        <p>Đang tải bất động sản thường...</p>
                    </div>
                </div>
                <div class="pagination-container" id="regular-pagination">
                </div>
            </div>
        </div>
    </div>

    <!-- Map Container -->
    <div class="map-container">
        <div id="map"></div>

        <!-- Map Controls -->
        <div class="map-controls">
            <div class="map-control-group">
                <button class="map-control-btn" id="btn-geolocation"
                        data-bs-toggle="tooltip"
                        title="Định vị vị trí của tôi">
                    <i class="fas fa-location-arrow"></i>
                </button>
                <button class="map-control-btn" id="btn-fullscreen"
                        data-bs-toggle="tooltip"
                        title="Chế độ toàn màn hình">
                    <i class="fas fa-expand"></i>
                </button>
            </div>
            <div class="map-control-group">
                <button class="map-control-btn" id="btn-zoom-in"
                        data-bs-toggle="tooltip"
                        title="Phóng to bản đồ">
                    <i class="fas fa-plus"></i>
                </button>
                <button class="map-control-btn" id="btn-zoom-out"
                        data-bs-toggle="tooltip"
                        title="Thu nhỏ bản đồ">
                    <i class="fas fa-minus"></i>
                </button>
            </div>
            <div class="map-control-group">
                <button class="map-control-btn" id="btn-refresh-map"
                        data-bs-toggle="tooltip"
                        title="Làm mới bản đồ">
                    <i class="fas fa-sync-alt"></i>
                </button>
            </div>
        </div>

        <!-- Map Legend -->
        <div class="map-legend">
            <div class="legend-header">
                <h6><i class="fas fa-map-signs me-2"></i>Chú thích</h6>
            </div>
            <div class="legend-items">
                <div class="legend-item">
                    <div class="legend-marker premium"></div>
                    <span class="legend-label">BĐS Cao cấp (≥ 20 tỷ)</span>
                </div>
                <div class="legend-item">
                    <div class="legend-marker regular"></div>
                    <span class="legend-label">BĐS Thường (< 20 tỷ)</span>
                </div>
                <div class="legend-item">
                    <div class="legend-marker pending"></div>
                    <span class="legend-label">Đang chờ duyệt</span>
                </div>
                <div class="legend-item">
                    <div class="legend-marker sold"></div>
                    <span class="legend-label">Đã bán/cho thuê</span>
                </div>
            </div>
        </div>
    </div>
</div>

<!-- Auth Modal -->
<div class="modal fade" id="authModal" tabindex="-1">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content auth-modal">
            <div class="modal-body p-0">
                <div class="auth-container">
                    <div class="auth-tabs">
                        <button class="auth-tab active" data-tab="login">
                            <i class="fas fa-sign-in-alt me-2"></i>
                            Đăng nhập
                        </button>
                        <button class="auth-tab" data-tab="register">
                            <i class="fas fa-user-plus me-2"></i>
                            Đăng ký
                        </button>
                    </div>

                    <div class="auth-forms">
                        <!-- Login Form -->
                        <form id="login-form" class="auth-form active">
                            <div class="auth-form-group">
                                <label for="login-email" class="form-label">Email</label>
                                <div class="input-group">
                                        <span class="input-group-text">
                                            <i class="fas fa-envelope"></i>
                                        </span>
                                    <input type="email"
                                           id="login-email"
                                           class="form-control"
                                           placeholder="Nhập email của bạn"
                                           required>
                                </div>
                            </div>

                            <div class="auth-form-group">
                                <label for="login-password" class="form-label">Mật khẩu</label>
                                <div class="input-group">
                                        <span class="input-group-text">
                                            <i class="fas fa-lock"></i>
                                        </span>
                                    <input type="password"
                                           id="login-password"
                                           class="form-control"
                                           placeholder="Nhập mật khẩu"
                                           required>
                                    <button type="button"
                                            class="btn btn-outline-secondary toggle-password">
                                        <i class="fas fa-eye"></i>
                                    </button>
                                </div>
                            </div>

                            <div class="auth-options">
                                <div class="form-check">
                                    <input type="checkbox"
                                           id="remember-me"
                                           class="form-check-input">
                                    <label for="remember-me" class="form-check-label">
                                        Ghi nhớ đăng nhập
                                    </label>
                                </div>
                                <a href="#" class="auth-link">Quên mật khẩu?</a>
                            </div>

                            <button type="submit"
                                    class="btn btn-primary auth-submit-btn"
                                    id="btn-login-submit">
                                <i class="fas fa-sign-in-alt me-2"></i>
                                Đăng nhập
                            </button>

                            <div class="auth-divider">
                                <span>Hoặc đăng nhập với</span>
                            </div>

                            <div class="auth-social">
                                <button type="button" class="btn btn-outline-primary btn-social">
                                    <i class="fab fa-facebook-f"></i>
                                    Facebook
                                </button>
                                <button type="button" class="btn btn-outline-danger btn-social">
                                    <i class="fab fa-google"></i>
                                    Google
                                </button>
                            </div>
                        </form>

                        <!-- Register Form -->
                        <form id="register-form" class="auth-form">
                            <div class="auth-form-group">
                                <label for="register-name" class="form-label">Họ và tên</label>
                                <div class="input-group">
                                        <span class="input-group-text">
                                            <i class="fas fa-user"></i>
                                        </span>
                                    <input type="text"
                                           id="register-name"
                                           class="form-control"
                                           placeholder="Nhập họ và tên"
                                           required>
                                </div>
                            </div>

                            <div class="auth-form-group">
                                <label for="register-email" class="form-label">Email</label>
                                <div class="input-group">
                                        <span class="input-group-text">
                                            <i class="fas fa-envelope"></i>
                                        </span>
                                    <input type="email"
                                           id="register-email"
                                           class="form-control"
                                           placeholder="Nhập email"
                                           required>
                                </div>
                            </div>

                            <div class="auth-form-group">
                                <label for="register-phone" class="form-label">Số điện thoại</label>
                                <div class="input-group">
                                        <span class="input-group-text">
                                            <i class="fas fa-phone"></i>
                                        </span>
                                    <input type="tel"
                                           id="register-phone"
                                           class="form-control"
                                           placeholder="Nhập số điện thoại"
                                           required>
                                </div>
                            </div>

                            <div class="auth-form-group">
                                <label for="register-password" class="form-label">Mật khẩu</label>
                                <div class="input-group">
                                        <span class="input-group-text">
                                            <i class="fas fa-lock"></i>
                                        </span>
                                    <input type="password"
                                           id="register-password"
                                           class="form-control"
                                           placeholder="Nhập mật khẩu"
                                           required>
                                </div>
                            </div>

                            <div class="auth-form-group">
                                <label for="register-confirm-password" class="form-label">Xác nhận mật khẩu</label>
                                <div class="input-group">
                                        <span class="input-group-text">
                                            <i class="fas fa-lock"></i>
                                        </span>
                                    <input type="password"
                                           id="register-confirm-password"
                                           class="form-control"
                                           placeholder="Nhập lại mật khẩu"
                                           required>
                                </div>
                            </div>

                            <div class="auth-form-group">
                                <div class="form-check">
                                    <input type="checkbox"
                                           id="accept-terms"
                                           class="form-check-input"
                                           required>
                                    <label for="accept-terms" class="form-check-label">
                                        Tôi đồng ý với
                                        <a href="#" class="auth-link">Điều khoản sử dụng</a>
                                        và
                                        <a href="#" class="auth-link">Chính sách bảo mật</a>
                                    </label>
                                </div>
                            </div>

                            <button type="submit"
                                    class="btn btn-primary auth-submit-btn"
                                    id="btn-register-submit">
                                <i class="fas fa-user-plus me-2"></i>
                                Tạo tài khoản
                            </button>
                        </form>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>

<!-- Property Detail Modal -->
<div class="modal fade" id="propertyModal" tabindex="-1">
    <div class="modal-dialog modal-dialog-centered modal-lg">
        <div class="modal-content">
            <!-- Property details will be loaded dynamically -->
        </div>
    </div>
</div>

<!-- Toast Container -->
<div id="toast-container" class="toast-container"></div>

<!-- Scripts Libraries -->
<script src="https://cdnjs.cloudflare.com/ajax/libs/jquery/3.7.0/jquery.min.js"></script>
<script src="https://cdnjs.cloudflare.com/ajax/libs/bootstrap/5.3.0/js/bootstrap.bundle.min.js"></script>
<script src="https://cdnjs.cloudflare.com/ajax/libs/leaflet/1.9.4/leaflet.js"></script>
<script src="https://unpkg.com/leaflet.markercluster@1.5.3/dist/leaflet.markercluster.js"></script>
<script src="https://cdn.jsdelivr.net/npm/toastify-js"></script>
<script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>

<!-- Custom JavaScript Modules -->
<script src="../../../user/assets/js/config.js"></script>
<script src="../../../user/assets/js/api.service.js"></script>
<script src="../../../user/assets/js/auth.module.js"></script>
<script src="../../../user/assets/js/property.module.js"></script>
<script src="../../../user/assets/js/map.module.js"></script>
<script src="../../../user/assets/js/utils.js"></script>
<script src="../../../user/assets/js/main.js"></script>
</body>
</html>