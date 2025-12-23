<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Đăng tin bất động sản</title>

    <!-- Bootstrap 5 CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Bootstrap Icons -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.0/font/bootstrap-icons.css">
    <!-- Font Awesome -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <!-- TinyMCE -->
    <script src="https://cdn.tiny.cloud/1/hkj1tz7j7archo1szax8i4b8ytugnr2hkqq77kd3zp3z6w0j/tinymce/7/tinymce.min.js" referrerpolicy="origin"></script>

    <!-- Custom CSS -->
    <link rel="stylesheet" href="../../../user/assets/css/post_property.css">
</head>
<body>
<!-- Navigation -->
<nav class="navbar navbar-expand-lg navbar-dark navbar-custom">
    <div class="container">
        <a class="navbar-brand fw-bold" href="/">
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
                    <a class="nav-link active" href="/customer/post">
                        <i class="fas fa-plus-circle me-1"></i> Đăng tin
                    </a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="/customer/my-properties">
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
    <div class="row">
        <!-- Left Sidebar - Stats -->
        <div class="col-lg-3 mb-4">
            <div class="card-custom mb-4">
                <div class="card-body">
                    <h6 class="card-title fw-bold mb-3 text-secondary">
                        <i class="fas fa-chart-bar me-2"></i>Thống kê tin đăng
                    </h6>
                    <div class="row g-3">
                        <div class="col-6">
                            <div class="stat-card">
                                <div class="stat-icon">
                                    <i class="fas fa-check-circle text-success"></i>
                                </div>
                                <div class="stat-number" id="stat-active">0</div>
                                <div class="stat-label">Đang hiển thị</div>
                            </div>
                        </div>
                        <div class="col-6">
                            <div class="stat-card">
                                <div class="stat-icon">
                                    <i class="fas fa-clock text-warning"></i>
                                </div>
                                <div class="stat-number" id="stat-pending">0</div>
                                <div class="stat-label">Chờ duyệt</div>
                            </div>
                        </div>
                        <div class="col-6">
                            <div class="stat-card">
                                <div class="stat-icon">
                                    <i class="fas fa-times-circle text-danger"></i>
                                </div>
                                <div class="stat-number" id="stat-rejected">0</div>
                                <div class="stat-label">Từ chối</div>
                            </div>
                        </div>
                        <div class="col-6">
                            <div class="stat-card">
                                <div class="stat-icon">
                                    <i class="fas fa-chart-line text-primary"></i>
                                </div>
                                <div class="stat-number" id="stat-total">0</div>
                                <div class="stat-label">Tổng tin</div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <div class="card-custom">
                <div class="card-body">
                    <h6 class="card-title fw-bold mb-3 text-secondary">
                        <i class="fas fa-lightbulb me-2"></i>Hướng dẫn nhanh
                    </h6>
                    <ul class="list-unstyled mb-0">
                        <li class="mb-2">
                            <i class="fas fa-check-circle text-success me-2"></i>
                            <small>Điền đầy đủ thông tin</small>
                        </li>
                        <li class="mb-2">
                            <i class="fas fa-check-circle text-success me-2"></i>
                            <small>Chụp ảnh rõ nét, đủ ánh sáng</small>
                        </li>
                        <li class="mb-2">
                            <i class="fas fa-check-circle text-success me-2"></i>
                            <small>Đặt giá cả hợp lý</small>
                        </li>
                        <li class="mb-2">
                            <i class="fas fa-check-circle text-success me-2"></i>
                            <small>Kiểm tra kỹ trước khi đăng</small>
                        </li>
                        <li>
                            <i class="fas fa-check-circle text-success me-2"></i>
                            <small>Tin sẽ được duyệt trong 24h</small>
                        </li>
                    </ul>
                </div>
            </div>
        </div>

        <!-- Main Form Area -->
        <div class="col-lg-9">
            <div class="card-custom">
                <div class="card-header-custom">
                    <h3 class="mb-0">
                        <i class="fas fa-plus-circle me-2"></i>Đăng tin bất động sản mới
                    </h3>
                    <p class="mb-0 mt-2 opacity-75">Nhập thông tin chi tiết về bất động sản của bạn</p>
                </div>

                <div class="card-body p-4">
                    <!-- Progress Steps -->
                    <div class="step-progress">
                        <div class="step-item active" id="step1-indicator">
                            <div class="step-circle">1</div>
                            <div class="step-label">Thông tin cơ bản</div>
                        </div>
                        <div class="step-item" id="step2-indicator">
                            <div class="step-circle">2</div>
                            <div class="step-label">Chi tiết BĐS</div>
                        </div>
                        <div class="step-item" id="step3-indicator">
                            <div class="step-circle">3</div>
                            <div class="step-label">Hình ảnh</div>
                        </div>
                        <div class="step-item" id="step4-indicator">
                            <div class="step-circle">4</div>
                            <div class="step-label">Xác nhận</div>
                        </div>
                    </div>

                    <form id="propertyForm" enctype="multipart/form-data" novalidate>
                        <!-- Step 1: Basic Information -->
                        <div class="form-section" id="step1-content">
                            <h5 class="form-section-title">
                                <i class="fas fa-info-circle me-2"></i>Thông tin cơ bản
                            </h5>

                            <div class="row">
                                <div class="col-md-8 mb-3">
                                    <label for="add-title" class="form-label required-label">
                                        <i class="fas fa-heading me-1"></i>Tiêu đề tin đăng
                                    </label>
                                    <input type="text" class="form-control form-control-lg"
                                           id="add-title" placeholder="VD: Bán nhà mặt tiền đường Nguyễn Văn Linh" required>
                                    <div class="form-text">Tiêu đề hấp dẫn sẽ thu hút nhiều người xem hơn</div>
                                </div>

                                <div class="col-md-4 mb-3">
                                    <label class="form-label">AI hỗ trợ</label>
                                    <button type="button" class="ai-suggestion-btn w-100" id="btnAiSuggestTitle">
                                        <i class="fas fa-magic"></i> Gợi ý tiêu đề
                                    </button>
                                </div>
                            </div>

                            <div class="row">
                                <div class="col-md-6 mb-3">
                                    <label for="add-property-type" class="form-label required-label">
                                        <i class="fas fa-tag me-1"></i>Loại hình
                                    </label>
                                    <select class="form-select" id="add-property-type" required>
                                        <option value="">Chọn loại hình</option>
                                    </select>
                                </div>

                                <div class="col-md-6 mb-3">
                                    <label for="add-category" class="form-label required-label">
                                        <i class="fas fa-layer-group me-1"></i>Danh mục
                                    </label>
                                    <select class="form-select" id="add-category" required>
                                        <option value="">Chọn danh mục</option>
                                    </select>
                                </div>
                            </div>

                            <div class="row">
                                <div class="col-md-6 mb-3">
                                    <label for="add-price" class="form-label required-label">
                                        <i class="fas fa-money-bill-wave me-1"></i>Giá (VNĐ)
                                    </label>
                                    <input type="number" class="form-control" id="add-price"
                                           placeholder="VD: 5000000000" min="0" required>
                                    <div class="price-calculator">
                                        <small class="text-muted">Giá hiển thị:</small>
                                        <div class="price-preview" id="price-preview"></div>
                                    </div>
                                </div>

                                <div class="col-md-6 mb-3">
                                    <label for="add-area" class="form-label required-label">
                                        <i class="fas fa-ruler-combined me-1"></i>Diện tích (m²)
                                    </label>
                                    <input type="number" class="form-control" id="add-area"
                                           step="0.1" placeholder="VD: 100" min="0" required>
                                    <div class="price-calculator">
                                        <small class="text-muted">Giá trên m²:</small>
                                        <div class="price-preview" id="pricePerM2Display"></div>
                                    </div>
                                </div>
                            </div>

                            <div class="row">
                                <div class="col-md-4 mb-3">
                                    <label for="add-room" class="form-label">
                                        <i class="fas fa-bed me-1"></i>Số phòng ngủ
                                    </label>
                                    <input type="number" class="form-control" id="add-room"
                                           min="0" placeholder="0">
                                </div>

                                <div class="col-md-4 mb-3">
                                    <label for="add-bathroom" class="form-label">
                                        <i class="fas fa-bath me-1"></i>Số phòng tắm
                                    </label>
                                    <input type="number" class="form-control" id="add-bathroom"
                                           min="0" placeholder="0">
                                </div>

                                <div class="col-md-4 mb-3">
                                    <label for="add-direction" class="form-label">
                                        <i class="fas fa-compass me-1"></i>Hướng nhà
                                    </label>
                                    <select class="form-select" id="add-direction">
                                        <option value="">Chọn hướng</option>
                                        <option value="Đông">Đông</option>
                                        <option value="Tây">Tây</option>
                                        <option value="Nam">Nam</option>
                                        <option value="Bắc">Bắc</option>
                                        <option value="Đông Bắc">Đông Bắc</option>
                                        <option value="Tây Bắc">Tây Bắc</option>
                                        <option value="Đông Nam">Đông Nam</option>
                                        <option value="Tây Nam">Tây Nam</option>
                                    </select>
                                </div>
                            </div>

                            <div class="text-end mt-4">
                                <button type="button" class="btn-custom-primary" onclick="nextStep(2)">
                                    Tiếp theo <i class="fas fa-arrow-right ms-2"></i>
                                </button>
                            </div>
                        </div>

                        <!-- Step 2: Property Details -->
                        <div class="form-section" id="step2-content" style="display: none;">
                            <h5 class="form-section-title">
                                <i class="fas fa-home me-2"></i>Chi tiết bất động sản
                            </h5>

                            <div class="mb-4">
                                <label for="add-description" class="form-label required-label">
                                    <i class="fas fa-align-left me-1"></i>Mô tả chi tiết
                                </label>
                                <textarea class="form-control" id="add-description" rows="6"
                                          placeholder="Mô tả chi tiết về bất động sản..."></textarea>
                                <div class="d-flex justify-content-between align-items-center mt-2">
                                    <div class="form-text">
                                        Mô tả càng chi tiết càng thu hút người xem
                                    </div>
                                    <button type="button" class="btn btn-sm ai-suggestion-btn" id="btnAiSuggestDesc">
                                        <i class="fas fa-magic me-1"></i> AI viết mô tả
                                    </button>
                                </div>
                            </div>

                            <div class="row">
                                <div class="col-md-4 mb-3">
                                    <label for="add-city" class="form-label required-label">
                                        <i class="fas fa-city me-1"></i>Tỉnh/Thành phố
                                    </label>
                                    <select class="form-select" id="add-city" required>
                                        <option value="">Chọn tỉnh/thành phố</option>
                                    </select>
                                </div>

                                <div class="col-md-4 mb-3">
                                    <label for="add-district" class="form-label required-label">
                                        <i class="fas fa-map-marker-alt me-1"></i>Quận/Huyện
                                    </label>
                                    <select class="form-select" id="add-district" disabled required>
                                        <option value="">Chọn quận/huyện</option>
                                    </select>
                                </div>

                                <div class="col-md-4 mb-3">
                                    <label for="add-address" class="form-label required-label">
                                        <i class="fas fa-map-pin me-1"></i>Địa chỉ cụ thể
                                    </label>
                                    <input type="text" class="form-control" id="add-address"
                                           placeholder="Số nhà, đường, phường..." required>
                                </div>
                            </div>

                            <div class="row">
                                <div class="col-md-4 mb-3">
                                    <label for="add-floor" class="form-label">
                                        <i class="fas fa-building me-1"></i>Số tầng
                                    </label>
                                    <input type="number" class="form-control" id="add-floor" min="0" placeholder="0">
                                </div>

                                <div class="col-md-4 mb-3">
                                    <label for="add-balcony-direction" class="form-label">
                                        <i class="fas fa-vector-square me-1"></i>Hướng ban công
                                    </label>
                                    <select class="form-select" id="add-balcony-direction">
                                        <option value="">Chọn hướng</option>
                                        <option value="Đông">Đông</option>
                                        <option value="Tây">Tây</option>
                                        <option value="Nam">Nam</option>
                                        <option value="Bắc">Bắc</option>
                                    </select>
                                </div>

                                <div class="col-md-4 mb-3">
                                    <label for="add-front-width" class="form-label">
                                        <i class="fas fa-road me-1"></i>Mặt tiền (m)
                                    </label>
                                    <input type="number" class="form-control" id="add-front-width"
                                           step="0.1" min="0" placeholder="0">
                                </div>
                            </div>

                            <div class="row">
                                <div class="col-md-4 mb-3">
                                    <label for="add-road-width" class="form-label">
                                        <i class="fas fa-route me-1"></i>Đường vào (m)
                                    </label>
                                    <input type="number" class="form-control" id="add-road-width"
                                           step="0.1" min="0" placeholder="0">
                                </div>

                                <div class="col-md-4 mb-3">
                                    <label for="add-furniture" class="form-label">
                                        <i class="fas fa-couch me-1"></i>Nội thất
                                    </label>
                                    <select class="form-select" id="add-furniture">
                                        <option value="">Chọn mức độ</option>
                                        <option value="FULL">Đầy đủ</option>
                                        <option value="BASIC">Cơ bản</option>
                                        <option value="NONE">Không có</option>
                                    </select>
                                </div>

                                <div class="col-md-4 mb-3">
                                    <label for="add-project" class="form-label">
                                        <i class="fas fa-hard-hat me-1"></i>Dự án
                                    </label>
                                    <select class="form-select" id="add-project">
                                        <option value="">Chọn dự án (nếu có)</option>
                                    </select>
                                </div>
                            </div>

                            <div class="text-end mt-4">
                                <button type="button" class="btn-custom-secondary me-3" onclick="prevStep(1)">
                                    <i class="fas fa-arrow-left me-2"></i> Quay lại
                                </button>
                                <button type="button" class="btn-custom-primary" onclick="nextStep(3)">
                                    Tiếp theo <i class="fas fa-arrow-right ms-2"></i>
                                </button>
                            </div>
                        </div>

                        <!-- Step 3: Images & Contact -->
                        <div class="form-section" id="step3-content" style="display: none;">
                            <h5 class="form-section-title">
                                <i class="fas fa-images me-2"></i>Hình ảnh & Thông tin liên hệ
                            </h5>

                            <!-- Image Upload Section -->
                            <div class="mb-4">
                                <label class="form-label required-label mb-3">
                                    <i class="fas fa-camera me-1"></i>Hình ảnh bất động sản
                                </label>
                                <div class="image-upload-zone" id="imageDropZone">
                                    <i class="fas fa-cloud-upload-alt fa-3x text-primary mb-3"></i>
                                    <h5 class="mb-2">Kéo thả ảnh vào đây</h5>
                                    <p class="text-muted mb-3">hoặc nhấn để chọn từ máy tính</p>
                                    <div class="d-flex justify-content-center gap-3">
                                        <span class="badge bg-light text-dark">
                                            <i class="fas fa-check me-1"></i> JPG, PNG
                                        </span>
                                        <span class="badge bg-light text-dark">
                                            <i class="fas fa-check me-1"></i> Tối đa 5MB
                                        </span>
                                        <span class="badge bg-light text-dark">
                                            <i class="fas fa-check me-1"></i> Tối đa 10 ảnh
                                        </span>
                                    </div>
                                    <input type="file" id="add-images" multiple accept="image/*" style="display: none;">
                                </div>

                                <div id="imagePreview" class="image-preview-container"></div>

                                <div class="d-flex justify-content-between align-items-center mt-3">
                                    <small class="text-muted">
                                        <i class="fas fa-info-circle me-1"></i>
                                        Ảnh đầu tiên sẽ là ảnh đại diện của tin đăng
                                    </small>
                                    <button type="button" class="btn btn-primary" id="btnUploadImages">
                                        <i class="fas fa-cloud-upload-alt me-1"></i> Upload ảnh
                                    </button>
                                </div>
                            </div>

                            <!-- Contact Information -->
                            <div class="mt-5">
                                <h6 class="form-section-title">
                                    <i class="fas fa-address-card me-2"></i>Thông tin liên hệ
                                </h6>

                                <div class="row">
                                    <div class="col-md-4 mb-3">
                                        <label for="add-contact-name" class="form-label required-label">
                                            <i class="fas fa-user me-1"></i>Tên người liên hệ
                                        </label>
                                        <input type="text" class="form-control" id="add-contact-name"
                                               placeholder="Họ và tên" required>
                                    </div>

                                    <div class="col-md-4 mb-3">
                                        <label for="add-contact-phone" class="form-label required-label">
                                            <i class="fas fa-phone me-1"></i>Số điện thoại
                                        </label>
                                        <input type="tel" class="form-control" id="add-contact-phone"
                                               placeholder="0987 654 321" required>
                                    </div>

                                    <div class="col-md-4 mb-3">
                                        <label for="add-contact-email" class="form-label">
                                            <i class="fas fa-envelope me-1"></i>Email
                                        </label>
                                        <input type="email" class="form-control" id="add-contact-email"
                                               placeholder="email@example.com">
                                    </div>
                                </div>

                                <!-- Utilities Prices -->
                                <div class="row">
                                    <div class="col-md-4 mb-3">
                                        <label for="add-electric-price" class="form-label">
                                            <i class="fas fa-bolt me-1"></i>Giá điện (VNĐ/kWh)
                                        </label>
                                        <input type="text" class="form-control" id="add-electric-price"
                                               placeholder="VD: 3,500">
                                    </div>

                                    <div class="col-md-4 mb-3">
                                        <label for="add-water-price" class="form-label">
                                            <i class="fas fa-tint me-1"></i>Giá nước (VNĐ/m³)
                                        </label>
                                        <input type="text" class="form-control" id="add-water-price"
                                               placeholder="VD: 10,000">
                                    </div>

                                    <div class="col-md-4 mb-3">
                                        <label for="add-internet-price" class="form-label">
                                            <i class="fas fa-wifi me-1"></i>Giá Internet (VNĐ/tháng)
                                        </label>
                                        <input type="text" class="form-control" id="add-internet-price"
                                               placeholder="VD: 200,000">
                                    </div>
                                </div>
                            </div>

                            <div class="text-end mt-4">
                                <button type="button" class="btn-custom-secondary me-3" onclick="prevStep(2)">
                                    <i class="fas fa-arrow-left me-2"></i> Quay lại
                                </button>
                                <button type="button" class="btn-custom-primary" onclick="nextStep(4)">
                                    Tiếp theo <i class="fas fa-arrow-right ms-2"></i>
                                </button>
                            </div>
                        </div>

                        <!-- Step 4: Review & Submit -->
                        <div class="form-section" id="step4-content" style="display: none;">
                            <h5 class="form-section-title">
                                <i class="fas fa-clipboard-check me-2"></i>Xem lại & Đăng tin
                            </h5>

                            <div class="alert alert-info d-flex align-items-center">
                                <i class="fas fa-info-circle fa-2x me-3 text-info"></i>
                                <div>
                                    <strong>Lưu ý quan trọng:</strong> Tin đăng của bạn sẽ được kiểm duyệt
                                    trước khi hiển thị công khai. Vui lòng kiểm tra kỹ thông tin trước khi đăng.
                                </div>
                            </div>

                            <div class="row">
                                <div class="col-md-6">
                                    <div class="review-card">
                                        <h6 class="fw-bold text-primary mb-3">
                                            <i class="fas fa-info-circle me-2"></i>Thông tin cơ bản
                                        </h6>
                                        <div class="d-flex mb-2">
                                            <div class="review-label">Tiêu đề:</div>
                                            <div class="review-value" id="review-title"></div>
                                        </div>
                                        <div class="d-flex mb-2">
                                            <div class="review-label">Loại hình:</div>
                                            <div class="review-value" id="review-type"></div>
                                        </div>
                                        <div class="d-flex mb-2">
                                            <div class="review-label">Danh mục:</div>
                                            <div class="review-value" id="review-category"></div>
                                        </div>
                                        <div class="d-flex mb-2">
                                            <div class="review-label">Giá:</div>
                                            <div class="review-value" id="review-price"></div>
                                        </div>
                                        <div class="d-flex">
                                            <div class="review-label">Diện tích:</div>
                                            <div class="review-value" id="review-area"></div>
                                        </div>
                                    </div>
                                </div>

                                <div class="col-md-6">
                                    <div class="review-card">
                                        <h6 class="fw-bold text-primary mb-3">
                                            <i class="fas fa-home me-2"></i>Chi tiết BĐS
                                        </h6>
                                        <div class="d-flex mb-2">
                                            <div class="review-label">Địa chỉ:</div>
                                            <div class="review-value" id="review-address"></div>
                                        </div>
                                        <div class="d-flex mb-2">
                                            <div class="review-label">Phòng ngủ:</div>
                                            <div class="review-value" id="review-room"></div>
                                        </div>
                                        <div class="d-flex mb-2">
                                            <div class="review-label">Phòng tắm:</div>
                                            <div class="review-value" id="review-bathroom"></div>
                                        </div>
                                        <div class="d-flex mb-2">
                                            <div class="review-label">Hướng:</div>
                                            <div class="review-value" id="review-direction"></div>
                                        </div>
                                        <div class="d-flex">
                                            <div class="review-label">Số tầng:</div>
                                            <div class="review-value" id="review-floor"></div>
                                        </div>
                                    </div>
                                </div>

                                <div class="col-md-6">
                                    <div class="review-card">
                                        <h6 class="fw-bold text-primary mb-3">
                                            <i class="fas fa-address-card me-2"></i>Liên hệ
                                        </h6>
                                        <div class="d-flex mb-2">
                                            <div class="review-label">Người liên hệ:</div>
                                            <div class="review-value" id="review-contact-name"></div>
                                        </div>
                                        <div class="d-flex mb-2">
                                            <div class="review-label">Điện thoại:</div>
                                            <div class="review-value" id="review-contact-phone"></div>
                                        </div>
                                        <div class="d-flex">
                                            <div class="review-label">Email:</div>
                                            <div class="review-value" id="review-contact-email"></div>
                                        </div>
                                    </div>
                                </div>

                                <div class="col-md-6">
                                    <div class="review-card">
                                        <h6 class="fw-bold text-primary mb-3">
                                            <i class="fas fa-images me-2"></i>Hình ảnh
                                        </h6>
                                        <div id="review-images-count" class="mb-2"></div>
                                        <div id="review-images-preview" class="d-flex flex-wrap gap-2"></div>
                                    </div>
                                </div>
                            </div>

                            <!-- Terms and Conditions -->
                            <div class="mt-4">
                                <div class="form-check">
                                    <input class="form-check-input" type="checkbox" id="confirm-terms" required>
                                    <label class="form-check-label" for="confirm-terms">
                                        Tôi xác nhận thông tin trên là chính xác và đồng ý với
                                        <a href="/terms" target="_blank" class="text-primary">điều khoản sử dụng</a>
                                        của BatDongSan.com
                                    </label>
                                </div>
                            </div>

                            <div class="text-center mt-5">
                                <button type="button" class="btn-custom-secondary me-3" onclick="prevStep(3)">
                                    <i class="fas fa-arrow-left me-2"></i> Quay lại chỉnh sửa
                                </button>
                                <button type="button" class="btn-custom-primary btn-lg" id="btnSubmitProperty">
                                    <i class="fas fa-paper-plane me-2"></i> Đăng tin ngay
                                </button>
                            </div>
                        </div>
                    </form>
                </div>
            </div>

            <!-- Tips Section -->
            <div class="tip-card mt-4">
                <h6 class="fw-bold mb-3">
                    <i class="fas fa-lightbulb me-2 text-warning"></i>Mẹo đăng tin hiệu quả
                </h6>
                <div class="row">
                    <div class="col-md-6 mb-2">
                        <i class="fas fa-camera text-primary me-2"></i>
                        <span class="small">Chụp ảnh rõ nét, đủ ánh sáng</span>
                    </div>
                    <div class="col-md-6 mb-2">
                        <i class="fas fa-align-left text-primary me-2"></i>
                        <span class="small">Mô tả chi tiết, trung thực</span>
                    </div>
                    <div class="col-md-6 mb-2">
                        <i class="fas fa-money-bill-wave text-primary me-2"></i>
                        <span class="small">Đặt giá cả hợp lý theo thị trường</span>
                    </div>
                    <div class="col-md-6 mb-2">
                        <i class="fas fa-phone text-primary me-2"></i>
                        <span class="small">Cung cấp thông tin liên hệ chính xác</span>
                    </div>
                    <div class="col-md-6">
                        <i class="fas fa-clock text-primary me-2"></i>
                        <span class="small">Tin đăng sẽ được duyệt trong vòng 24h</span>
                    </div>
                    <div class="col-md-6">
                        <i class="fas fa-star text-primary me-2"></i>
                        <span class="small">Tin VIP sẽ được ưu tiên hiển thị</span>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>

