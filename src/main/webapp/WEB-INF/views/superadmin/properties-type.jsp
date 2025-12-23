<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="vi">

<head>
    <title>Quản lý loại bất động sản</title>
    <%@ include file="layout/head.jsp" %>
</head>

<body>

<%@ include file="layout/header.jsp" %>

<main id="main" class="main">

    <div class="pagetitle mb-4">
        <h1 class="fw-bold text-primary">Loại bất động sản</h1>
        <p class="text-muted">Quản lý các loại bất động sản trong hệ thống</p>
    </div>

    <section class="section">
        <div class="d-flex justify-content-between align-items-center mb-4">
            <div class="d-flex align-items-center">
                <div class="input-group me-3" style="max-width: 300px;">
                    <span class="input-group-text bg-light border-end-0">
                        <i class="bi bi-search text-muted"></i>
                    </span>
                    <input type="text" class="form-control border-start-0" placeholder="Tìm kiếm...">
                </div>
            </div>
            <button class="btn btn-primary shadow-sm" data-bs-toggle="modal" data-bs-target="#addCategoryModal">
                <i class="bi bi-plus-circle me-1"></i> Thêm mới
            </button>
        </div>

        <!-- Thống kê nhanh -->
        <div class="row mb-4">
            <div class="col-xl-3 col-md-6">
                <div class="card info-card">
                    <div class="card-body">
                        <h5 class="card-title">Tổng loại</h5>
                        <div class="d-flex align-items-center">
                            <div class="card-icon rounded-circle d-flex align-items-center justify-content-center bg-primary">
                                <i class="bi bi-house text-white"></i>
                            </div>
                            <div class="ps-3">
                                <h6>8</h6>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            <div class="col-xl-3 col-md-6">
                <div class="card info-card">
                    <div class="card-body">
                        <h5 class="card-title">Đã cập nhật</h5>
                        <div class="d-flex align-items-center">
                            <div class="card-icon rounded-circle d-flex align-items-center justify-content-center bg-success">
                                <i class="bi bi-arrow-clockwise text-white"></i>
                            </div>
                            <div class="ps-3">
                                <h6>5</h6>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            <div class="col-xl-3 col-md-6">
                <div class="card info-card">
                    <div class="card-body">
                        <h5 class="card-title">Mới thêm</h5>
                        <div class="d-flex align-items-center">
                            <div class="card-icon rounded-circle d-flex align-items-center justify-content-center bg-warning">
                                <i class="bi bi-plus-square text-white"></i>
                            </div>
                            <div class="ps-3">
                                <h6>2</h6>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            <div class="col-xl-3 col-md-6">
                <div class="card info-card">
                    <div class="card-body">
                        <h5 class="card-title">Đang hoạt động</h5>
                        <div class="d-flex align-items-center">
                            <div class="card-icon rounded-circle d-flex align-items-center justify-content-center bg-info">
                                <i class="bi bi-check-circle text-white"></i>
                            </div>
                            <div class="ps-3">
                                <h6>8</h6>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <!-- Danh sách loại dạng bảng -->
        <div class="card">
            <div class="card-body">
                <h5 class="card-title">Danh sách loại bất động sản</h5>

                <div class="table-responsive">
                    <table class="table table-hover">
                        <thead>
                        <tr>
                            <th scope="col">#</th>
                            <th scope="col">Tên loại</th>
                            <th scope="col">Mô tả</th>
                            <th scope="col">Ngày tạo</th>
                            <th scope="col">Cập nhật</th>
                            <th scope="col" class="text-center">Thao tác</th>
                        </tr>
                        </thead>
                        <tbody>
                        <tr>
                            <th scope="row">1</th>
                            <td>
                                <div class="d-flex align-items-center">
                                    <i class="bi bi-building text-primary me-2"></i>
                                    Căn hộ / Chung cư
                                </div>
                            </td>
                            <td>Các căn hộ và chung cư cao cấp trong khu đô thị</td>
                            <td>2024-10-01</td>
                            <td>2025-01-15</td>
                            <td class="text-center">
                                <button class="btn btn-sm btn-outline-warning me-1" data-bs-toggle="modal" data-bs-target="#editCategoryModal">
                                    <i class="bi bi-pencil"></i>
                                </button>
                                <button class="btn btn-sm btn-outline-danger" data-bs-toggle="modal" data-bs-target="#deleteCategoryModal">
                                    <i class="bi bi-trash"></i>
                                </button>
                            </td>
                        </tr>
                        <tr>
                            <th scope="row">2</th>
                            <td>
                                <div class="d-flex align-items-center">
                                    <i class="bi bi-house-door text-success me-2"></i>
                                    Nhà ở
                                </div>
                            </td>
                            <td>Nhà ở riêng lẻ, nhà phố và biệt thự đơn lập</td>
                            <td>2024-09-28</td>
                            <td>2025-03-12</td>
                            <td class="text-center">
                                <button class="btn btn-sm btn-outline-warning me-1" data-bs-toggle="modal" data-bs-target="#editCategoryModal">
                                    <i class="bi bi-pencil"></i>
                                </button>
                                <button class="btn btn-sm btn-outline-danger" data-bs-toggle="modal" data-bs-target="#deleteCategoryModal">
                                    <i class="bi bi-trash"></i>
                                </button>
                            </td>
                        </tr>
                        <tr>
                            <th scope="row">3</th>
                            <td>
                                <div class="d-flex align-items-center">
                                    <i class="bi bi-geo-alt text-info me-2"></i>
                                    Đất nền
                                </div>
                            </td>
                            <td>Đất nền dự án và đất thổ cư phân lô</td>
                            <td>2024-08-20</td>
                            <td>2025-02-05</td>
                            <td class="text-center">
                                <button class="btn btn-sm btn-outline-warning me-1" data-bs-toggle="modal" data-bs-target="#editCategoryModal">
                                    <i class="bi bi-pencil"></i>
                                </button>
                                <button class="btn btn-sm btn-outline-danger" data-bs-toggle="modal" data-bs-target="#deleteCategoryModal">
                                    <i class="bi bi-trash"></i>
                                </button>
                            </td>
                        </tr>
                        <tr>
                            <th scope="row">4</th>
                            <td>
                                <div class="d-flex align-items-center">
                                    <i class="bi bi-house-heart text-danger me-2"></i>
                                    Biệt thự
                                </div>
                            </td>
                            <td>Biệt thự sang trọng, cao cấp và đẳng cấp</td>
                            <td>2024-07-10</td>
                            <td>2025-03-01</td>
                            <td class="text-center">
                                <button class="btn btn-sm btn-outline-warning me-1" data-bs-toggle="modal" data-bs-target="#editCategoryModal">
                                    <i class="bi bi-pencil"></i>
                                </button>
                                <button class="btn btn-sm btn-outline-danger" data-bs-toggle="modal" data-bs-target="#deleteCategoryModal">
                                    <i class="bi bi-trash"></i>
                                </button>
                            </td>
                        </tr>
                        </tbody>
                    </table>
                </div>

                <!-- Phân trang -->
                <nav aria-label="Page navigation">
                    <ul class="pagination justify-content-center">
                        <li class="page-item disabled">
                            <a class="page-link" href="#" tabindex="-1" aria-disabled="true">Trước</a>
                        </li>
                        <li class="page-item active"><a class="page-link" href="#">1</a></li>
                        <li class="page-item"><a class="page-link" href="#">2</a></li>
                        <li class="page-item">
                            <a class="page-link" href="#">Tiếp</a>
                        </li>
                    </ul>
                </nav>
            </div>
        </div>
    </section>

