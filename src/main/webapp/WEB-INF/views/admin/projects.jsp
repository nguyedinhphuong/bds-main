<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <%@ include file="/WEB-INF/views/admin/layout/head.jsp" %>
    <title>Quản lý dự án</title>
    <!-- DataTables CSS -->
    <link href="https://cdn.datatables.net/1.13.4/css/dataTables.bootstrap5.min.css" rel="stylesheet">
</head>
<body>
<%@ include file="/WEB-INF/views/admin/layout/header.jsp" %>

<main id="main" class="main">
    <!-- Page Title -->
    <div class="pagetitle mb-4">
        <div class="d-flex justify-content-between align-items-center">
            <div>
                <h1 class="mb-2">Quản lý dự án</h1>
                <nav>
                    <ol class="breadcrumb mb-0">
                        <li class="breadcrumb-item"><a href="/admin/home">Trang chủ</a></li>
                        <li class="breadcrumb-item active">Dự án</li>
                    </ol>
                </nav>
            </div>
            <button id="addProjectBtn" class="btn btn-primary btn-lg">
                <i class="bi bi-plus-circle me-2"></i>Thêm dự án
            </button>
        </div>
    </div>

    <!-- Main Content -->
    <section class="section">
        <div class="card border-0 shadow-sm">
            <div class="card-body p-4">
                <div class="table-responsive">
                    <table id="projectTable" class="table table-hover align-middle" style="width:100%">
                        <thead class="table-light">
                        <tr>
                            <th width="5%">ID</th>
                            <th width="20%">Tên dự án</th>
                            <th width="15%">Chủ đầu tư</th>
                            <th width="15%">Địa điểm</th>
                            <th width="12%">Ngày bắt đầu</th>
                            <th width="12%">Ngày kết thúc</th>
                            <th width="11%">Người tạo</th>
                            <th width="10%">Thao tác</th>
                        </tr>
                        </thead>
                        <tbody></tbody>
                    </table>
                </div>
            </div>
        </div>
    </section>
</main>

<!-- ==================== MODAL: ADD/EDIT PROJECT ==================== -->
<div class="modal fade" id="projectModal" tabindex="-1">
    <div class="modal-dialog modal-lg modal-dialog-scrollable">
        <div class="modal-content">
            <div class="modal-header bg-primary text-white">
                <h5 class="modal-title" id="projectModalLabel">
                    <i class="bi bi-folder-plus me-2"></i>Thêm Dự án Mới
                </h5>
                <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
            </div>
            <div class="modal-body p-4">
                <form id="projectForm">
                    <input type="hidden" id="projectId">

                    <!-- Tên dự án -->
                    <div class="mb-3">
                        <label class="form-label fw-semibold">
                            <i class="bi bi-building me-1 text-primary"></i>
                            Tên dự án <span class="text-danger">*</span>
                        </label>
                        <input type="text" class="form-control form-control-lg" id="projectName"
                               placeholder="Nhập tên dự án..." required>
                    </div>

                    <!-- Chủ đầu tư -->
                    <div class="mb-3">
                        <label class="form-label fw-semibold">
                            <i class="bi bi-person-badge me-1 text-success"></i>
                            Chủ đầu tư
                        </label>
                        <input type="text" class="form-control" id="projectInvestor"
                               placeholder="Nhập tên chủ đầu tư...">
                    </div>

                    <!-- Địa điểm -->
                    <div class="mb-3">
                        <label class="form-label fw-semibold">
                            <i class="bi bi-geo-alt me-1 text-info"></i>
                            Địa điểm
                        </label>
                        <input type="text" class="form-control" id="projectLocation"
                               placeholder="Nhập địa điểm dự án...">
                    </div>

                    <!-- Mô tả -->
                    <div class="mb-3">
                        <label class="form-label fw-semibold">
                            <i class="bi bi-card-text me-1 text-secondary"></i>
                            Mô tả
                        </label>
                        <textarea class="form-control" id="projectDescription" rows="4"
                                  placeholder="Nhập mô tả về dự án..."></textarea>
                    </div>

                    <!-- Ngày tháng -->
                    <div class="row">
                        <div class="col-md-6 mb-3">
                            <label class="form-label fw-semibold">
                                <i class="bi bi-calendar-check me-1 text-warning"></i>
                                Ngày bắt đầu
                            </label>
                            <input type="date" class="form-control" id="projectStartDate">
                        </div>
                        <div class="col-md-6 mb-3">
                            <label class="form-label fw-semibold">
                                <i class="bi bi-calendar-x me-1 text-danger"></i>
                                Ngày kết thúc
                            </label>
                            <input type="date" class="form-control" id="projectEndDate">
                        </div>
                    </div>
                </form>
            </div>
            <div class="modal-footer bg-light">
                <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">
                    <i class="bi bi-x-circle me-1"></i>Đóng
                </button>
                <button type="button" class="btn btn-primary" id="saveProjectBtn">
                    <i class="bi bi-save me-1"></i>Lưu dự án
                </button>
            </div>
        </div>
    </div>
</div>

<!-- ==================== MODAL: DELETE CONFIRM ==================== -->
<div class="modal fade" id="deleteConfirmModal" tabindex="-1">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content">
            <div class="modal-header bg-danger text-white">
                <h5 class="modal-title">
                    <i class="bi bi-exclamation-triangle-fill me-2"></i>Xác nhận Xóa
                </h5>
                <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
            </div>
            <div class="modal-body text-center py-4">
                <i class="bi bi-trash text-danger" style="font-size: 3rem;"></i>
                <p class="mt-3 mb-1 fs-5 fw-semibold">Bạn có chắc chắn muốn xóa dự án này?</p>
                <p class="text-muted small mb-0">
                    <i class="bi bi-info-circle me-1"></i>Thao tác này không thể hoàn tác.
                </p>
                <input type="hidden" id="deleteProjectId">
            </div>
            <div class="modal-footer justify-content-center">
                <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">
                    <i class="bi bi-x me-1"></i>Hủy
                </button>
                <button type="button" class="btn btn-danger" id="confirmDeleteBtn">
                    <i class="bi bi-trash-fill me-1"></i>Xóa dự án
                </button>
            </div>
        </div>
    </div>
</div>

<%@ include file="/WEB-INF/views/admin/layout/footer.jsp" %>
<%@ include file="layout/script.jsp" %>

<!-- DataTables JS -->
<script src="https://cdn.datatables.net/1.13.4/js/jquery.dataTables.min.js"></script>
<script src="https://cdn.datatables.net/1.13.4/js/dataTables.bootstrap5.min.js"></script>
<script src="../../../admin/assets/js/projects.js"></script>