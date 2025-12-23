<%--
  Created by IntelliJ IDEA.
  User: DINH PHUONG
  Date: 10/17/2025
  Time: 8:44 AM
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">

<head>


    <title>Quản lý bất động sản</title>
    <%@ include file="layout/head.jsp" %>
    <link rel="stylesheet" href="../../../superadmin/assets/css/properties.css">
    <!-- =======================================================
    * Template Name: NiceAdmin
    * Template URL: https://bootstrapmade.com/nice-admin-bootstrap-admin-html-template/
    * Updated: Apr 20 2024 with Bootstrap v5.3.3
    * Author: BootstrapMade.com
    * License: https://bootstrapmade.com/license/
    ======================================================== -->
</head>

<body>

<%@ include file="/WEB-INF/views/superadmin/layout/header.jsp" %>

<main id="main" class="main">
    <div class="pagetitle">
        <h1>Quản lý Bất động sản</h1>
        <nav>
            <ol class="breadcrumb">
                <li class="breadcrumb-item"><a href="index.html">Trang chủ</a></li>
                <li class="breadcrumb-item active">Bất động sản</li>
            </ol>
        </nav>
    </div>
    <!-- Statistics Cards -->
    <!-- ===================== FORM 3: PROPERTY LIST WITH FILTER ===================== -->
    <!-- Property List Card View  === đã sửa 31/10/2025-->
    <section class="section">
        <div class="row">
            <!-- Filter Offcanvas (giữ nguyên từ code cũ) -->
            <div class="offcanvas offcanvas-end" tabindex="-1" id="advancedFilterOffcanvas" style="width: 350px;">
                <!-- Header -->
                <div class="offcanvas-header bg-white border-bottom">
                    <h5 class="offcanvas-title fw-semibold text-dark">
                        <i class="bi bi-funnel me-2 text-primary"></i>Bộ lọc
                    </h5>
                    <button type="button" class="btn-close" data-bs-dismiss="offcanvas"></button>
                </div>

                <!-- Body -->
                <div class="offcanvas-body pb-0">
                    <form class="g-3" id="filterForm">
                        <div class="mb-3">
                            <label class="form-label fw-semibold small">Loại BĐS</label>
                            <select class="form-select form-select-sm" id="propertyTypeSelect">
                                <option value="">Tất cả</option>
                            </select>
                        </div>

                        <div class="mb-3">
                            <label class="form-label fw-semibold small">Trạng thái</label>
                            <select id="statusFilter" class="form-select form-select-sm">
                                <option value="">Tất cả</option>
                            </select>
                        </div>

                        <hr class="my-3">

                        <div class="mb-3">
                            <label class="form-label fw-semibold small">Danh mục</label>
                            <select class="form-select form-select-sm" id="propertyCategory">
                                <option value="">Tất cả</option>
                            </select>
                        </div>

                        <div class="mb-3">
                            <label class="form-label fw-semibold small">Dự án</label>
                            <select class="form-select form-select-sm" id="projectSelect">
                                <option value="">Tất cả</option>
                            </select>
                        </div>

                        <hr class="my-3">

                        <div class="mb-3">
                            <label class="form-label fw-semibold small">Tỉnh/Thành phố</label>
                            <select class="form-select form-select-sm" id="citySelect">
                                <option value="">Tất cả</option>
                            </select>
                        </div>

                        <div class="mb-3">
                            <label class="form-label fw-semibold small">Quận/Huyện</label>
                            <select class="form-select form-select-sm" id="districtSelect">
                                <option value="">Tất cả</option>
                            </select>
                        </div>

                        <hr class="my-3">

                        <div class="mb-3">
                            <label class="form-label fw-semibold small">Giá từ (VNĐ)</label>
                            <input type="number" id="priceFrom" class="form-control form-control-sm" placeholder="0">
                        </div>

                        <div class="mb-3">
                            <label class="form-label fw-semibold small">Giá đến (VNĐ)</label>
                            <input type="number" id="priceTo" class="form-control form-control-sm" placeholder="999,999,999,999">
                        </div>

                        <div class="mb-3">
                            <label class="form-label fw-semibold small">Diện tích từ (m²)</label>
                            <input type="number" id="areaFrom" class="form-control form-control-sm" placeholder="0">
                        </div>

                        <div class="mb-3">
                            <label class="form-label fw-semibold small">Diện tích đến (m²)</label>
                            <input type="number" id="areaTo" class="form-control form-control-sm" placeholder="9999">
                        </div>

                        <hr class="my-3">

                        <div class="mb-3">
                            <label class="form-label fw-semibold small">Người tạo</label>
                            <input type="text" id="createdBy" class="form-control form-control-sm" placeholder="Nhập tên người tạo">
                        </div>

                        <div class="mb-4">
                            <label class="form-label fw-semibold small">Tìm kiếm từ khóa</label>
                            <input type="text" class="form-control form-control-sm" id="keyword" placeholder="Nhập từ khóa...">
                        </div>
                    </form>
                </div>

                <!-- Footer -->
                <div class="offcanvas-footer p-3 border-top bg-white sticky-bottom">
                    <div class="d-flex gap-2">
                        <button type="submit" form="filterForm" class="btn btn-primary btn-sm flex-fill fw-semibold" id="btnFilter">
                            <i class="bi bi-search me-1"></i>Lọc
                        </button>
                        <button type="reset" form="filterForm" class="btn btn-outline-secondary btn-sm flex-fill fw-semibold" id="btnDefault">
                            <i class="bi bi-arrow-clockwise me-1"></i>Đặt lại
                        </button>
                    </div>
                </div>
            </div>

            <!-- Property Card Grid -->
            <div class="col-12">
                <div class="card border-0 shadow-sm">
                    <div class="card-body">
                        <!-- Header -->
                        <div class="d-flex flex-wrap justify-content-between align-items-center mb-4">
                            <h5 class="card-title fw-semibold text-dark mb-2 mb-md-0">
                                <i class="bi bi-building me-2 text-primary"></i>Danh sách Bất động sản
                            </h5>
                            <div class="d-flex flex-wrap gap-2">
                                <button type="button" class="btn btn-primary"
                                        data-bs-toggle="modal" data-bs-target="#addPropertyModal">
                                    <i class="bi bi-plus-circle me-1"></i>Tạo tin đăng
                                </button>
                                <button type="button" class="btn btn-outline-primary"
                                        data-bs-toggle="offcanvas" data-bs-target="#advancedFilterOffcanvas">
                                    <i class="bi bi-funnel me-1"></i>Lọc
                                </button>


                            </div>
                        </div>

                        <!-- Items Per Page Control -->
                        <div class="mb-3 d-flex align-items-center justify-content-between">
                            <div>
                                <label for="itemsPerPage" class="form-label mb-0 fw-semibold">Hiển thị:</label>
                                <select id="itemsPerPage" class="form-select form-select-sm" style="width: auto; display: inline-block;">
                                    <option value="10" >10</option>
                                    <option value="20" selected>20</option>
                                    <option value="30">30</option>
                                    <option value="50">50</option>
                                </select>
                            </div>
                            <div id="paginationInfo" class="text-muted small fw-semibold">
                                Hiển thị 0 đến 0 trên tổng số 0 bản ghi
                            </div>
                        </div>

                        <!-- Property Grid -->
                        <div class="property-card-wrapper">
                            <div class="row g-4" id="propertyCardGrid">
                                <!-- Cards will be rendered here -->
                            </div>
                        </div>


                        <!-- Pagination -->
                        <nav class="mt-5">
                            <div class="d-flex justify-content-center gap-2 flex-wrap pagination" id="paginationControls">
                                <!-- Pagination buttons will be rendered here -->
                            </div>
                        </nav>
                    </div>
                </div>
            </div>
        </div>
    </section>