</main>

<!-- Modal Thêm Loại Mới -->
<div class="modal fade" id="addCategoryModal" tabindex="-1" aria-labelledby="addCategoryModalLabel" aria-hidden="true">
    <div class="modal-dialog modal-lg">
        <div class="modal-content">
            <div class="modal-header bg-primary text-white">
                <h5 class="modal-title" id="addCategoryModalLabel">
                    <i class="bi bi-plus-circle me-2"></i>Thêm Loại Bất Động Sản Mới
                </h5>
                <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
            <div class="modal-body">
                <form id="addCategoryForm">
                    <div class="row">
                        <div class="col-md-6 mb-3">
                            <label for="categoryName" class="form-label">Tên loại <span class="text-danger">*</span></label>
                            <input type="text" class="form-control" id="categoryName" placeholder="Nhập tên loại bất động sản" required>
                        </div>
                        <div class="col-md-6 mb-3">
                            <label for="categoryIcon" class="form-label">Biểu tượng</label>
                            <select class="form-select" id="categoryIcon">
                                <option value="bi-building">🏢 Căn hộ/Chung cư</option>
                                <option value="bi-house-door">🏠 Nhà ở</option>
                                <option value="bi-geo-alt">📍 Đất nền</option>
                                <option value="bi-house-heart">🏡 Biệt thự</option>
                                <option value="bi-building-check">🏢 Văn phòng</option>
                                <option value="bi-shop">🏪 Shophouse</option>
                                <option value="bi-truck-front">🏭 Kho xưởng</option>
                                <option value="bi-tree">🌳 Đất nông nghiệp</option>
                            </select>
                        </div>
                    </div>

                    <div class="mb-3">
                        <label for="categoryDescription" class="form-label">Mô tả</label>
                        <textarea class="form-control" id="categoryDescription" rows="3" placeholder="Nhập mô tả cho loại bất động sản"></textarea>
                    </div>

                    <div class="row">
                        <div class="col-md-6 mb-3">
                            <label for="createDate" class="form-label">Ngày tạo</label>
                            <input type="date" class="form-control" id="createDate">
                        </div>
                        <div class="col-md-6 mb-3">
                            <label for="updateDate" class="form-label">Ngày cập nhật</label>
                            <input type="date" class="form-control" id="updateDate">
                        </div>
                    </div>

                    <div class="mb-3">
                        <div class="form-check form-switch">
                            <input class="form-check-input" type="checkbox" id="categoryStatus" checked>
                            <label class="form-check-label" for="categoryStatus">Kích hoạt loại bất động sản</label>
                        </div>
                    </div>
                </form>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Hủy bỏ</button>
                <button type="button" class="btn btn-primary" onclick="saveCategory()">Lưu lại</button>
            </div>
        </div>
    </div>
