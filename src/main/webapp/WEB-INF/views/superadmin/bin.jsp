<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <title>Thùng rác - Quản lý Bất động sản</title>
    <%@ include file="layout/head.jsp" %>
    <style>
        :root {
            --primary-blue: #1a73e8;
            --hover-bg: #f8f9fa;
            --border-color: #dadce0;
            --text-primary: #202124;
            --text-secondary: #5f6368;
            --danger-red: #d93025;
            --success-green: #1e8e3e;
        }

        body {
            background: #f8f9fa;
        }

        .material-card {
            background: white;
            border: 1px solid var(--border-color);
            border-radius: 8px;
            transition: box-shadow 0.2s cubic-bezier(0.4, 0, 0.2, 1);
        }

        .material-card:hover {
            box-shadow: 0 1px 3px rgba(60, 64, 67, 0.3), 0 4px 8px rgba(60, 64, 67, 0.15);
        }

        .toolbar {
            display: flex;
            align-items: center;
            justify-content: space-between;
            padding: 16px 24px;
            background: white;
            border-bottom: 1px solid var(--border-color);
            margin-bottom: 0;
        }

        .btn-material {
            border: 1px solid var(--border-color);
            border-radius: 4px;
            padding: 8px 16px;
            font-size: 14px;
            font-weight: 500;
            background: white;
            color: var(--text-primary);
            transition: all 0.2s;
            cursor: pointer;
        }

        .btn-material:hover {
            background: var(--hover-bg);
            box-shadow: 0 1px 2px rgba(60, 64, 67, 0.3);
        }

        .btn-material.primary {
            background: var(--primary-blue);
            color: white;
            border-color: var(--primary-blue);
        }

        .btn-material.primary:hover {
            background: #1557b0;
            box-shadow: 0 1px 3px rgba(26, 115, 232, 0.5);
        }

        .btn-material.danger {
            color: var(--danger-red);
            border-color: var(--danger-red);
        }

        .btn-material.danger:hover {
            background: #fce8e6;
        }

        .btn-material.success {
            color: var(--success-green);
            border-color: var(--success-green);
        }

        .btn-material.success:hover {
            background: #e6f4ea;
        }

        .btn-material:disabled {
            opacity: 0.4;
            cursor: not-allowed;
        }

        .table-material {
            width: 100%;
            border-collapse: collapse;
        }

        .table-material thead th {
            padding: 16px;
            text-align: left;
            font-size: 12px;
            font-weight: 500;
            color: var(--text-secondary);
            text-transform: uppercase;
            letter-spacing: 0.5px;
            border-bottom: 1px solid var(--border-color);
            background: #fafafa;
        }

        .table-material tbody td {
            padding: 16px;
            border-bottom: 1px solid var(--border-color);
            font-size: 14px;
            color: var(--text-primary);
            vertical-align: middle;
        }

        .table-material tbody tr:hover {
            background: var(--hover-bg);
        }

        .property-info {
            display: flex;
            align-items: center;
            gap: 12px;
        }

        .property-info img {
            width: 64px;
            height: 64px;
            border-radius: 4px;
            object-fit: cover;
            transition: transform 0.2s;
        }

        .property-info img:hover {
            transform: scale(1.05);
        }

        .property-title {
            font-weight: 500;
            color: var(--text-primary);
            margin-bottom: 4px;
        }

        .property-id {
            font-size: 12px;
            color: var(--text-secondary);
        }

        .chip {
            display: inline-flex;
            align-items: center;
            padding: 4px 12px;
            border-radius: 16px;
            font-size: 12px;
            font-weight: 500;
            background: #e8f0fe;
            color: var(--primary-blue);
        }

        .chip.warning {
            background: #fef7e0;
            color: #f9ab00;
        }

        .chip.success {
            background: #e6f4ea;
            color: var(--success-green);
        }

        .chip.primary {
            background: #e8f0fe;
            color: var(--primary-blue);
        }

        .btn-icon {
            width: 36px;
            height: 36px;
            border: none;
            border-radius: 50%;
            background: transparent;
            color: var(--text-secondary);
            display: inline-flex;
            align-items: center;
            justify-content: center;
            cursor: pointer;
            transition: all 0.2s;
            margin: 0 2px;
        }

        .btn-icon:hover {
            background: var(--hover-bg);
        }

        .btn-icon.primary:hover {
            background: #e8f0fe;
            color: var(--primary-blue);
        }

        .btn-icon.success:hover {
            background: #e6f4ea;
            color: var(--success-green);
        }

        .btn-icon.danger:hover {
            background: #fce8e6;
            color: var(--danger-red);
        }

        .checkbox-material {
            width: 18px;
            height: 18px;
            cursor: pointer;
            accent-color: var(--primary-blue);
        }

        .empty-state {
            text-align: center;
            padding: 80px 24px;
        }

        .empty-state-icon {
            font-size: 64px;
            color: var(--text-secondary);
            opacity: 0.5;
        }

        .info-text {
            font-size: 13px;
            color: var(--text-secondary);
        }

        .page-header {
            padding: 24px;
            background: white;
            margin-bottom: 24px;
            border-radius: 8px;
        }

        .page-title {
            font-size: 22px;
            font-weight: 400;
            color: var(--text-primary);
            margin: 0;
        }

        /* Styles cho modal xem chi tiết */
        .info-item {
            display: flex;
            align-items: center;
            gap: 12px;
            padding: 12px;
            background: #f8f9fa;
            border-radius: 8px;
        }

        .info-item i {
            font-size: 24px;
        }

        .detail-row {
            display: flex;
            justify-content: space-between;
            padding: 8px 0;
            border-bottom: 1px solid #eee;
        }

        .detail-row:last-child {
            border-bottom: none;
        }

        .detail-label {
            font-weight: 500;
            color: var(--text-secondary);
        }

        .detail-value {
            font-weight: 600;
            color: var(--text-primary);
        }

        .property-description {
            max-height: 150px;
            overflow: hidden;
            transition: max-height 0.3s ease;
        }

        .property-description.expanded {
            max-height: none;
        }
    </style>