<!--    Bản cũ
<%--    <section class="section">--%>
<%--        <div class="row">--%>
<%--            <!-- Filter Offcanvas -->--%>
<%--            <div class="offcanvas offcanvas-end" tabindex="-1" id="advancedFilterOffcanvas" style="width: 350px;">--%>
<%--                <!-- Header -->--%>
<%--                <div class="offcanvas-header bg-white border-bottom">--%>
<%--                    <h5 class="offcanvas-title fw-semibold text-dark">--%>
<%--                        <i class="bi bi-funnel me-2 text-primary"></i>Bộ lọc--%>
<%--                    </h5>--%>
<%--                    <button type="button" class="btn-close" data-bs-dismiss="offcanvas"></button>--%>
<%--                </div>--%>

<%--                <!-- Body -->--%>
<%--                <div class="offcanvas-body pb-0">--%>
<%--                    <form class="g-3" id="filterForm">--%>
<%--                        <div class="mb-3">--%>
<%--                            <label class="form-label fw-semibold small">Loại BĐS</label>--%>
<%--                            <select class="form-select form-select-sm" id="propertyTypeSelect">--%>
<%--                                <option value="">Tất cả</option>--%>
<%--                            </select>--%>
<%--                        </div>--%>

<%--                        <div class="mb-3">--%>
<%--                            <label class="form-label fw-semibold small">Trạng thái</label>--%>
<%--                            <select id="statusFilter" class="form-select form-select-sm">--%>
<%--                                <option value="">Tất cả</option>--%>
<%--                            </select>--%>
<%--                        </div>--%>

<%--                        <hr class="my-3">--%>

<%--                        <div class="mb-3">--%>
<%--                            <label class="form-label fw-semibold small">Danh mục</label>--%>
<%--                            <select class="form-select form-select-sm" id="propertyCategory">--%>
<%--                                <option value="">Tất cả</option>--%>
<%--                            </select>--%>
<%--                        </div>--%>

<%--                        <div class="mb-3">--%>
<%--                            <label class="form-label fw-semibold small">Dự án</label>--%>
<%--                            <select class="form-select form-select-sm" id="projectSelect">--%>
<%--                                <option value="">Tất cả</option>--%>
<%--                            </select>--%>
<%--                        </div>--%>

<%--                        <hr class="my-3">--%>

<%--                        <div class="mb-3">--%>
<%--                            <label class="form-label fw-semibold small">Tỉnh/Thành phố</label>--%>
<%--                            <select class="form-select form-select-sm" id="citySelect">--%>
<%--                                <option value="">Tất cả</option>--%>
<%--                            </select>--%>
<%--                        </div>--%>

<%--                        <div class="mb-3">--%>
<%--                            <label class="form-label fw-semibold small">Quận/Huyện</label>--%>
<%--                            <select class="form-select form-select-sm" id="districtSelect">--%>
<%--                                <option value="">Tất cả</option>--%>
<%--                            </select>--%>
<%--                        </div>--%>

<%--                        <hr class="my-3">--%>

<%--                        <div class="mb-3">--%>
<%--                            <label class="form-label fw-semibold small">Giá từ (VNĐ)</label>--%>
<%--                            <input type="number" id="priceFrom" class="form-control form-control-sm" placeholder="0">--%>
<%--                        </div>--%>

<%--                        <div class="mb-3">--%>
<%--                            <label class="form-label fw-semibold small">Giá đến (VNĐ)</label>--%>
<%--                            <input type="number" id="priceTo" class="form-control form-control-sm" placeholder="999,999,999,999">--%>
<%--                        </div>--%>

<%--                        <div class="mb-3">--%>
<%--                            <label class="form-label fw-semibold small">Diện tích từ (m²)</label>--%>
<%--                            <input type="number" id="areaFrom" class="form-control form-control-sm" placeholder="0">--%>
<%--                        </div>--%>

<%--                        <div class="mb-3">--%>
<%--                            <label class="form-label fw-semibold small">Diện tích đến (m²)</label>--%>
<%--                            <input type="number" id="areaTo" class="form-control form-control-sm" placeholder="9999">--%>
<%--                        </div>--%>

<%--                        <hr class="my-3">--%>

<%--                        <div class="mb-3">--%>
<%--                            <label class="form-label fw-semibold small">Người tạo</label>--%>
<%--                            <input type="text" id="createdBy" class="form-control form-control-sm" placeholder="Nhập tên người tạo">--%>
<%--                        </div>--%>

<%--                        <div class="mb-4">--%>
<%--                            <label class="form-label fw-semibold small">Tìm kiếm từ khóa</label>--%>
<%--                            <input type="text" class="form-control form-control-sm" id="keyword" placeholder="Nhập từ khóa...">--%>
<%--                        </div>--%>
<%--                    </form>--%>
<%--                </div>--%>

<%--                <!-- Footer -->--%>
<%--                <div class="offcanvas-footer p-3 border-top bg-white sticky-bottom">--%>
<%--                    <div class="d-flex gap-2">--%>
<%--                        <button type="submit" form="filterForm" class="btn btn-primary btn-sm flex-fill fw-semibold" id="btnFilter">--%>
<%--                            <i class="bi bi-search me-1"></i>Lọc--%>
<%--                        </button>--%>
<%--                        <button type="reset" form="filterForm" class="btn btn-outline-secondary btn-sm flex-fill fw-semibold" id="btnDefault">--%>
<%--                            <i class="bi bi-arrow-clockwise me-1"></i>Đặt lại--%>
<%--                        </button>--%>
<%--                    </div>--%>
<%--                </div>--%>
<%--            </div>--%>

<%--            <!-- Property List -->--%>
<%--            <div class="col-12">--%>
<%--                <div class="card border-0 shadow-sm">--%>
<%--                    <div class="card-body">--%>
<%--                        <!-- Header -->--%>
<%--                        <div class="d-flex flex-wrap justify-content-between align-items-center mb-3">--%>
<%--                            <h5 class="card-title fw-semibold text-dark mb-2 mb-md-0">--%>
<%--                                <i class="bi bi-building me-2 text-primary"></i>Danh sách Bất động sản--%>
<%--                            </h5>--%>
<%--                            <div class="d-flex flex-wrap gap-2">--%>
<%--                                <button type="button" class="btn btn-primary"--%>
<%--                                        data-bs-toggle="modal" data-bs-target="#addPropertyModal">--%>
<%--                                    <i class="bi bi-plus-circle me-1"></i>Thêm mới--%>
<%--                                </button>--%>
<%--                                <button type="button" class="btn btn-outline-primary"--%>
<%--                                        data-bs-toggle="offcanvas" data-bs-target="#advancedFilterOffcanvas">--%>
<%--                                    <i class="bi bi-funnel me-1"></i>Lọc--%>
<%--                                </button>--%>
<%--                            </div>--%>
<%--                        </div>--%>