</div>

<!-- Modal Chỉnh Sửa Loại -->
<div class="modal fade" id="editCategoryModal" tabindex="-1" aria-labelledby="editCategoryModalLabel" aria-hidden="true">
    <div class="modal-dialog modal-lg">
        <div class="modal-content">
            <div class="modal-header bg-warning text-dark">
                <h5 class="modal-title" id="editCategoryModalLabel">
                    <i class="bi bi-pencil-square me-2"></i>Chỉnh Sửa Loại Bất Động Sản
                </h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
            <div class="modal-body">
                <form id="editCategoryForm">
                    <div class="row">
                        <div class="col-md-6 mb-3">
                            <label for="editCategoryName" class="form-label">Tên loại <span class="text-danger">*</span></label>
                            <input type="text" class="form-control" id="editCategoryName" value="Căn hộ / Chung cư" required>
                        </div>
                        <div class="col-md-6 mb-3">
                            <label for="editCategoryIcon" class="form-label">Biểu tượng</label>
                            <select class="form-select" id="editCategoryIcon">
                                <option value="bi-building" selected>🏢 Căn hộ/Chung cư</option>
                                <option value="bi-house-door">🏠 Nhà ở</option>
                                <option value="bi-geo-alt">📍 Đất nền</option>
                                <option value="bi-house-heart">🏡 Biệt thự</option>
                                <option value="bi-building-check">🏢 Văn phòng</option>
                                <option value="bi-shop">🏪 Shophouse</option>
                                <option value="bi-truck-front">🏭 Kho xưởng</option>
                                <option value="bi-tree">🌳 Đất nông nghiệp</option>
                            </select>
                        </div>
                    </div>

                    <div class="mb-3">
                        <label for="editCategoryDescription" class="form-label">Mô tả</label>
                        <textarea class="form-control" id="editCategoryDescription" rows="3">Các căn hộ và chung cư cao cấp trong khu đô thị</textarea>
                    </div>

                    <div class="row">
                        <div class="col-md-6 mb-3">
                            <label for="editCreateDate" class="form-label">Ngày tạo</label>
                            <input type="date" class="form-control" id="editCreateDate" value="2024-10-01">
                        </div>
                        <div class="col-md-6 mb-3">
                            <label for="editUpdateDate" class="form-label">Ngày cập nhật</label>
                            <input type="date" class="form-control" id="editUpdateDate" value="2025-01-15">
                        </div>
                    </div>

                    <div class="mb-3">
                        <div class="form-check form-switch">
                            <input class="form-check-input" type="checkbox" id="editCategoryStatus" checked>
                            <label class="form-check-label" for="editCategoryStatus">Kích hoạt loại bất động sản</label>
                        </div>
                    </div>
                </form>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Hủy bỏ</button>
                <button type="button" class="btn btn-warning text-white" onclick="updateCategory()">Cập nhật</button>
            </div>
        </div>
    </div>
</div>

