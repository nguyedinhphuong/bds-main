<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>
<html lang="vi">

<head>
    <%@include file="layout/head.jsp" %>
    <title>Quản lý người dùng - Admin</title>
    <link rel="stylesheet" href="/admin/assets/css/user.css">
</head>

<body>

<%@ include file="/WEB-INF/views/superadmin/layout/header.jsp" %>

<main id="main" class="main">
    <!-- Page Header -->
    <div class="page-header">
        <h3>
            <i class="bi bi-people-fill"></i>
            Quản lý người dùng
        </h3>
    </div>

    <!-- Stats -->
    <div class="stats-container">
        <div class="stat-card">
            <div class="stat-icon users">
                <i class="bi bi-people-fill"></i>
            </div>
            <div class="stat-value" id="customerCount">0</div>
            <div class="stat-label">Người dùng</div>
        </div>
        <div class="stat-card">
            <div class="stat-icon agents">
                <i class="bi bi-briefcase-fill"></i>
            </div>
            <div class="stat-value" id="agentCount">0</div>
            <div class="stat-label">Đại lý</div>
        </div>
    </div>

    <!-- Toolbar -->
    <div class="toolbar">
        <div class="search-box">
            <input type="text" id="searchInput" placeholder="Tìm kiếm theo tên, email, số điện thoại...">
            <i class="bi bi-search"></i>
        </div>
        <div class="filter-group">
            <button class="filter-btn active" data-filter="all">Tất cả</button>
            <button class="filter-btn" data-filter="CUSTOMER">Người dùng</button>
<%--            <button class="filter-btn" data-filter="AGENT">Đại lý</button>--%>
<%--            <button class="filter-btn" data-filter="ADMIN">Admin</button>--%>
        </div>
        <button class="btn-add-user" id="btnAddUser">
            <i class="bi bi-plus-circle-fill"></i>
            Thêm người dùng
        </button>
    </div>

    <!-- Users Grid -->
    <div class="users-grid" id="usersGrid">
        <!-- User cards will be inserted here -->
    </div>

    <!-- Empty State -->
    <div class="empty-state" id="emptyState" style="display: none;">
        <i class="bi bi-inbox"></i>
        <h3>Không tìm thấy người dùng</h3>
        <p>Thử thay đổi bộ lọc hoặc từ khóa tìm kiếm</p>
    </div>
</main>

<!-- Loading Overlay -->
<div class="loading-overlay" id="loadingOverlay">
    <div class="loading-spinner"></div>
</div>

<!-- Modal: User Detail -->
<div class="modal fade" id="userDetailModal" tabindex="-1">
    <div class="modal-dialog modal-lg">
        <div class="modal-content">
            <div class="modal-header bg-primary text-white">
                <h5 class="modal-title">
                    <i class="bi bi-person-circle me-2"></i>
                    Thông tin chi tiết
                </h5>
                <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
            </div>
            <div class="modal-body">
                <div class="row">
                    <div class="col-md-6">
                        <h6><i class="bi bi-info-circle"></i> Thông tin cơ bản</h6>
                        <div class="detail-item"><i class="bi bi-hash"></i><span>ID: <span id="detail-id"></span></span></div>
                        <div class="detail-item"><i class="bi bi-person"></i><span id="detail-name"></span></div>
                        <div class="detail-item"><i class="bi bi-envelope"></i><span id="detail-email"></span></div>
                        <div class="detail-item"><i class="bi bi-telephone"></i><span id="detail-phone"></span></div>
                        <div class="detail-item"><i class="bi bi-shield"></i><span id="detail-role"></span></div>
                        <div class="detail-item"><i class="bi bi-toggle-on"></i><span id="detail-status"></span></div>
                    </div>
                    <div class="col-md-6">
                        <h6><i class="bi bi-bar-chart"></i> Thống kê</h6>
                        <div class="detail-item"><i class="bi bi-house"></i><span>Bất động sản: 12</span></div>
                        <div class="detail-item"><i class="bi bi-cash"></i><span>Giao dịch: 5</span></div>
                        <div class="detail-item"><i class="bi bi-star"></i><span>Đánh giá: 3 (⭐4.3)</span></div>
                    </div>
                </div>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-warning btn-edit-modal">
                    <i class="bi bi-pencil"></i> Sửa
                </button>
                <button type="button" class="btn btn-danger btn-delete-modal">
                    <i class="bi bi-trash"></i> Xóa
                </button>
                <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Đóng</button>
            </div>
        </div>
    </div>