<%--                        <!-- Table -->--%>
<%--                        <div class="table-responsive">--%>
<%--                            <table id="propertyTable"--%>
<%--                                   class="table table-striped table-hover align-middle text-nowrap mb-0">--%>
<%--                                <thead class="table-light text-center">--%>
<%--                                <tr>--%>
<%--                                    <th scope="col" style="min-width: 50px;">#</th>--%>
<%--                                    <th scope="col" style="min-width: 90px;">Ảnh</th>--%>
<%--                                    <th scope="col" style="min-width: 120px;">Loại / DT</th>--%>
<%--                                    <th scope="col" style="min-width: 250px;">Địa chỉ</th>--%>
<%--                                    <th scope="col" style="min-width: 120px;">Giá</th>--%>
<%--                                    <th scope="col" style="min-width: 110px;">Trạng thái</th>--%>
<%--                                    <th scope="col" style="min-width: 130px;">Thao tác</th>--%>
<%--                                </tr>--%>
<%--                                </thead>--%>
<%--                                <tbody class="text-center">--%>
<%--                                <!-- Dữ liệu render ở đây -->--%>
<%--                                </tbody>--%>
<%--                            </table>--%>
<%--                        </div>--%>
<%--                    </div>--%>
<%--                </div>--%>
<%--            </div>--%>
<%--        </div>--%>
</section> -->
    <section class="section dashboard">
        <div class="row">
            <div class="col-xxl-3 col-md-6">
                <div class="card info-card sales-card">
                    <div class="card-body">
                        <h5 class="card-title">Tổng BĐS <span>| Tất cả</span></h5>
                        <div class="d-flex align-items-center">
                            <div class="card-icon rounded-circle d-flex align-items-center justify-content-center">
                                <i class="bi bi-buildings"></i>
                            </div>
                            <div class="ps-3">
                                <h6 id="totalProperties">0</h6>
                                <span id="growthRate" class="text-success small pt-1 fw-bold">0%</span>
                                <span class="text-muted small pt-2 ps-1">tăng</span>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <div class="col-xxl-3 col-md-6">
                <div class="card info-card revenue-card">
                    <div class="card-body">
                        <h5 class="card-title">Hoạt động <span>| Tháng này</span></h5>
                        <div class="d-flex align-items-center">
                            <div class="card-icon rounded-circle d-flex align-items-center justify-content-center">
                                <i class="bi bi-house-check"></i>
                            </div>
                            <div class="ps-3">
                                <h6 id="activeThisMonth">0</h6>
                                <span id="compareLastMonth" class="text-success small pt-1 fw-bold">0%</span>
                                <span class="text-muted small pt-2 ps-1">tăng</span>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <div class="col-xxl-3 col-md-6">
                <div class="card info-card" style="background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);">
                    <div class="card-body text-white">
                        <h5 class="card-title text-white">Tổng giá trị <span>| Ước tính</span></h5>
                        <div class="d-flex align-items-center">
                            <div class="card-icon rounded-circle d-flex align-items-center justify-content-center bg-white text-primary">
                                <i class="bi bi-currency-dollar"></i>
                            </div>
                            <div class="ps-3">
                                <h6>1.2T VNĐ</h6>
                                <span class="small pt-2 ps-1">Tổng tài sản</span>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>
    <!-- ===================== MODAL THÊM BẤT ĐỘNG SẢN ===================== -->
    <div class="modal fade" id="addPropertyModal" tabindex="-1">
        <div class="modal-dialog modal-xl modal-dialog-centered modal-dialog-scrollable">
            <div class="modal-content border-0 shadow">
                <!-- Header -->
                <div class="modal-header bg-white border-bottom py-3">
                    <h5 class="modal-title fw-semibold text-dark">
                        <i class="bi bi-house-add me-2 text-primary"></i>Thêm Bất động sản mới
                    </h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                </div>

                <!-- Body -->
                <div class="modal-body p-4 bg-light">
                    <form id="addPropertyForm">
                        <!-- Thông tin cơ bản  -->
                        <div class="card border-0 shadow-sm mb-4">
                            <div class="card-header bg-white py-3">
                                <h6 class="fw-semibold mb-0 text-dark">
                                    <i class="bi bi-info-circle me-2 text-primary"></i>Thông tin cơ bản
                                </h6>
                            </div>
                            <div class="card-body p-4">
                                <div class="row g-3">
                                    <div class="col-md-4">
                                        <label class="form-label fw-semibold">Loại Bất động sản <span class="text-danger">*</span></label>
                                        <select class="form-select" id="add-property-type" required>
                                            <option value="">Chọn loại</option>
                                        </select>
                                    </div>
                                    <div class="col-md-4">
                                        <label class="form-label fw-semibold">Trạng thái <span class="text-danger">*</span></label>
                                        <select class="form-select" id="add-status" required>
                                            <option value="">Chọn trạng thái</option>
                                        </select>
                                    </div>
                                    <div class="col-md-4">
                                        <label class="form-label fw-semibold">Danh mục <span class="text-danger">*</span></label>
                                        <select class="form-select" id="add-category" required>
                                            <option value="">Chọn danh mục</option>
                                        </select>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <!-- Diện tích & Giá -->
                        <div class="card border-0 shadow-sm mb-4">
                            <div class="card-header bg-white py-3">
                                <h6 class="fw-semibold mb-0 text-dark">
                                    <i class="bi bi-rulers me-2 text-primary"></i>Diện tích & Giá cả
                                </h6>
                            </div>
                            <div class="card-body p-4">
                                <div class="row g-3">
                                    <div class="col-md-6">
                                        <div class="row g-2">
                                            <div class="col-12">
                                                <label for="add-area" class="form-label fw-semibold">
                                                    Diện tích <span class="text-danger">*</span>
                                                </label>
                                                <div class="input-group">
                                                    <input type="number" step="0.1" class="form-control" id="add-area" placeholder="VD: 85.5" required>
                                                    <span class="input-group-text bg-light fw-semibold">m²</span>
                                                </div>
                                                <small class="text-muted">Nhập chính xác diện tích sử dụng của bất động sản.</small>
                                            </div>
                                            <div class="col-12">
                                                <label class="form-label fw-semibold">Dự án</label>
                                                <select class="form-select" id="add-project">
                                                    <option value="">Chọn dự án</option>
                                                </select>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="col-md-6">
                                        <div class="row g-2">
                                            <div class="col-12">
                                                <label for="add-price" class="form-label fw-semibold">
                                                    Giá <span class="text-danger">*</span>
                                                </label>
                                                <div class="input-group">
                                                    <input type="number" class="form-control" id="add-price" placeholder="VD: 3500000000" required>
                                                    <span class="input-group-text bg-light fw-semibold">VNĐ</span>
                                                </div>
                                                <small id="price-preview" class="text-muted"></small>
                                            </div>
                                            <div class="col-12">
                                                <label class="form-label fw-semibold">Giá/m² (ước tính)</label>
                                                <div class="input-group">
                                                    <span class="form-control bg-light fw-semibold" id="pricePerM2Display">—</span>
                                                    <span class="input-group-text bg-light fw-semibold">VNĐ/m²</span>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <!-- Địa chỉ -->
                        <div class="card border-0 shadow-sm mb-4">
                            <div class="card-header bg-white py-3">
                                <h6 class="fw-semibold mb-0 text-dark">
                                    <i class="bi bi-geo-alt me-2 text-primary"></i>Địa chỉ
                                </h6>
                            </div>
                            <div class="card-body p-4">
                                <div class="row g-3">
                                    <div class="col-md-12">
                                        <label class="form-label fw-semibold">Địa chỉ chi tiết <span class="text-danger">*</span></label>
                                        <input type="text" class="form-control" id="add-address" placeholder="VD: 123 Nguyễn Trãi" required>
                                    </div>
                                    <div class="col-md-6">
                                        <label class="form-label fw-semibold">Thành phố <span class="text-danger">*</span></label>
                                        <select class="form-select" id="add-city" required>
                                            <option value="">Chọn thành phố</option>
                                        </select>
                                    </div>
                                    <div class="col-md-6">
                                        <label class="form-label fw-semibold">Quận/Huyện</label>
                                        <select class="form-select" id="add-district" disabled>
                                            <option value="">Chọn quận/huyện</option>
                                        </select>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <!-- Mô tả - -->
                        <div class="card border-0 shadow-sm mb-4">
                            <div class="card-header bg-white py-3">
                                <div class="d-flex justify-content-between align-items-center">
                                    <h6 class="fw-semibold mb-0 text-dark">
                                        <i class="bi bi-card-text me-2 text-primary"></i>Mô tả chi tiết
                                    </h6>
                                    <button type="button" class="btn btn-sm btn-outline-primary" id="btnAiSuggest">
                                        <i class="bi bi-stars me-1"></i>Gợi ý AI
                                    </button>
                                </div>
                            </div>
                            <div class="card-body p-4">
                                <div class="row g-3">
                                    <div class="col-md-12">
                                        <label class="form-label fw-semibold">Tiêu đề</label>
                                        <input type="text" class="form-control" id="add-title"
                                               placeholder="VD: Căn hộ cao cấp view sông Hồng">
                                    </div>
                                    <div class="col-md-12">
                                        <label class="form-label fw-semibold">Mô tả</label>
                                        <textarea class="form-control" rows="4" id="add-description"
                                                  placeholder="Nhập mô tả chi tiết về bất động sản..."></textarea>
                                    </div>
                                </div>
                            </div>
                        </div>


                        <!-- Hình ảnh  -->
                        <div class="card border-0 shadow-sm mb-4">
                            <div class="card-header bg-white py-3">
                                <h6 class="fw-semibold mb-0 text-dark">
                                    <i class="bi bi-images me-2 text-primary"></i>Hình ảnh <span class="text-danger">*</span>
                                </h6>
                            </div>
                            <div class="card-body p-4">
                                <input type="file" class="form-control d-none" id="add-images" multiple accept="image/*">
                                <div id="imageDropZone" class="border border-2 border-dashed rounded p-4 text-center bg-white" style="cursor: pointer; min-height: 150px;">
                                    <i class="bi bi-cloud-upload text-primary" style="font-size: 3rem;"></i>
                                    <p class="text-muted mb-0 mt-3 fw-semibold">Kéo thả hình ảnh vào đây hoặc click để chọn file</p>
                                    <small class="text-muted">Tối đa 10 ảnh, mỗi ảnh tối đa 5MB (JPG, PNG, JPEG)</small>
                                </div>
                                <div id="imagePreview" class="mt-3" style="display: none;"></div>
                                <div class="mt-3 text-center">
                                    <button type="button" class="btn btn-outline-primary btn-sm" id="btnUploadImages">
                                        <i class="bi bi-upload me-1"></i>Upload ảnh
                                    </button>
                                </div>
                            </div>
                        </div>

                        <!-- Thông tin bổ sung --->
                        <div class="card border-0 shadow-sm mb-4">
                            <div class="card-header bg-white py-3">
                                <h6 class="fw-semibold mb-0 text-dark">
                                    <i class="bi bi-plus-square me-2 text-primary"></i>Thông tin bổ sung
                                </h6>
                            </div>
                            <div class="card-body p-4">
                                <!-- HÀNG 1  -->
                                <div class="row g-3 mb-3">
                                    <div class="col-md-3">
                                        <label class="form-label fw-semibold">Số phòng ngủ</label>
                                        <input type="number" class="form-control" id="add-room" placeholder="VD: 3" min="0">
                                    </div>
                                    <div class="col-md-3">
                                        <label class="form-label fw-semibold">Số phòng tắm</label>
                                        <input type="number" class="form-control" id="add-bathroom" placeholder="VD: 2" min="0">
                                    </div>
                                    <div class="col-md-3">
                                        <label class="form-label fw-semibold">Số tầng</label>
                                        <input type="number" class="form-control" id="add-floor" placeholder="VD: 1" min="0">
                                    </div>
                                    <div class="col-md-3">
                                        <label class="form-label fw-semibold">Hướng nhà</label>
                                        <select class="form-select" id="add-direction">
                                            <option value="">Chọn hướng</option>
                                            <option value="Đông">Đông</option>
                                            <option value="Tây">Tây</option>
                                            <option value="Nam">Nam</option>
                                            <option value="Bắc">Bắc</option>
                                            <option value="Đông Nam">Đông Nam</option>
                                            <option value="Đông Bắc">Đông Bắc</option>
                                            <option value="Tây Nam">Tây Nam</option>
                                            <option value="Tây Bắc">Tây Bắc</option>
                                        </select>
                                    </div>
                                </div>

                                <!-- HÀNG 2 - MỚI THÊM -->
                                <div class="row g-3 mb-3">
                                    <div class="col-md-3">
                                        <label class="form-label fw-semibold">Hướng ban công</label>
                                        <select class="form-select" id="add-balcony-direction">
                                            <option value="">Chọn hướng</option>
                                            <option value="Đông">Đông</option>
                                            <option value="Tây">Tây</option>
                                            <option value="Nam">Nam</option>
                                            <option value="Bắc">Bắc</option>
                                            <option value="Đông Nam">Đông Nam</option>
                                            <option value="Đông Bắc">Đông Bắc</option>
                                            <option value="Tây Nam">Tây Nam</option>
                                            <option value="Tây Bắc">Tây Bắc</option>
                                        </select>
                                    </div>
                                    <div class="col-md-3">
                                        <label class="form-label fw-semibold">Đường vào (m)</label>
                                        <input type="number" class="form-control" id="add-road-width" placeholder="VD: 4" step="0.1" min="0">
                                    </div>
                                    <div class="col-md-3">
                                        <label class="form-label fw-semibold">Mặt tiền (m)</label>
                                        <input type="number" class="form-control" id="add-front-width" placeholder="VD: 5" step="0.1" min="0">
                                    </div>
                                    <div class="col-md-3">
                                        <label class="form-label fw-semibold">Nội thất</label>
                                        <select class="form-select" id="add-furniture">
                                            <option value="">Chọn mức độ</option>
                                            <option value="TRONG">Trống</option>
                                            <option value="CO_BAN">Cơ bản</option>
                                            <option value="DAY_DU">Đầy đủ</option>
                                        </select>
                                    </div>
                                </div>

                                <!-- HÀNG 3 - GIÁ DỊCH VỤ (MỚI) -->
                                <div class="row g-3">
                                    <div class="col-md-4">
                                        <label class="form-label fw-semibold">Giá điện</label>
                                        <input type="text" class="form-control" id="add-electric-price" placeholder="VD: 3.000đ/kWh">
                                    </div>
                                    <div class="col-md-4">
                                        <label class="form-label fw-semibold">Giá nước</label>
                                        <input type="text" class="form-control" id="add-water-price" placeholder="VD: 20.000đ/m³">
                                    </div>
                                    <div class="col-md-4">
                                        <label class="form-label fw-semibold">Giá internet</label>
                                        <input type="text" class="form-control" id="add-internet-price" placeholder="VD: Miễn phí">
                                    </div>
                                </div>
                            </div>
                        </div>

                        <!-- THÔNG TIN LIÊN HỆ (MỚI THÊM) -->
                        <div class="card border-0 shadow-sm">
                            <div class="card-header bg-white py-3">
                                <h6 class="fw-semibold mb-0 text-dark">
                                    <i class="bi bi-telephone me-2 text-primary"></i>Thông tin liên hệ
                                </h6>
                            </div>
                            <div class="card-body p-4">
                                <div class="row g-3">
                                    <div class="col-md-4">
                                        <label class="form-label fw-semibold">Tên liên hệ</label>
                                        <input type="text" class="form-control" id="add-contact-name" placeholder="VD: Nguyễn Văn A">
                                    </div>
                                    <div class="col-md-4">
                                        <label class="form-label fw-semibold">Số điện thoại</label>
                                        <input type="text" class="form-control" id="add-contact-phone" placeholder="VD: 0912345678">
                                    </div>
                                    <div class="col-md-4">
                                        <label class="form-label fw-semibold">Email</label>
                                        <input type="email" class="form-control" id="add-contact-email" placeholder="VD: contact@example.com">
                                    </div>
                                </div>
                            </div>
                        </div>
                    </form>
                </div>

                <!-- Footer - CŨ GIỮ NGUYÊN -->
                <div class="modal-footer bg-white border-top">
                    <button type="button" class="btn btn-secondary px-4" data-bs-dismiss="modal">
                        <i class="bi bi-x-circle me-1"></i>Hủy
                    </button>
                    <button type="button" class="btn btn-primary px-4" id="btnSaveProperty">
                        <i class="bi bi-save me-1"></i>Lưu Bất động sản
                    </button>
                </div>
            </div>
        </div>
    </div>
    <!-- ===================== MODAL XEM CHI TIẾT ===================== -->
    <div class="modal fade" id="viewPropertyModal" tabindex="-1" aria-labelledby="viewPropertyModalLabel" aria-hidden="true">
        <div class="modal-dialog modal-fullscreen modal-dialog-centered modal-dialog-scrollable">
            <div class="modal-content border-0 shadow-lg">
                <!-- Header -->
                <div class="modal-header bg-white border-bottom py-3">
                    <h5 class="modal-title fw-semibold text-dark" id="viewPropertyModalLabel">
                        <i class="bi bi-house-door me-2 text-primary"></i>Chi tiết Bất động sản
                    </h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Đóng modal"></button>
                </div>

                <!-- Body -->
                <div class="modal-body p-4 bg-light">
                    <div class="row g-4">
                        <!-- Column 1 - Images -->
                        <div class="col-lg-4">
                            <!-- Carousel -->
                            <div class="card border-0 shadow-sm mb-3">
                                <div id="propertyCarousel" class="carousel slide" >
                                    <div class="carousel-indicators">
                                        <button type="button" data-bs-target="#propertyCarousel" data-bs-slide-to="0" class="active" aria-current="true" aria-label="Slide 1"></button>
                                        <button type="button" data-bs-target="#propertyCarousel" data-bs-slide-to="1" aria-label="Slide 2"></button>
                                        <button type="button" data-bs-target="#propertyCarousel" data-bs-slide-to="2" aria-label="Slide 3"></button>
                                    </div>
                                    <div class="carousel-inner rounded">
                                        <div class="carousel-item active">
                                            <img src="https://via.placeholder.com/800x500/007bff/ffffff?text=Hình+1" class="d-block w-100" alt="Hình ảnh bất động sản 1" loading="lazy">
                                        </div>
                                        <div class="carousel-item">
                                            <img src="https://via.placeholder.com/800x500/28a745/ffffff?text=Hình+2" class="d-block w-100" alt="Hình ảnh bất động sản 2" loading="lazy">
                                        </div>
                                        <div class="carousel-item">
                                            <img src="https://via.placeholder.com/800x500/dc3545/ffffff?text=Hình+3" class="d-block w-100" alt="Hình ảnh bất động sản 3" loading="lazy">
                                        </div>
                                    </div>
                                    <button class="carousel-control-prev" type="button" data-bs-target="#propertyCarousel" data-bs-slide="prev" aria-label="Trước">
                                        <span class="carousel-control-prev-icon bg-dark rounded-circle p-3" aria-hidden="true"></span>
                                    </button>
                                    <button class="carousel-control-next" type="button" data-bs-target="#propertyCarousel" data-bs-slide="next" aria-label="Tiếp theo">
                                        <span class="carousel-control-next-icon bg-dark rounded-circle p-3" aria-hidden="true"></span>
                                    </button>
                                </div>
                            </div>
                            <!-- Thumbnails (Được tạo động qua JS) -->
                            <div class="d-flex gap-2 mb-3 property-thumbnails overflow-auto pb-2" id="propertyThumbnails">
                                <!-- Thumbnails sẽ được thêm động ở đây -->
                            </div>
                            <!-- Detailed Info -->
                            <div class="mb-4">
                                <h6 class="fw-bold mb-3 text-secondary text-uppercase small">
                                    <i class="bi bi-list-check me-2 text-primary"></i>Thông tin cơ bản
                                </h6>
                                <div class="property-details-container bg-white rounded p-3 shadow-sm">

                                </div>
                            </div>

                        </div>

                        <!-- Column 2 - Info -->
                        <div class="col-lg-4">

                            <!-- Tiêu đề và giá -->
                            <div class="card border-0 shadow-sm mb-3">
                                <div class="card-body p-4">
                                    <h4 class="property-title fw-bold mb-3 text-dark">Căn hộ cao cấp Vinhomes Central Park</h4>
                                    <h3 class="property-price text-danger fw-bold mb-3">3,500,000,000 <small class="fs-6 text-muted">VNĐ</small></h3>
                                    <div class="d-flex flex-wrap gap-2 property-badges">
                                        <span class="badge bg-primary px-3 py-2">Căn hộ</span>
                                        <span class="badge bg-success px-3 py-2">Còn trống</span>
                                        <span class="badge bg-info px-3 py-2">Cho thuê</span>
                                    </div>
                                </div>
                            </div>
                            <!-- Thông tin chi tiết bất động sản-->
                            <div class="card border-0 shadow-sm mb-3">
                                <div class="card-body p-4">
                                    <h6 class="fw-semibold mb-3 text-dark">
                                        <i class="bi bi-info-circle me-2 text-primary"></i>Thông tin chi tiết
                                    </h6>
                                    <div class="row g-3 property-quick-info">

                                    </div>
                                </div>
                            </div>
                        </div>

                        <!-- Column 3 - Description -->
                        <div class="col-lg-4">
                            <!-- Description -->
                            <div class="card border-0 shadow-sm">
                                <div class="card-body p-4">
                                    <h6 class="fw-semibold mb-3 text-dark">
                                        <i class="bi bi-card-text me-2 text-primary"></i>Mô tả chi tiết
                                    </h6>
                                    <div class="property-description-wrapper">
                                        <p class="text-muted property-description collapsed mb-2 lh-lg" id="propertyDescription">
                                            Căn hộ cao cấp tại Vinhomes Central Park với diện tích 75m², 2 phòng ngủ, 2 phòng tắm.
                                            Căn hộ được thiết kế hiện đại, nội thất cao cấp, view thành phố tuyệt đẹp.
                                            Tiện ích nội khu đầy đủ: hồ bơi, phòng gym, khu vui chơi trẻ em, siêu thị, trường học.
                                            Vị trí đắc địa, gần trung tâm quận 1, thuận tiện di chuyển đến các khu vực quan trọng của thành phố.
                                            <!-- Thêm nhiều text nếu muốn test (ví dụ: Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.) -->
                                        </p>
                                        <button type="button" class="btn btn-link p-0 text-primary fw-semibold" id="toggleDescriptionBtn" style="display: none;">
                                            <i class="bi bi-chevron-down me-1"></i>Xem thêm
                                        </button>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Footer -->
                <div class="modal-footer bg-white border-top">
                    <button type="button" class="btn btn-secondary px-4" data-bs-dismiss="modal">
                        <i class="bi bi-x-circle me-1"></i>Đóng
                    </button>
                </div>
            </div>
        </div>
    </div>

    <!-- ===================== MODAL SỬA BẤT ĐỘNG SẢN ===================== -->
    <div class="modal fade" id="editPropertyModal" tabindex="-1" aria-labelledby="editPropertyModalLabel" aria-hidden="true">
        <div class="modal-dialog modal-xl modal-dialog-scrollable">
            <div class="modal-content">
                <div class="modal-header bg-warning">
                    <h5 class="modal-title" id="editPropertyModalLabel">
                        <i class="bi bi-pencil-square me-2"></i>Chỉnh Sửa Bất Động Sản
                    </h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>

                <div class="modal-body">
                    <form id="editPropertyForm">
                        <div class="row g-3">
                            <!-- Cột trái -->
                            <div class="col-md-6">
                                <!-- Mô tả -->
                                <div class="card border-0 shadow-sm mb-4">
                                    <div class="card-header bg-white py-3">
                                        <h6 class="fw-semibold mb-0 text-dark">
                                            <i class="bi bi-card-text me-2 text-primary"></i>Mô tả chi tiết
                                        </h6>
                                    </div>
                                    <div class="card-body p-4">
                                        <div class="row g-3">
                                            <div class="col-md-12">
                                                <label class="form-label fw-semibold">Tiêu đề</label>
                                                <input type="text" class="form-control" id="edit-title" placeholder="VD: Căn hộ cao cấp view sông Hồng">
                                            </div>
                                            <div class="col-md-12">
                                                <label class="form-label fw-semibold">Mô tả</label>
                                                <textarea class="form-control" rows="4" id="edit-description" placeholder="Nhập mô tả chi tiết về bất động sản..."></textarea>
                                            </div>
                                        </div>
                                    </div>
                                </div>

                                <!-- Giá & Diện tích  -->
                                <div class="row">
                                    <div class="col-md-6 mb-3">
                                        <label for="edit-price" class="form-label">Giá (VNĐ) <span class="text-danger">*</span></label>
                                        <input type="number" class="form-control" id="edit-price" placeholder="5000000000">
                                    </div>
                                    <div class="col-md-6 mb-3">
                                        <label for="edit-area" class="form-label">Diện tích (m²) <span class="text-danger">*</span></label>
                                        <input type="number" class="form-control" id="edit-area" placeholder="80" step="0.1">
                                    </div>
                                </div>

                                <!-- Loại & Trạng thái-->
                                <div class="row">
                                    <div class="col-md-6 mb-3">
                                        <label for="edit-property-type" class="form-label">Loại BĐS <span class="text-danger">*</span></label>
                                        <select class="form-select" id="edit-property-type">
                                            <option value="">Chọn loại</option>
                                        </select>
                                    </div>
                                    <div class="col-md-6 mb-3">
                                        <label for="edit-status" class="form-label">Trạng thái <span class="text-danger">*</span></label>
                                        <select class="form-select" id="edit-status">
                                            <option value="">Chọn trạng thái</option>
                                        </select>
                                    </div>
                                </div>

                                <!-- Danh mục & Dự án -->
                                <div class="row">
                                    <div class="col-md-6 mb-3">
                                        <label for="edit-category" class="form-label">Danh mục <span class="text-danger">*</span></label>
                                        <select class="form-select" id="edit-category">
                                            <option value="">Chọn danh mục</option>
                                        </select>
                                    </div>
                                    <div class="col-md-6 mb-3">
                                        <label for="edit-project" class="form-label">Dự án</label>
                                        <select class="form-select" id="edit-project">
                                            <option value="">Chọn dự án</option>
                                        </select>
                                    </div>
                                </div>
                            </div>

                            <!-- Cột phải -->
                            <div class="col-md-6">
                                <!-- Địa chỉ -->
                                <div class="mb-3">
                                    <label for="edit-address" class="form-label">Địa chỉ <span class="text-danger">*</span></label>
                                    <input type="text" class="form-control" id="edit-address" placeholder="Số nhà, tên đường">
                                </div>

                                <!-- Thành phố & Quận-->
                                <div class="row">
                                    <div class="col-md-6 mb-3">
                                        <label for="edit-city" class="form-label">Thành phố <span class="text-danger">*</span></label>
                                        <select class="form-select" id="edit-city">
                                            <option value="">Chọn thành phố</option>
                                        </select>
                                    </div>
                                    <div class="col-md-6 mb-3">
                                        <label for="edit-district" class="form-label">Quận/Huyện <span class="text-danger">*</span></label>
                                        <select class="form-select" id="edit-district" disabled>
                                            <option value="">Chọn quận/huyện</option>
                                        </select>
                                    </div>
                                </div>

                                <!-- Phòng & Phòng tắm & Hướng -->
                                <div class="row">
                                    <div class="col-md-4 mb-3">
                                        <label for="edit-room" class="form-label">Phòng ngủ</label>
                                        <input type="number" class="form-control" id="edit-room" placeholder="2" min="0">
                                    </div>
                                    <div class="col-md-4 mb-3">
                                        <label for="edit-bathroom" class="form-label">Phòng tắm</label>
                                        <input type="number" class="form-control" id="edit-bathroom" placeholder="2" min="0">
                                    </div>
                                    <div class="col-md-4 mb-3">
                                        <label for="edit-direction" class="form-label">Hướng nhà</label>
                                        <select class="form-select" id="edit-direction">
                                            <option value="">Chọn hướng</option>
                                            <option value="Đông">Đông</option>
                                            <option value="Tây">Tây</option>
                                            <option value="Nam">Nam</option>
                                            <option value="Bắc">Bắc</option>
                                            <option value="Đông Bắc">Đông Bắc</option>
                                            <option value="Đông Nam">Đông Nam</option>
                                            <option value="Tây Bắc">Tây Bắc</option>
                                            <option value="Tây Nam">Tây Nam</option>
                                        </select>
                                    </div>
                                </div>

                                <!-- THÔNG TIN BỔ SUNG MỚI -->
                                <div class="card border-0 shadow-sm mb-3">
                                    <div class="card-header bg-white py-2">
                                        <h6 class="fw-semibold mb-0 text-dark small">
                                            <i class="bi bi-plus-square me-2 text-primary"></i>Thông tin bổ sung
                                        </h6>
                                    </div>
                                    <div class="card-body p-3">
                                        <div class="row g-2">
                                            <div class="col-md-6">
                                                <label for="edit-floor-count" class="form-label fw-semibold small">Số tầng</label>
                                                <input type="number" class="form-control form-control-sm" id="edit-floor-count" placeholder="VD: 1" min="0">
                                            </div>
                                            <div class="col-md-6">
                                                <label for="edit-balcony-direction" class="form-label fw-semibold small">Hướng ban công</label>
                                                <select class="form-select form-select-sm" id="edit-balcony-direction">
                                                    <option value="">Chọn hướng</option>
                                                    <option value="Đông">Đông</option>
                                                    <option value="Tây">Tây</option>
                                                    <option value="Nam">Nam</option>
                                                    <option value="Bắc">Bắc</option>
                                                    <option value="Đông Nam">Đông Nam</option>
                                                    <option value="Đông Bắc">Đông Bắc</option>
                                                    <option value="Tây Nam">Tây Nam</option>
                                                    <option value="Tây Bắc">Tây Bắc</option>
                                                </select>
                                            </div>
                                            <div class="col-md-6">
                                                <label for="edit-road-width" class="form-label fw-semibold small">Đường vào (m)</label>
                                                <input type="number" class="form-control form-control-sm" id="edit-road-width" placeholder="VD: 4" step="0.1" min="0">
                                            </div>
                                            <div class="col-md-6">
                                                <label for="edit-front-width" class="form-label fw-semibold small">Mặt tiền (m)</label>
                                                <input type="number" class="form-control form-control-sm" id="edit-front-width" placeholder="VD: 5" step="0.1" min="0">
                                            </div>
                                            <div class="col-md-12">
                                                <label for="edit-furniture" class="form-label fw-semibold small">Nội thất</label>
                                                <select class="form-select form-select-sm" id="edit-furniture">
                                                    <option value="">Chọn mức độ</option>
                                                    <option value="TRONG">Trống</option>
                                                    <option value="CO_BAN">Cơ bản</option>
                                                    <option value="DAY_DU">Đầy đủ</option>
                                                </select>
                                            </div>
                                        </div>
                                    </div>
                                </div>

                                <!-- GIÁ DỊCH VỤ MỚI -->
                                <div class="card border-0 shadow-sm mb-3">
                                    <div class="card-header bg-white py-2">
                                        <h6 class="fw-semibold mb-0 text-dark small">
                                            <i class="bi bi-cash-coin me-2 text-primary"></i>Giá dịch vụ
                                        </h6>
                                    </div>
                                    <div class="card-body p-3">
                                        <div class="row g-2">
                                            <div class="col-md-4">
                                                <label for="edit-electric-price" class="form-label fw-semibold small">Giá điện</label>
                                                <input type="text" class="form-control form-control-sm" id="edit-electric-price" placeholder="VD: 3.000đ/kWh">
                                            </div>
                                            <div class="col-md-4">
                                                <label for="edit-water-price" class="form-label fw-semibold small">Giá nước</label>
                                                <input type="text" class="form-control form-control-sm" id="edit-water-price" placeholder="VD: 20.000đ/m³">
                                            </div>
                                            <div class="col-md-4">
                                                <label for="edit-internet-price" class="form-label fw-semibold small">Giá internet</label>
                                                <input type="text" class="form-control form-control-sm" id="edit-internet-price" placeholder="VD: Miễn phí">
                                            </div>
                                        </div>
                                    </div>
                                </div>

                                <!-- THÔNG TIN LIÊN HỆ MỚI -->
                                <div class="card border-0 shadow-sm mb-3">
                                    <div class="card-header bg-white py-2">
                                        <h6 class="fw-semibold mb-0 text-dark small">
                                            <i class="bi bi-telephone me-2 text-primary"></i>Thông tin liên hệ
                                        </h6>
                                    </div>
                                    <div class="card-body p-3">
                                        <div class="row g-2">
                                            <div class="col-md-4">
                                                <label for="edit-contact-name" class="form-label fw-semibold small">Tên liên hệ</label>
                                                <input type="text" class="form-control form-control-sm" id="edit-contact-name" placeholder="VD: Nguyễn Văn A">
                                            </div>
                                            <div class="col-md-4">
                                                <label for="edit-contact-phone" class="form-label fw-semibold small">Số điện thoại</label>
                                                <input type="text" class="form-control form-control-sm" id="edit-contact-phone" placeholder="VD: 0912345678">
                                            </div>
                                            <div class="col-md-4">
                                                <label for="edit-contact-email" class="form-label fw-semibold small">Email</label>
                                                <input type="email" class="form-control form-control-sm" id="edit-contact-email" placeholder="VD: contact@example.com">
                                            </div>
                                        </div>
                                    </div>
                                </div>

                                <!-- Upload ảnh mới - CŨ GIỮ NGUYÊN -->
                                <div class="mb-3">
                                    <label class="form-label">Quản lý ảnh</label>
                                    <div id="editImageDropZone" class="border border-2 border-dashed rounded p-3 text-center" style="cursor: pointer; min-height: 100px;">
                                        <i class="bi bi-cloud-upload fs-1 text-primary"></i>
                                        <p class="mb-0">Kéo thả hoặc click để chọn ảnh mới</p>
                                        <small class="text-muted">(Nếu upload ảnh mới, tất cả ảnh cũ sẽ bị thay thế)</small>
                                    </div>
                                    <input type="file" id="edit-new-images" accept="image/*" multiple hidden>
                                    <button type="button" class="btn btn-sm btn-primary mt-2" id="btnUploadNewImages">
                                        <i class="bi bi-cloud-arrow-up me-1"></i>Upload ảnh mới
                                    </button>
                                </div>

                                <!-- Preview ảnh - CŨ GIỮ NGUYÊN -->
                                <div id="editImagePreview" class="d-flex flex-wrap gap-2"></div>
                            </div>
                        </div>
                    </form>
                </div>

                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">
                        <i class="bi bi-x-circle me-1"></i>Hủy
                    </button>
                    <button type="button" class="btn btn-warning" id="btnUpdateProperty">
                        <i class="bi bi-save me-1"></i>Cập nhật
                    </button>
                </div>
            </div>
        </div>
    </div>

    <!-- ===================== MODAL Xem ẢNH TO===================== -->
    <div class="modal fade" id="imagePreviewModal" tabindex="-1" aria-hidden="true">
        <div class="modal-dialog modal-dialog-centered modal-lg">
            <div class="modal-content border-0 shadow-lg">
                <div class="modal-body p-0">
                    <img id="previewImage" src="" alt="Preview" class="w-100 rounded-3">
                </div>
            </div>
        </div>
    </div>
    <!-- ===================== MODAL GỢI Ý AI ===================== -->
    <div class="modal fade" id="aiSuggestionModal" tabindex="-1" aria-hidden="true" data-bs-backdrop="static">
        <div class="modal-dialog modal-xl modal-dialog-scrollable">
            <div class="modal-content border-0 shadow-lg">
                <!-- Header -->
                <div class="modal-header bg-gradient-primary text-white">
                    <h5 class="modal-title fw-bold">
                        <i class="bi bi-stars me-2"></i>Gợi ý tiêu đề & mô tả từ AI
                    </h5>
                    <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
                </div>

                <!-- Body -->
                <div class="modal-body p-4" id="aiSuggestionBody">
                    <!-- Loading spinner -->
                    <div id="aiLoading" class="text-center py-5" style="display: none;">
                        <div class="spinner-border text-primary" style="width: 3rem; height: 3rem;">
                            <span class="visually-hidden">Đang tạo gợi ý...</span>
                        </div>
                        <p class="mt-3 text-muted fw-semibold">AI đang phân tích và tạo gợi ý...</p>
                        <small class="text-muted">Vui lòng đợi 5-10 giây</small>
                    </div>

                    <!-- Suggestions container -->
                    <div id="aiSuggestions" style="display: none;">
                        <p class="text-muted mb-4">
                            <i class="bi bi-info-circle me-2"></i>
                            Chọn một trong 3 gợi ý dưới đây hoặc chỉnh sửa trước khi áp dụng
                        </p>
                        <div class="row g-4" id="suggestionCards">
                            <!-- Cards will be rendered here by JavaScript -->
                        </div>
                    </div>

                    <!-- Error message -->
                    <div id="aiError" class="alert alert-danger" style="display: none;">
                        <i class="bi bi-exclamation-triangle me-2"></i>
                        <span id="aiErrorMessage"></span>
                    </div>
                </div>

                <!-- Footer -->
                <div class="modal-footer border-top">
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">
                        <i class="bi bi-x-circle me-1"></i>Đóng
                    </button>
                </div>
            </div>
        </div>
    </div>

    <!-- ===================== MODAL XÁC NHẬN XÓA BĐS ===================== -->
    <div class="modal fade" id="deletePropertyModal" tabindex="-1" aria-hidden="true">
        <div class="modal-dialog modal-dialog-centered">
            <div class="modal-content border-0 shadow-lg">
                <!-- Header -->
                <div class="modal-header border-0 bg-danger text-white">
                    <h5 class="modal-title fw-bold">
                        <i class="bi bi-exclamation-triangle-fill me-2"></i>Xác nhận xóa bất động sản
                    </h5>
                    <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <!-- Body -->
                <div class="modal-body py-4">
                    <div class="text-center mb-4">
                        <i class="bi bi-trash3-fill text-danger" style="font-size: 4rem;"></i>
                    </div>
                    <p class="text-center fs-5 text-dark mb-3">
                        Bạn có chắc chắn muốn <span class="text-danger fw-bold">xóa</span> bất động sản này?
                    </p>
                    <div class="alert alert-warning border-0 py-3" role="alert">
                        <i class="bi bi-info-circle-fill me-2"></i>
                        <strong id="deletePropertyTitle">Căn hộ cao cấp Vinhomes...</strong><br>
                        <small class="text-muted">Hành động này <u>không thể hoàn tác</u>. Tất cả dữ liệu, hình ảnh sẽ bị xóa.</small>
                    </div>
                </div>
                <!-- Footer -->
                <div class="modal-footer border-0 justify-content-center gap-3 pb-4">
                    <button type="button" class="btn btn-secondary px-4" data-bs-dismiss="modal">
                        <i class="bi bi-x-circle me-1"></i>Hủy bỏ
                    </button>
                    <button type="button" class="btn btn-danger px-4" id="confirmDeleteBtn">
                        <i class="bi bi-trash-fill me-1"></i>Xóa
                    </button>
                </div>
            </div>
        </div>
    </div>