</head>

<body>
<%@ include file="layout/header.jsp" %>

<main id="main" class="main">
    <div class="container-fluid">
        <!-- Page Header -->
        <div class="page-header">
            <h1 class="page-title">
                <i class="bi bi-trash3 me-2"></i>Thùng rác
            </h1>
        </div>

        <!-- Main Content -->
        <div class="material-card">
            <!-- Toolbar -->
            <div class="toolbar">
                <div class="d-flex align-items-center gap-3">
                    <input type="checkbox" class="checkbox-material" id="selectAllCheckbox">
                    <span class="info-text">
                        <span id="selectedCount">0</span> mục đã chọn
                    </span>

                    <button class="btn-material success" id="btnRestoreSelected" disabled>
                        <i class="bi bi-arrow-counterclockwise me-2"></i>Khôi phục
                    </button>

                    <button class="btn-material danger" id="btnDeleteSelected" disabled>
                        <i class="bi bi-trash3 me-2"></i>Xóa vĩnh viễn
                    </button>
                </div>

                <div class="d-flex align-items-center gap-2">
                    <button class="btn-material" onclick="loadDeletedProperties()">
                        <i class="bi bi-arrow-clockwise"></i>
                    </button>
                </div>
            </div>

            <!-- Table -->
            <div class="table-responsive">
                <table class="table-material">
                    <thead>
                    <tr>
                        <th style="width: 48px;"></th>
                        <th>Thông tin</th>
                        <th>Danh mục</th>
                        <th>Địa chỉ</th>
                        <th>Giá</th>
                        <th>Người xóa</th>
                        <th>Ngày xóa</th>
                        <th>Trạng thái</th>
                        <th style="width: 150px; text-align: center;">Thao tác</th>
                    </tr>
                    </thead>
                    <tbody id="deletedItemsTable">
                    </tbody>
                </table>
            </div>

            <!-- Empty State -->
            <div id="emptyState" class="empty-state" style="display: none;">
                <i class="bi bi-inbox empty-state-icon"></i>
                <h5 class="mt-3 mb-2" style="color: var(--text-primary);">Thùng rác trống</h5>
                <p class="info-text">Không có mục nào đã xóa</p>
            </div>

            <!-- Pagination -->
            <div class="d-flex justify-content-between align-items-center p-3 border-top" id="paginationSection">
                <span class="info-text" id="paginationInfo">Hiển thị 0-0 của 0 mục</span>
                <div class="d-flex gap-1">
                    <button class="btn-icon" disabled>
                        <i class="bi bi-chevron-left"></i>
                    </button>
                    <button class="btn-icon" disabled>
                        <i class="bi bi-chevron-right"></i>
                    </button>
                </div>
            </div>
        </div>
    </div>
</main>