</div>

<!-- Modal: Add User -->
<div class="modal fade" id="addUserModal" tabindex="-1">
    <div class="modal-dialog modal-lg">
        <div class="modal-content">
            <div class="modal-header bg-primary text-white">
                <h5 class="modal-title">
                    <i class="bi bi-person-plus me-2"></i>
                    Thêm người dùng mới
                </h5>
                <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
            </div>
            <div class="modal-body">
                <form id="formAddUser">
                    <div class="row mb-3">
                        <div class="col-md-6">
                            <label class="form-label">Họ và tên *</label>
                            <input type="text" class="form-control" id="add-name" required>
                        </div>
                        <div class="col-md-6">
                            <label class="form-label">Email *</label>
                            <input type="email" class="form-control" id="add-email" required>
                        </div>
                    </div>
                    <div class="row mb-3">
                        <div class="col-md-6">
                            <label class="form-label">Số điện thoại</label>
                            <input type="text" class="form-control" id="add-phone">
                        </div>
                        <div class="col-md-6">
                            <label class="form-label">Vai trò *</label>
                            <select class="form-select" id="add-role" required>
                                <option value="">-- Chọn vai trò --</option>
                            </select>
                        </div>
                    </div>
                    <div class="row mb-3">
                        <div class="col-md-6">
                            <label class="form-label">Mật khẩu *</label>
                            <input type="password" class="form-control" id="add-password" required>
                        </div>
                        <div class="col-md-6">
                            <label class="form-label">Xác nhận mật khẩu *</label>
                            <input type="password" class="form-control" id="add-confirmPassword" required>
                        </div>
                    </div>
                    <button type="button" class="btn btn-sm btn-outline-primary" id="generatePassword">
                        <i class="bi bi-shuffle"></i> Tạo mật khẩu ngẫu nhiên
                    </button>
                </form>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Hủy</button>
                <button type="button" class="btn btn-primary" id="btnSaveUser">
                    <i class="bi bi-check-circle"></i> Lưu
                </button>
            </div>
        </div>
    </div>
</div>

<!-- Modal: Edit User -->
<div class="modal fade" id="editUserModal" tabindex="-1">
    <div class="modal-dialog modal-lg">
        <div class="modal-content">
            <div class="modal-header bg-warning">
                <h5 class="modal-title">
                    <i class="bi bi-pencil-square me-2"></i>
                    Chỉnh sửa người dùng
                </h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
            </div>
            <div class="modal-body">
                <form id="formEditUser">
                    <input type="hidden" id="edit-id">
                    <div class="row mb-3">
                        <div class="col-md-6">
                            <label class="form-label">Họ và tên *</label>
                            <input type="text" class="form-control" id="edit-fullName" required>
                        </div>
                        <div class="col-md-6">
                            <label class="form-label">Email *</label>
                            <input type="email" class="form-control" id="edit-email" required>
                        </div>
                    </div>
                    <div class="row mb-3">
                        <div class="col-md-6">
                            <label class="form-label">Số điện thoại</label>
                            <input type="text" class="form-control" id="edit-phone">
                        </div>
                        <div class="col-md-6">
                            <label class="form-label">Vai trò *</label>
                            <select class="form-select" id="edit-role" required>
                                <option value="">-- Chọn vai trò --</option>
                            </select>
                        </div>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Trạng thái</label>
                        <div>
                            <div class="form-check form-check-inline">
                                <input class="form-check-input" type="radio" name="edit-status" id="edit-active" value="active" checked>
                                <label class="form-check-label" for="edit-active">Hoạt động</label>
                            </div>
                            <div class="form-check form-check-inline">
                                <input class="form-check-input" type="radio" name="edit-status" id="edit-banned" value="banned">
                                <label class="form-check-label" for="edit-banned">Bị khóa</label>
                            </div>
                        </div>
                    </div>
                </form>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Hủy</button>
                <button type="button" class="btn btn-warning" id="btnUpdateUser">
                    <i class="bi bi-save"></i> Lưu thay đổi
                </button>
            </div>
        </div>
    </div>
</div>