<!-- Modal Xóa Loại -->
<div class="modal fade" id="deleteCategoryModal" tabindex="-1" aria-labelledby="deleteCategoryModalLabel" aria-hidden="true">
    <div class="modal-dialog">
        <div class="modal-content">
            <div class="modal-header bg-danger text-white">
                <h5 class="modal-title" id="deleteCategoryModalLabel">
                    <i class="bi bi-exclamation-triangle me-2"></i>Xác Nhận Xóa
                </h5>
                <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
            <div class="modal-body">
                <div class="text-center">
                    <i class="bi bi-trash text-danger display-4 mb-3"></i>
                    <h5 class="fw-bold">Bạn có chắc chắn muốn xóa?</h5>
                    <p class="text-muted">Loại bất động sản "<strong>Căn hộ / Chung cư</strong>" sẽ bị xóa vĩnh viễn khỏi hệ thống. Hành động này không thể hoàn tác.</p>
                </div>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Hủy bỏ</button>
                <button type="button" class="btn btn-danger" onclick="deleteCategory()">Xóa</button>
            </div>
        </div>
    </div>
</div>

<%@ include file="layout/footer.jsp" %>
<%@ include file="layout/script.jsp" %>

<style>
    .info-card {
        border-radius: 8px;
        border: none;
        box-shadow: 0 2px 6px rgba(0, 0, 0, 0.05);
        transition: all 0.3s ease;
    }

    .info-card:hover {
        transform: translateY(-3px);
        box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
    }

    .info-card .card-icon {
        display: flex;
        align-items: center;
        justify-content: center;
        width: 50px;
        height: 50px;
        font-size: 1.2rem;
        color: white;
        border-radius: 8px;
    }

    .info-card .card-title {
        font-size: 0.9rem;
        font-weight: 600;
        color: #6c757d;
        margin-bottom: 15px;
    }

    .info-card h6 {
        font-size: 1.3rem;
        font-weight: 700;
        color: #012970;
        margin-bottom: 0;
    }

    .table th {
        background-color: #f8f9fa;
        border-top: none;
        font-weight: 600;
        color: #495057;
    }

    .table td {
        vertical-align: middle;
    }

    .card {
        border-radius: 10px;
        border: none;
        box-shadow: 0 4px 12px rgba(0, 0, 0, 0.05);
    }

    .card-title {
        color: #2c3e50;
        font-weight: 600;
    }

    .modal-header {
        border-bottom: 1px solid #dee2e6;
    }

    .modal-footer {
        border-top: 1px solid #dee2e6;
    }
</style>

<script>
    // Hàm lưu loại mới
    function saveCategory() {
        // Lấy dữ liệu từ form
        const name = document.getElementById('categoryName').value;
        const description = document.getElementById('categoryDescription').value;

        // Kiểm tra dữ liệu
        if (!name) {
            alert('Vui lòng nhập tên loại bất động sản');
            return;
        }

        console.log('Đang lưu loại mới:', { name, description });
        alert('Đã thêm loại bất động sản mới thành công!');


        const modal = bootstrap.Modal.getInstance(document.getElementById('addCategoryModal'));
        modal.hide();

        document.getElementById('addCategoryForm').reset();

    }

    // Hàm cập nhật loại
    function updateCategory() {
        // Lấy dữ liệu từ form
        const name = document.getElementById('editCategoryName').value;
        const description = document.getElementById('editCategoryDescription').value;

        // Kiểm tra dữ liệu
        if (!name) {
            alert('Vui lòng nhập tên loại bất động sản');
            return;
        }

        // Thực hiện cập nhật dữ liệu (có thể gửi AJAX request ở đây)
        console.log('Đang cập nhật loại:', { name, description });

        // Hiển thị thông báo thành công
        alert('Đã cập nhật loại bất động sản thành công!');

        // Đóng modal
        const modal = bootstrap.Modal.getInstance(document.getElementById('editCategoryModal'));
        modal.hide();

        // Có thể reload trang hoặc cập nhật bảng ở đây
    }

    // Hàm xóa loại
    function deleteCategory() {
        console.log('Đang xóa loại bất động sản');

        alert('Đã xóa loại bất động sản thành công!');

        const modal = bootstrap.Modal.getInstance(document.getElementById('deleteCategoryModal'));
        modal.hide();

    }

    document.addEventListener('DOMContentLoaded', function() {
        const today = new Date().toISOString().split('T')[0];
        document.getElementById('createDate').value = today;
        document.getElementById('updateDate').value = today;
    });
</script>

</body>
</html>