</main><!-- End #main -->

<!-- ======= Footer ======= -->
<%@ include file="layout/footer.jsp" %>
<!-- Toast Container -->
<div class="position-fixed bottom-0 end-0 p-3" style="z-index: 1100">
    <div id="liveToast" class="toast align-items-center text-white border-0" role="alert">
        <div class="d-flex">
            <div class="toast-body fw-semibold">
                <span id="toastMessage"></span>
            </div>
            <button type="button" class="btn-close btn-close-white me-2 m-auto" data-bs-dismiss="toast"></button>
        </div>
    </div>
</div>

<script>
    $.fn.toast = function(options) {
        const toast = $('#liveToast');
        toast.removeClass('bg-success bg-danger').addClass(options.class || 'bg-success');
        $('#toastMessage').text(options.message || 'Thao tác thành công');
        const bsToast = new bootstrap.Toast(toast, { delay: options.delay || 3000 });
        bsToast.show();
    };
</script>

<a href="#" class="back-to-top d-flex align-items-center justify-content-center"><i
        class="bi bi-arrow-up-short"></i></a>

<!-- Vendor JS Files -->
<%@ include file="layout/script.jsp" %>
<script src="${pageContext.request.contextPath}/superadmin/assets/js/properties.js"></script>

<script src="https://cdn.tiny.cloud/1/hkj1tz7j7archo1szax8i4b8ytugnr2hkqq77kd3zp3z6w0j/tinymce/7/tinymce.min.js" referrerpolicy="origin"></script>
<script>
    // set thêm
    tinymce.init({
        selector: '#add-description',
        height: 400,
        menubar: true,
        plugins: [
            'advlist autolink lists link image charmap print preview anchor',
            'searchreplace visualblocks code fullscreen',
            'insertdatetime media table paste code help wordcount'
        ],
        toolbar: 'undo redo | formatselect | bold italic underline | ' +
            'alignleft aligncenter alignright alignjustify | bullist numlist outdent indent | ' +
            'removeformat | help',
        branding: false,
        setup: function (editor) {
            editor.on('init', function () {
                const iframe = editor.iframeElement
                if(iframe && iframe.contentDocument && iframe.contentDocument.body){
                    iframe.contentDocument.body.style.overflowY = 'auto'
                }
            })
        }
    });
    //set sửa
    // Khởi tạo TinyMCE một lần duy nhất khi trang load
    tinymce.init({
        selector: '#edit-description',
        height: 400,
        menubar: true,
        plugins: [
            'advlist autolink lists link image charmap print preview anchor',
            'searchreplace visualblocks code fullscreen',
            'insertdatetime media table paste code help wordcount'
        ],
        toolbar: 'undo redo | formatselect | bold italic underline | ' +
            'alignleft aligncenter alignright alignjustify | bullist numlist outdent indent | ' +
            'removeformat | help',
        branding: false
    });
    $('#editPropertyModal').on('shown.bs.modal', function () {
        const editor = tinymce.get('edit-description');

        if (!editor) {
            console.warn('Editor chưa sẵn sàng.');
            return;
        }

        const property = PropertyEdit.currentProperty;
        if (property && property.description) {
            // Cho một khoảng trễ nhỏ để đảm bảo iframe của TinyMCE render xong
            setTimeout(() => {
                editor.setContent(property.description);
            }, 100); // delay 100ms là đủ mượt
        }
    });
    // Tạo thumbnails cho carousel khi modal mở
    document.getElementById('viewPropertyModal').addEventListener('shown.bs.modal', function () {
        const carousel = document.getElementById('propertyCarousel');
        const thumbnailsContainer = document.getElementById('propertyThumbnails');
        thumbnailsContainer.innerHTML = ''; // Xóa thumbnails cũ

        const images = carousel.querySelectorAll('.carousel-item img');
        images.forEach((img, index) => {
            const thumb = document.createElement('img');
            thumb.src = img.src;
            thumb.alt = `Thumbnail ${index + 1}`;
            thumb.classList.add('img-thumbnail');
            if (index === 0) thumb.classList.add('active');

            // Click thumbnail để chuyển slide
            thumb.addEventListener('click', () => {
                const carouselInstance = new bootstrap.Carousel(carousel);
                carouselInstance.to(index);
                // Cập nhật active class
                thumbnailsContainer.querySelectorAll('img').forEach(t => t.classList.remove('active'));
                thumb.classList.add('active');
            });

            thumbnailsContainer.appendChild(thumb);
        });
    });
    // Toggle mô tả collapsible
    document.addEventListener('DOMContentLoaded', function () {
        const description = document.getElementById('propertyDescription');
        const toggleBtn = document.getElementById('toggleDescriptionBtn');

        // Kiểm tra nếu text vượt quá max-height (scrollHeight > clientHeight)
        function checkOverflow() {
            if (description.scrollHeight > description.clientHeight) {
                toggleBtn.style.display = 'inline-block'; // Hiện nút nếu cần
            } else {
                toggleBtn.style.display = 'none'; // Ẩn nếu text ngắn
            }
        }

        document.getElementById('viewPropertyModal').addEventListener('shown.bs.modal', checkOverflow);
        toggleBtn.addEventListener('click', function () {
            const isExpanded = description.classList.contains('expanded');
            if (isExpanded) {
                description.classList.remove('expanded');
                description.classList.add('collapsed');
                toggleBtn.innerHTML = '<i class="bi bi-chevron-down me-1"></i>Xem thêm';
                toggleBtn.setAttribute('aria-expanded', 'false');
            } else {
                description.classList.remove('collapsed');
                description.classList.add('expanded');
                toggleBtn.innerHTML = '<i class="bi bi-chevron-up me-1"></i>Thu gọn';
                toggleBtn.setAttribute('aria-expanded', 'true');
            }
        });
    });

</script>
</body>

</html>