<!-- Modal: Delete User -->
<div class="modal fade" id="deleteUserModal" tabindex="-1">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content">
            <div class="modal-header bg-danger text-white">
                <h5 class="modal-title">
                    <i class="bi bi-exclamation-triangle-fill me-2"></i>
                    Xác nhận xóa
                </h5>
                <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
            </div>
            <div class="modal-body text-center py-4">
                <i class="bi bi-trash text-danger" style="font-size: 3rem;"></i>
                <p class="mt-3 fs-5 fw-semibold">Bạn có chắc chắn muốn xóa người dùng này?</p>
                <p class="text-muted small">Hành động này không thể hoàn tác.</p>
                <hr>
                <div class="text-start">
                    <p><b>ID:</b> <span id="delete-id"></span></p>
                    <p><b>Tên:</b> <span id="delete-name"></span></p>
                    <p><b>Email:</b> <span id="delete-email"></span></p>
                </div>
            </div>
            <div class="modal-footer justify-content-center">
                <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Hủy</button>
                <button type="button" class="btn btn-danger" id="btnConfirmDelete">
                    <i class="bi bi-trash-fill"></i> Xóa người dùng
                </button>
            </div>
        </div>
    </div>
</div>

<!-- ========================================== -->
<!-- MODAL 1: CHI TIẾT NGƯỜI DÙNG -->
<!-- ========================================== -->
<div class="modal fade" id="userDetailModal" tabindex="-1" aria-labelledby="userDetailLabel" aria-hidden="true">
    <div class="modal-dialog modal-lg modal-dialog-scrollable">
        <div class="modal-content">

            <div class="modal-header bg-info text-white">
                <h5 class="modal-title" id="userDetailLabel">
                    <i class="bi bi-person-circle me-2"></i>Thông tin người dùng
                </h5>
                <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"
                        aria-label="Đóng"></button>
            </div>

            <div class="modal-body">
                <div class="row mb-3">
                    <!-- Thông tin cơ bản -->
                    <div class="col-md-6">
                        <h6><i class="bi bi-info-circle"></i> Thông tin cơ bản</h6>
                        <ul class="list-group list-group-flush small">
                            <li class="list-group-item"><b>ID:</b> <span id="detail-id">#---</span></li>
                            <li class="list-group-item"><b>Tên:</b> <span id="detail-name">---</span></li>
                            <li class="list-group-item"><b>Email:</b> <span id="detail-email">---</span></li>
                            <li class="list-group-item"><b>Điện thoại:</b> <span id="detail-phone">---</span></li>
                            <li class="list-group-item"><b>Vai trò:</b> <span id="detail-role">---</span></li>
                            <li class="list-group-item"><b>Trạng thái:</b>
                                <span id="detail-status" class="badge bg-secondary">---</span>
                            </li>
                        </ul>
                    </div>

                    <!-- Thống kê và nút hành động -->
                    <div class="col-md-6">
                        <h6><i class="bi bi-bar-chart"></i> Thống kê (Demo)</h6>
                        <ul class="list-group list-group-flush small">
                            <li class="list-group-item"><b>Bất động sản:</b> 12</li>
                            <li class="list-group-item"><b>Giao dịch:</b> 5</li>
                            <li class="list-group-item"><b>Đánh giá:</b> 3 (⭐4.3)</li>
                            <li class="list-group-item"><b>Yêu thích:</b> 89</li>
                        </ul>

                        <!-- Nút Sửa và Xóa trong modal chi tiết -->
                        <button type="button" class="btn btn-sm btn-outline-primary btn-sua mt-3" title="Sửa">
                            <i class="bi bi-pencil"></i> Sửa
                        </button>

                        <button type="button" class="btn btn-sm btn-outline-danger btn-xoa mt-3" title="Xóa">
                            <i class="bi bi-trash"></i> Xóa
                        </button>
                    </div>
                </div>

                <hr>

                <!-- Nhật ký hoạt động -->
                <h6><i class="bi bi-clock-history"></i> Nhật ký hoạt động (Demo)</h6>
                <ul class="list-group small">
                    <li class="list-group-item">2024-10-30 09:30 - Đăng nhập từ IP: 14.231.xxx.xxx</li>
                    <li class="list-group-item">2024-10-29 18:45 - Thêm bất động sản vào yêu thích</li>
                    <li class="list-group-item">2024-10-28 14:20 - Hoàn thành giao dịch #305</li>
                    <li class="list-group-item">2024-10-27 11:15 - Đánh giá bất động sản #456</li>
                </ul>
            </div>

            <div class="modal-footer">
                <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Đóng</button>
            </div>

        </div>
    </div>
</div>