<!-- AI Suggestion Modal -->
<div class="modal fade" id="aiSuggestionModal" tabindex="-1">
    <div class="modal-dialog modal-lg">
        <div class="modal-content">
            <div class="modal-header bg-gradient-primary text-white">
                <h5 class="modal-title">
                    <i class="fas fa-magic me-2"></i>AI Gợi ý từ thông tin của bạn
                </h5>
                <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
            </div>
            <div class="modal-body">
                <div id="aiLoading" class="text-center py-5">
                    <div class="spinner-border text-primary" style="width: 3rem; height: 3rem;" role="status">
                        <span class="visually-hidden">Đang xử lý...</span>
                    </div>
                    <p class="mt-3 fs-5">AI đang phân tích và tạo gợi ý cho bạn...</p>
                </div>

                <div id="aiError" style="display: none;" class="text-center py-5">
                    <i class="fas fa-exclamation-triangle text-danger fa-4x mb-3"></i>
                    <h5 class="mb-3" id="aiErrorMessage"></h5>
                    <button class="btn btn-primary" onclick="AiSuggestion.handleGenerateSuggestions()">
                        <i class="fas fa-redo me-2"></i> Thử lại
                    </button>
                </div>

                <div id="aiSuggestions" style="display: none;">
                    <div class="row" id="suggestionCards">
                        <!-- AI suggestions will be inserted here -->
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>

<!-- JavaScript Libraries -->
<script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>

<!-- Custom JavaScript -->
<script src="../../../user/assets/js/post-property.js"></script>
</body>
</html>