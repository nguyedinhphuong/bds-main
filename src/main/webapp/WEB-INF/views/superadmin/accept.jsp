<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="vi">
<head>
  <title>Quản lý Phê duyệt Bài đăng BĐS</title>
  <%@ include file="layout/head.jsp"%>
  <style>
    /* ========== STATUS BADGES ========== */
    .badge-pending   { background:#ffc107 !important; color:#000; }
    .badge-approved  { background:#198754 !important; }
    .badge-active    { background:#0d6efd !important; }
    .badge-rejected  { background:#dc3545 !important; }
    .badge-paused    { background:#6c757d !important; }
    .badge-completed { background:#17a2b8 !important; }
    .badge-expired   { background:#343a40 !important; }

    /* ========== IMAGE THUMBNAIL ========== */
    .img-thumb {
      width: 70px;
      height: 70px;
      object-fit: cover;
      border-radius: 6px;
      cursor: pointer;
      transition: all 0.2s;
      border: 2px solid #dee2e6;
    }
    .img-thumb:hover {
      transform: scale(1.1);
      box-shadow: 0 4px 15px rgba(0,0,0,0.2);
      border-color: #0d6efd;
    }

    /* ========== TABLE STYLES ========== */
    #approvalTable th {
      background-color: #f8f9fa;
      border-bottom: 2px solid #dee2e6;
      font-weight: 600;
      color: #495057;
    }

    #approvalTable tr:hover {
      background-color: #f8f9fa;
    }

    /* ========== ACTION BUTTONS ========== */
    .btn-group-sm .btn {
      padding: 0.25rem 0.5rem;
      font-size: 0.875rem;
    }

    .btn-group-sm .btn:hover {
      transform: translateY(-1px);
      box-shadow: 0 2px 5px rgba(0,0,0,0.1);
    }

    /* ========== TABS STYLES ========== */
    .nav-tabs .nav-link {
      color: #6c757d;
      font-weight: 500;
      border: none;
      padding: 0.75rem 1.25rem;
      transition: all 0.2s;
    }

    .nav-tabs .nav-link:hover {
      color: #0d6efd;
      background-color: rgba(13, 110, 253, 0.05);
      border-radius: 0.375rem;
    }

    .nav-tabs .nav-link.active {
      color: #0d6efd;
      background-color: rgba(13, 110, 253, 0.1);
      border-bottom: 3px solid #0d6efd;
      font-weight: 600;
    }

    /* ========== MODAL STYLES ========== */
    .modal-header {
      background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
      color: white;
    }

    .hover-zoom {
      transition: transform 0.3s;
    }

    .hover-zoom:hover {
      transform: scale(1.05);
    }

    /* ========== RESPONSIVE ========== */
    @media (max-width: 768px) {
      .table-responsive {
        border: 0;
      }

      .btn-group {
        flex-wrap: wrap;
        gap: 0.25rem;
      }

      .img-thumb {
        width: 50px;
        height: 50px;
      }
    }

    /* ========== TOAST NOTIFICATION ========== */
    #toast-container {
      z-index: 9999;
    }

    .toast {
      border-radius: 8px;
      box-shadow: 0 4px 12px rgba(0,0,0,0.15);
    }
  </style>
</head>
<body>
<%@ include file="layout/header.jsp" %>

<main id="main" class="main">
  <div class="pagetitle">
    <h1>Quản lý Phê duyệt Bài đăng Bất động sản</h1>
    <nav>
      <ol class="breadcrumb">
        <li class="breadcrumb-item"><a href="dashboard.jsp">Home</a></li>
        <li class="breadcrumb-item active">Phê duyệt bài đăng</li>
      </ol>
    </nav>
  </div>

  <section class="section">
    <div class="row">
      <div class="col-lg-12">
        <!-- ========== STATISTICS TABS ========== -->
        <ul class="nav nav-tabs mb-4" id="statusTabs">
          <li class="nav-item">
            <a class="nav-link active" data-status="all" href="#">
              Tất cả <span class="badge bg-secondary ms-1" id="count-all">0</span>
            </a>
          </li>
          <li class="nav-item">
            <a class="nav-link" data-status="pending" href="#">
              Chờ duyệt <span class="badge bg-warning text-dark ms-1" id="count-pending">0</span>
            </a>
          </li>
          <li class="nav-item">
            <a class="nav-link" data-status="active" href="#">
              Đang hiển thị <span class="badge bg-primary ms-1" id="count-active">0</span>
            </a>
          </li>
          <li class="nav-item">
            <a class="nav-link" data-status="rejected" href="#">
              Bị từ chối <span class="badge bg-danger ms-1" id="count-rejected">0</span>
            </a>
          </li>
          <li class="nav-item">
            <a class="nav-link" data-status="paused" href="#">
              Tạm dừng <span class="badge bg-secondary ms-1" id="count-paused">0</span>
            </a>
          </li>
          <li class="nav-item">
            <a class="nav-link" data-status="completed" href="#">
              Hoàn thành <span class="badge bg-info ms-1" id="count-completed">0</span>
            </a>
          </li>
          <li class="nav-item">
            <a class="nav-link" data-status="expired" href="#">
              Hết hạn <span class="badge bg-dark ms-1" id="count-expired">0</span>
            </a>
          </li>
        </ul>

        <!-- ========== PROPERTIES TABLE ========== -->
        <div class="card shadow-sm">
          <div class="card-body pt-3">
            <div class="table-responsive">
              <table class="table table-hover align-middle" id="approvalTable">
                <thead class="table-light">
                <tr>
                  <th width="4%">#</th>
                  <th width="22%">Tiêu đề & Thông tin nhanh</th>
                  <th width="8%">Ảnh</th>
                  <th width="9%">Giá</th>
                  <th width="7%">DT</th>
                  <th width="18%">Địa chỉ</th>
                  <th width="10%">Người đăng</th>
                  <th width="9%">Ngày đăng</th>
                  <th width="8%">Trạng thái</th>
                  <th width="15%">Hành động</th>
                </tr>
                </thead>
                <tbody id="tableBody">
                <!-- Dynamic content will be loaded here -->
                </tbody>
              </table>
            </div>
          </div>
        </div>
      </div>
    </div>
  </section>
</main>

<!-- ========== MODAL: IMAGE GALLERY ========== -->
<div class="modal fade" id="imageGalleryModal" tabindex="-1">
  <div class="modal-dialog modal-xl">
    <div class="modal-content">
      <div class="modal-header">
        <h5 class="modal-title">
          <i class="bi bi-images me-2"></i>
          Thư viện ảnh - <span id="galleryTitle"></span>
          <small class="text-muted">(#<span id="galleryPropertyId"></span>)</small>
        </h5>
        <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
      </div>
      <div class="modal-body">
        <div class="row" id="galleryContainer"></div>
      </div>
      <div class="modal-footer">
        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Đóng</button>
      </div>
    </div>
  </div>
</div>

<!-- ========== MODAL: REJECT REASON ========== -->
<div class="modal fade" id="rejectReasonModal" tabindex="-1">
  <div class="modal-dialog modal-dialog-centered">
    <div class="modal-content">
      <div class="modal-header bg-warning text-white">
        <h5 class="modal-title"><i class="bi bi-exclamation-triangle me-2"></i>Lý do từ chối</h5>
        <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
      </div>
      <div class="modal-body">
        <div class="alert alert-warning">
          <i class="bi bi-info-circle me-2"></i>
          Bài đăng này đã bị từ chối với lý do sau:
        </div>
        <div class="border rounded p-3 bg-light" style="max-height: 300px; overflow-y: auto;">
          <p id="rejectReasonText" class="mb-0" style="white-space: pre-line;"></p>
        </div>
        <small class="text-muted mt-2 d-block">
          <i class="bi bi-person-circle me-1"></i>
          Người từ chối: <span id="rejectByUser">N/A</span> |
          <i class="bi bi-clock-history ms-3 me-1"></i>
          Thời gian: <span id="rejectTime">N/A</span>
        </small>
      </div>
      <div class="modal-footer">
        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Đóng</button>
      </div>
    </div>
  </div>
</div>

<!-- ========== MODAL: REJECT PROPERTY ========== -->
<div class="modal fade" id="rejectModal" tabindex="-1">
  <div class="modal-dialog modal-dialog-centered">
    <div class="modal-content">
      <div class="modal-header bg-danger text-white">
        <h5 class="modal-title"><i class="bi bi-x-circle me-2"></i>Từ chối bài đăng</h5>
        <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
      </div>
      <div class="modal-body">
        <input type="hidden" id="rejectPropertyId">
        <div class="mb-3">
          <p class="text-muted">Chọn lý do từ chối (có thể chọn nhiều):</p>
          <div class="form-check mb-2">
            <input class="form-check-input" type="checkbox" id="r1">
            <label class="form-check-label" for="r1">Không đủ 3 ảnh thực tế rõ nét</label>
          </div>
          <div class="form-check mb-2">
            <input class="form-check-input" type="checkbox" id="r2">
            <label class="form-check-label" for="r2">Tiêu đề chứa SĐT, email hoặc từ cấm</label>
          </div>
          <div class="form-check mb-2">
            <input class="form-check-input" type="checkbox" id="r3">
            <label class="form-check-label" for="r3">Giá để 0đ hoặc không hợp lý</label>
          </div>
          <div class="form-check mb-2">
            <input class="form-check-input" type="checkbox" id="r4">
            <label class="form-check-label" for="r4">Địa chỉ không cụ thể</label>
          </div>
          <div class="form-check mb-2">
            <input class="form-check-input" type="checkbox" id="r5">
            <label class="form-check-label" for="r5">Nội dung mô tả quá ngắn hoặc copy</label>
          </div>
          <div class="form-check mb-2">
            <input class="form-check-input" type="checkbox" id="r6">
            <label class="form-check-label" for="r6">Chứa link website/FB/Zalo bên ngoài</label>
          </div>
        </div>
        <div class="mt-3">
          <label class="form-label fw-semibold">Lý do chi tiết khác</label>
          <textarea class="form-control" id="customReason" rows="3"
                    placeholder="Nhập lý do chi tiết (nếu có)"></textarea>
        </div>
      </div>
      <div class="modal-footer">
        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Hủy</button>
        <button type="button" class="btn btn-danger" onclick="confirmReject()">
          <i class="bi bi-check-circle me-1"></i>Xác nhận từ chối
        </button>
      </div>
    </div>
  </div>
</div>

<!-- ========== MODAL: QUICK VIEW ========== -->
<div class="modal fade" id="quickViewModal" tabindex="-1">
  <div class="modal-dialog modal-lg">
    <div class="modal-content">
      <div class="modal-header bg-primary text-white">
        <h5 class="modal-title">
          <i class="bi bi-eye me-2"></i>Xem nhanh bài đăng #<span id="modalId"></span>
        </h5>
        <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
      </div>
      <div class="modal-body">
        <div class="row">
          <div class="col-md-6">
            <h6 class="fw-bold mb-3">
              <i class="bi bi-images me-2"></i>
              Ảnh thực tế (<span id="imgCount">0</span> ảnh)
            </h6>
            <div id="modalImages" class="d-flex flex-wrap gap-2 mb-3"></div>
          </div>
          <div class="col-md-6">
            <h6 class="fw-bold mb-3">
              <i class="bi bi-info-circle me-2"></i>Thông tin chính
            </h6>
            <div id="quickInfo" class="mb-3"></div>
          </div>
        </div>
        <hr>
        <div class="row">
          <div class="col-12">
            <h6 class="fw-bold mb-2"><i class="bi bi-file-text me-2"></i>Tiêu đề</h6>
            <p class="text-primary fw-semibold" id="modalTitle"></p>

            <h6 class="fw-bold mb-2"><i class="bi bi-cash-stack me-2"></i>Giá & Diện tích</h6>
            <p>
              <span class="badge bg-danger me-2" id="modalPrice"></span>
              <span class="badge bg-info" id="modalArea"></span>
            </p>

            <h6 class="fw-bold mb-2"><i class="bi bi-geo-alt me-2"></i>Địa chỉ</h6>
            <p id="modalAddress"></p>

            <h6 class="fw-bold mb-2"><i class="bi bi-card-text me-2"></i>Mô tả</h6>
            <div id="modalDescription" style="max-height:200px; overflow-y:auto;"
                 class="border rounded p-3 bg-light"></div>
          </div>
        </div>
      </div>
      <div class="modal-footer">
        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Đóng</button>
        <a href="#" id="fullDetailLink" class="btn btn-primary" target="_blank">
          <i class="bi bi-box-arrow-up-right me-1"></i>Xem chi tiết đầy đủ
        </a>
      </div>
    </div>
  </div>
</div>

<%@ include file="layout/footer.jsp"%>
<%@ include file="layout/script.jsp"%>

<script src="../../../superadmin/assets/js/admin-approval.js"></script>
</body>
</html>