<!-- ========================================== -->
<!-- MODAL 2: THÊM MỚI NGƯỜI DÙNG -->
<!-- ========================================== -->
<div class="modal fade" id="addUserModal" tabindex="-1" aria-labelledby="addUserLabel" aria-hidden="true">
    <div class="modal-dialog modal-lg modal-dialog-scrollable">
        <div class="modal-content shadow-lg border-0 rounded-4">

            <div class="modal-header bg-primary text-white">
                <h5 class="modal-title fw-semibold" id="addUserLabel">
                    <i class="bi bi-person-plus me-2"></i> Tạo mới người dùng
                </h5>
                <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"
                        aria-label="Đóng"></button>
            </div>

            <div class="modal-body px-4">
                <form id="formAddUser" class="needs-validation" novalidate>
                    <!-- Họ tên và Email -->
                    <div class="row mb-3">
                        <div class="col-md-6">
                            <label class="form-label"><i class="bi bi-person me-1"></i> Họ và tên *</label>
                            <input type="text" class="form-control" id="add-name" placeholder="Nhập họ và tên..."
                                   required>
                        </div>
                        <div class="col-md-6">
                            <label class="form-label"><i class="bi bi-envelope me-1"></i> Email *</label>
                            <input type="email" class="form-control" id="add-email" placeholder="user@example.com"
                                   required>
                        </div>
                    </div>

                    <!-- Số điện thoại và Vai trò -->
                    <div class="row mb-3">
                        <div class="col-md-6">
                            <label class="form-label"><i class="bi bi-telephone me-1"></i> Số điện thoại</label>
                            <input type="text" class="form-control" id="add-phone" placeholder="0901234567">
                        </div>
                        <div class="col-md-6">
                            <label class="form-label"><i class="bi bi-shield-lock me-1"></i> Vai trò *</label>
                            <select class="form-select" id="add-role" required>
                                <option value=""></option>
                            </select>
                        </div>
                    </div>

                    <!-- Mật khẩu và Xác nhận mật khẩu -->
                    <div class="row mb-3">
                        <div class="col-md-6">
                            <label class="form-label"><i class="bi bi-key me-1"></i> Mật khẩu *</label>
                            <div class="input-group">
                                <input type="password" class="form-control" id="add-password" placeholder="••••••••"
                                       required>
                                <button class="btn btn-outline-secondary toggle-password" type="button"
                                        data-target="#add-password">
                                    <i class="bi bi-eye"></i>
                                </button>
                            </div>
                        </div>
                        <div class="col-md-6">
                            <label class="form-label"><i class="bi bi-key-fill me-1"></i> Xác nhận mật khẩu *</label>
                            <div class="input-group">
                                <input type="password" class="form-control" id="add-confirmPassword"
                                       placeholder="••••••••" required>
                                <button class="btn btn-outline-secondary toggle-password" type="button"
                                        data-target="#add-confirmPassword">
                                    <i class="bi bi-eye"></i>
                                </button>
                            </div>
                        </div>
                    </div>

                    <!-- Nút tạo mật khẩu tự động -->
                    <div class="row mb-3">
                        <div class="col-12">
                            <button type="button" class="btn btn-sm btn-outline-primary" id="generatePassword">
                                <i class="bi bi-shuffle"></i> Tạo mật khẩu ngẫu nhiên
                            </button>
                        </div>
                    </div>
                </form>
            </div>

            <div class="modal-footer">
                <button type="button" class="btn btn-outline-secondary" data-bs-dismiss="modal">
                    <i class="bi bi-x-circle"></i> Đóng
                </button>
                <button type="button" class="btn btn-primary" id="btnSaveUser">
                    <i class="bi bi-check-circle"></i> Lưu người dùng
                </button>
            </div>

        </div>
    </div>
</div>