<!-- Modal Xem Chi Tiết (Copy từ properties.jsp) -->
<div class="modal fade" id="viewPropertyModal" tabindex="-1">
    <div class="modal-dialog modal-fullscreen modal-dialog-centered modal-dialog-scrollable">
        <div class="modal-content border-0 shadow-lg">
            <div class="modal-header bg-white border-bottom py-3">
                <h5 class="modal-title fw-semibold text-dark">
                    <i class="bi bi-house-door me-2 text-primary"></i>Chi tiết Bất động sản
                </h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
            </div>

            <div class="modal-body p-4 bg-light">
                <div class="row g-4">
                    <!-- Column 1 - Images -->
                    <div class="col-lg-4">
                        <div class="card border-0 shadow-sm mb-3">
                            <div id="propertyCarousel" class="carousel slide">
                                <div class="carousel-indicators"></div>
                                <div class="carousel-inner rounded"></div>
                                <button class="carousel-control-prev" type="button" data-bs-target="#propertyCarousel" data-bs-slide="prev">
                                    <span class="carousel-control-prev-icon bg-dark rounded-circle p-3"></span>
                                </button>
                                <button class="carousel-control-next" type="button" data-bs-target="#propertyCarousel" data-bs-slide="next">
                                    <span class="carousel-control-next-icon bg-dark rounded-circle p-3"></span>
                                </button>
                            </div>
                        </div>

                        <div class="mb-4">
                            <h6 class="fw-bold mb-3 text-secondary text-uppercase small">
                                <i class="bi bi-list-check me-2 text-primary"></i>Thông tin cơ bản
                            </h6>
                            <div class="property-details-container bg-white rounded p-3 shadow-sm"></div>
                        </div>
                    </div>

                    <!-- Column 2 - Info -->
                    <div class="col-lg-4">
                        <div class="card border-0 shadow-sm mb-3">
                            <div class="card-body p-4">
                                <h4 class="property-title fw-bold mb-3 text-dark"></h4>
                                <h3 class="property-price text-danger fw-bold mb-3"></h3>
                                <div class="d-flex flex-wrap gap-2 property-badges"></div>
                            </div>
                        </div>

                        <div class="card border-0 shadow-sm mb-3">
                            <div class="card-body p-4">
                                <h6 class="fw-semibold mb-3 text-dark">
                                    <i class="bi bi-info-circle me-2 text-primary"></i>Thông tin chi tiết
                                </h6>
                                <div class="row g-3 property-quick-info"></div>
                            </div>
                        </div>
                    </div>

                    <!-- Column 3 - Description -->
                    <div class="col-lg-4">
                        <div class="card border-0 shadow-sm">
                            <div class="card-body p-4">
                                <h6 class="fw-semibold mb-3 text-dark">
                                    <i class="bi bi-card-text me-2 text-primary"></i>Mô tả chi tiết
                                </h6>
                                <div class="property-description-wrapper">
                                    <p class="text-muted property-description collapsed mb-2 lh-lg" id="propertyDescription"></p>
                                    <button type="button" class="btn btn-link p-0 text-primary fw-semibold" id="toggleDescriptionBtn" style="display: none;">
                                        <i class="bi bi-chevron-down me-1"></i>Xem thêm
                                    </button>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <div class="modal-footer bg-white border-top">
                <button type="button" class="btn btn-secondary px-4" data-bs-dismiss="modal">
                    <i class="bi bi-x-circle me-1"></i>Đóng
                </button>
            </div>
        </div>
    </div>
</div>

<!-- Modal Xem Ảnh To -->
<div class="modal fade" id="imagePreviewModal" tabindex="-1">
    <div class="modal-dialog modal-dialog-centered modal-xl">
        <div class="modal-content border-0 shadow-lg">
            <div class="modal-body p-0">
                <img id="previewImage" src="" alt="Preview" class="w-100 rounded-3">
            </div>
        </div>
    </div>
</div>

<%@ include file="layout/footer.jsp" %>

<a href="#" class="back-to-top d-flex align-items-center justify-content-center">
    <i class="bi bi-arrow-up-short"></i>
</a>

<%@ include file="layout/script.jsp" %>
<script src="../../../superadmin/assets/js/bin.js"></script>

<script>
    // Toggle mô tả
    document.addEventListener('DOMContentLoaded', function () {
        const description = document.getElementById('propertyDescription');
        const toggleBtn = document.getElementById('toggleDescriptionBtn');

        function checkOverflow() {
            if (description.scrollHeight > description.clientHeight) {
                toggleBtn.style.display = 'inline-block';
            } else {
                toggleBtn.style.display = 'none';
            }
        }

        document.getElementById('viewPropertyModal').addEventListener('shown.bs.modal', checkOverflow);

        toggleBtn.addEventListener('click', function () {
            const isExpanded = description.classList.contains('expanded');
            if (isExpanded) {
                description.classList.remove('expanded');
                description.classList.add('collapsed');
                toggleBtn.innerHTML = '<i class="bi bi-chevron-down me-1"></i>Xem thêm';
            } else {
                description.classList.remove('collapsed');
                description.classList.add('expanded');
                toggleBtn.innerHTML = '<i class="bi bi-chevron-up me-1"></i>Thu gọn';
            }
        });
    });
</script>
</body>
</html>