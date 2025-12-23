<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <%@ include file="/WEB-INF/views/superadmin/layout/head.jsp" %>
    <title>Quản lý dự án</title>
    <!-- DataTables CSS -->
    <link href="https://cdn.datatables.net/1.13.4/css/dataTables.bootstrap5.min.css" rel="stylesheet">
</head>
<body>
<%@ include file="/WEB-INF/views/superadmin/layout/header.jsp" %>

<main id="main" class="main">
    <div class="pagetitle">
        <h1>Quản lý dự án</h1>
        <nav>
            <ol class="breadcrumb">
                <li class="breadcrumb-item"><a href="/superadmin/index">Trang chủ</a></li>
                <li class="breadcrumb-item active">Dự án</li>
            </ol>
        </nav>
    </div>

    <section class="section">
        <div class="row">
            <div class="col-lg-12">
                <div class="card">
                    <div class="card-body">
                        <div class="d-flex justify-content-between align-items-center mt-3 mb-4">
                            <h5 class="card-title mb-0">Danh sách dự án</h5>
                            <button id="addProjectBtn" class="btn btn-success">
                                <i class="bi bi-plus-circle"></i> Thêm dự án
                            </button>
                        </div>

                        <div class="table-responsive">
                            <table id="projectTable" class="table table-striped table-hover" style="width:100%">
                                <thead>
                                <tr>
                                    <th>ID</th>
                                    <th>Tên dự án</th>
                                    <th>Chủ đầu tư</th>
                                    <th>Địa điểm</th>
                                    <th>Ngày bắt đầu</th>
                                    <th>Ngày kết thúc</th>
                                    <th>Người tạo</th>
                                    <th>Thao tác</th>
                                </tr>
                                </thead>
                                <tbody></tbody>
                            </table>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>
</main>

<!-- Modal Thêm/Sửa Dự án -->
<div class="modal fade" id="projectModal" tabindex="-1" aria-labelledby="projectModalLabel" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content">
            <div class="modal-header bg-primary">
                <h5 class="modal-title text-white" id="projectModalLabel">
                    <i class="bi bi-folder-plus"></i> Thêm Dự án Mới
                </h5>
                <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
            <div class="modal-body">
                <form id="projectForm">
                    <input type="hidden" id="projectId">

                    <div class="mb-3">
                        <label for="projectName" class="form-label">
                            Tên dự án <span class="text-danger">*</span>
                        </label>
                        <input type="text" class="form-control" id="projectName" placeholder="Nhập tên dự án" required>
                    </div>

                    <div class="mb-3">
                        <label for="projectInvestor" class="form-label">Chủ đầu tư</label>
                        <input type="text" class="form-control" id="projectInvestor" placeholder="Nhập tên chủ đầu tư">
                    </div>

                    <div class="mb-3">
                        <label for="projectLocation" class="form-label">Địa điểm</label>
                        <input type="text" class="form-control" id="projectLocation" placeholder="Nhập địa điểm dự án">
                    </div>

                    <div class="mb-3">
                        <label for="projectDescription" class="form-label">Mô tả</label>
                        <textarea class="form-control" id="projectDescription" rows="3" placeholder="Nhập mô tả về dự án"></textarea>
                    </div>

                    <div class="row">
                        <div class="col-md-6 mb-3">
                            <label for="projectStartDate" class="form-label">Ngày bắt đầu</label>
                            <input type="date" class="form-control" id="projectStartDate">
                        </div>
                        <div class="col-md-6 mb-3">
                            <label for="projectEndDate" class="form-label">Ngày kết thúc</label>
                            <input type="date" class="form-control" id="projectEndDate">
                        </div>
                    </div>
                </form>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">
                    <i class="bi bi-x-circle"></i> Đóng
                </button>
                <button type="button" class="btn btn-primary" id="saveProjectBtn">
                    <i class="bi bi-save"></i> Lưu
                </button>
            </div>
        </div>
    </div>
</div>

<!-- Modal Xác nhận Xóa -->
<div class="modal fade" id="deleteConfirmModal" tabindex="-1" aria-labelledby="deleteConfirmModalLabel" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered modal-sm">
        <div class="modal-content">
            <div class="modal-header bg-danger">
                <h5 class="modal-title text-white" id="deleteConfirmModalLabel">
                    <i class="bi bi-exclamation-triangle"></i> Xác nhận Xóa
                </h5>
                <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
            <div class="modal-body">
                <p class="mb-3">Bạn có chắc chắn muốn xóa dự án này?</p>
                <p class="text-muted small mb-0">
                    <i class="bi bi-info-circle"></i> Thao tác này không thể hoàn tác.
                </p>
                <input type="hidden" id="deleteProjectId">
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">
                    <i class="bi bi-x"></i> Hủy
                </button>
                <button type="button" class="btn btn-danger" id="confirmDeleteBtn">
                    <i class="bi bi-trash"></i> Xóa
                </button>
            </div>
        </div>
    </div>
</div>

<%@ include file="/WEB-INF/views/admin/layout/footer.jsp" %>
<!-- DataTables JS -->
<script src="https://cdn.datatables.net/1.13.4/js/jquery.dataTables.min.js"></script>
<script src="https://cdn.datatables.net/1.13.4/js/dataTables.bootstrap5.min.js"></script>
<%@ include file="layout/script.jsp"%>
<script src="../../../superadmin/superadmin.js"></script> <!-- Thêm file JS riêng nếu cần -->
</body>
</html>