<!-- ========================================== -->
<!-- MODAL 3: SỬA THÔNG TIN NGƯỜI DÙNG -->
<!-- ========================================== -->
<div class="modal fade" id="editUserModal" tabindex="-1" aria-labelledby="editUserLabel" aria-hidden="true">
    <div class="modal-dialog modal-lg modal-dialog-scrollable">
        <div class="modal-content shadow-lg border-0 rounded-4">

            <div class="modal-header bg-warning text-dark">
                <h5 class="modal-title fw-semibold" id="editUserLabel">
                    <i class="bi bi-pencil-square me-2"></i> Chỉnh sửa thông tin người dùng
                </h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Đóng"></button>
            </div>

            <div class="modal-body px-4">
                <form id="formEditUser" class="needs-validation" novalidate>
                    <!-- Hidden field chứa ID người dùng -->
                    <input type="hidden" id="edit-id">

                    <!-- Họ tên và Email -->
                    <div class="row mb-3">
                        <div class="col-md-6">
                            <label class="form-label"><i class="bi bi-person me-1"></i> Họ và tên *</label>
                            <input type="text" class="form-control" id="edit-fullName" required>
                        </div>
                        <div class="col-md-6">
                            <label class="form-label"><i class="bi bi-envelope me-1"></i> Email *</label>
                            <input type="email" class="form-control" id="edit-email" required>
                        </div>
                    </div>

                    <!-- Số điện thoại và Vai trò -->
                    <div class="row mb-3">
                        <div class="col-md-6">
                            <label class="form-label"><i class="bi bi-telephone me-1"></i> Số điện thoại</label>
                            <input type="text" class="form-control" id="edit-phone">
                        </div>
                        <div class="col-md-6">
                            <label class="form-label"><i class="bi bi-shield-lock me-1"></i> Vai trò *</label>
                            <select class="form-select" id="edit-role" required>
                                <option value=""></option>
                            </select>
                        </div>
                    </div>

                    <!-- Trạng thái hoạt động -->
                    <div class="mb-3">
                        <label class="form-label"><i class="bi bi-toggle-on me-1"></i> Trạng thái tài khoản</label>
                        <div class="form-check form-check-inline">
                            <input class="form-check-input" type="radio" name="edit-status" id="edit-active"
                                   value="active" checked>
                            <label class="form-check-label" for="edit-active">
                                <i class="bi bi-check-circle text-success"></i> Hoạt động
                            </label>
                        </div>
                        <div class="form-check form-check-inline">
                            <input class="form-check-input" type="radio" name="edit-status" id="edit-banned"
                                   value="banned">
                            <label class="form-check-label" for="edit-banned">
                                <i class="bi bi-x-circle text-danger"></i> Bị khóa
                            </label>
                        </div>
                    </div>
                </form>
            </div>

            <div class="modal-footer">
                <button type="button" class="btn btn-outline-secondary" data-bs-dismiss="modal">
                    <i class="bi bi-x-circle"></i> Hủy
                </button>
                <button type="button" class="btn btn-warning text-dark" id="btnUpdateUser">
                    <i class="bi bi-save"></i> Lưu thay đổi
                </button>
            </div>

        </div>
    </div>
</div>

<!-- ========================================== -->
<!-- MODAL 4: XÓA NGƯỜI DÙNG -->
<!-- ========================================== -->
<div class="modal fade" id="deleteUserModal" tabindex="-1" aria-labelledby="deleteUserLabel" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content shadow-lg border-0 rounded-4">

            <div class="modal-header bg-danger text-white">
                <h5 class="modal-title fw-semibold" id="deleteUserLabel">
                    <i class="bi bi-exclamation-triangle-fill me-2"></i> Xác nhận xóa người dùng
                </h5>
                <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"
                        aria-label="Đóng"></button>
            </div>

            <div class="modal-body text-center py-4">
                <i class="bi bi-trash text-danger" style="font-size: 3rem;"></i>
                <p class="mt-3 mb-1 fs-5 fw-semibold">Bạn có chắc chắn muốn xóa người dùng này?</p>
                <p class="text-muted small mb-0">Hành động này không thể hoàn tác.</p>
                <hr>
                <div class="text-start">
                    <p><b>ID:</b> <span id="delete-id">#---</span></p>
                    <p><b>Tên:</b> <span id="delete-name">---</span></p>
                    <p><b>Email:</b> <span id="delete-email">---</span></p>
                </div>
            </div>

            <div class="modal-footer justify-content-center">
                <button type="button" class="btn btn-outline-secondary" data-bs-dismiss="modal">
                    <i class="bi bi-x-circle"></i> Hủy
                </button>
                <button type="button" class="btn btn-danger" id="btnConfirmDelete">
                    <i class="bi bi-trash-fill"></i> Xóa người dùng
                </button>
            </div>

        </div>
    </div>
</div>

<%@ include file="layout/footer.jsp" %>

<a href="#" class="back-to-top d-flex align-items-center justify-content-center">
    <i class="bi bi-arrow-up-short"></i>
</a>

<%@include file="layout/script.jsp" %>

</body>

<!-- Import file JavaScript xử lý logic -->
<script src="${pageContext.request.contextPath}/superadmin/assets/js/user.js"></script>

</html>