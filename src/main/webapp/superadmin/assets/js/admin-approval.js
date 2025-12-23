// ================== CONFIG ==================
const API_BASE = "/api/admin/properties/approval";
const token = localStorage.getItem("accessToken");

// ================== COMMON ==================
function redirectLogin() {
    window.location.href = "/auth/login";
}

function hasAdminPermission() {
    try {
        const userStr = localStorage.getItem("user");
        if (!userStr) return false;

        const user = JSON.parse(userStr);
        const roles = user.roles || [];

        return roles.some(r =>
            r.code === "ADMIN" || r.code === "SUPERADMIN"
        );
    } catch (e) {
        console.error("Role parse error", e);
        return false;
    }
}

// ================== INIT ==================
$(document).ready(function () {
    if (!token) {
        redirectLogin();
        return;
    }

    if (!hasAdminPermission()) {
        showToast("Bạn không có quyền truy cập trang này!", "danger");
        setTimeout(() => redirectLogin(), 2000);
        return;
    }

    loadStatistics();
    loadProperties("all");

    // Tab click event
    $("#statusTabs .nav-link").on("click", function (e) {
        e.preventDefault();
        $("#statusTabs .nav-link").removeClass("active");
        $(this).addClass("active");
        const status = $(this).data("status");
        loadProperties(status);
        showToast(`Đang hiển thị bài đăng: ${getStatusLabel(status)}`, "info");
    });
});

// ================== STATISTICS ==================
function loadStatistics() {
    $.ajax({
        url: API_BASE + "/statistics",
        method: "GET",
        headers: {
            "Authorization": "Bearer " + token
        },
        success: function (res) {
            const s = res.result || {};
            $("#count-all").text(s.all || 0);
            $("#count-pending").text(s.pending || 0);
            $("#count-active").text(s.active || 0);
            $("#count-rejected").text(s.rejected || 0);
            $("#count-paused").text(s.paused || 0);
            $("#count-completed").text(s.completed || 0);
            $("#count-expired").text(s.expired || 0);
        },
        error: function (err) {
            console.error("Lỗi load statistics", err);
            showToast("Không thể tải thống kê", "danger");
        }
    });
}

// ================== LOAD LIST ==================
function loadProperties(status) {
    showLoading(true);

    let url = API_BASE + "/list";
    if (status !== "all") {
        url += "?status=" + status;
    }

    $.ajax({
        url: url,
        method: "GET",
        headers: {
            "Authorization": "Bearer " + token
        },
        success: function (res) {
            showLoading(false);
            console.log("API Response:", res);
            renderTable(res.result || []);
        },
        error: function (err) {
            showLoading(false);
            console.error("Lỗi load properties", err);
            showToast("Không thể tải danh sách bài đăng", "danger");
        }
    });
}

// ================== RENDER TABLE ==================
function renderTable(list) {
    const tbody = $("#tableBody");
    tbody.empty();

    if (!list.length) {
        tbody.append(`
            <tr>
                <td colspan="10" class="text-center text-muted py-5">
                    <i class="bi bi-inbox fs-1 d-block mb-2"></i>
                    <p class="mb-0 fw-semibold">Không có bài đăng nào</p>
                    <small class="text-muted">Thử chọn tab khác để xem thêm bài đăng</small>
                </td>
            </tr>
        `);
        return;
    }
    const reversedList = [...list].reverse();
    reversedList.forEach(p => {
        const thumb = (p.imageUrls && p.imageUrls.length > 0)
            ? p.imageUrls[0]
            : "https://via.placeholder.com/70x70/e9ecef/6c757d?text=No+Image";

        const title = p.title?.length > 60 ? p.title.substring(0, 60) + "..." : p.title;
        const statusName = p.statusName || p.approvalStatus?.name || 'unknown';
        const price = formatPrice(p.price);
        const area = p.area ? `${p.area} m²` : "N/A";
        const address = p.address && p.address.length > 40
            ? p.address.substring(0, 40) + "..."
            : p.address || "N/A";
        const date = formatDate(p.submittedDate || p.createdDate);

        tbody.append(`
            <tr data-property-id="${p.id}" data-status="${statusName}">
                <td><strong class="text-primary">#${p.id}</strong></td>
                <td>
                    <strong class="text-primary d-block mb-1">${title}</strong>
                    <small class="d-block text-muted">
                        <i class="bi bi-grid-1x2 me-1"></i>${p.categoryName || 'N/A'} | 
                        <i class="bi bi-house-door ms-2 me-1"></i>${p.typeName || 'N/A'}
                    </small>
                </td>
                <td>
                    <img src="${thumb}" 
                         class="img-thumb shadow-sm" 
                         alt="Ảnh đại diện"
                         onclick="showImageGallery(${p.id}, '${escapeHtml(p.title || '')}', ${JSON.stringify(p.imageUrls || []).replace(/'/g, "\\'")})">
                </td>
                <td class="fw-bold text-danger">${price}</td>
                <td><span class="badge bg-light text-dark border">${area}</span></td>
                <td class="text-truncate" style="max-width:150px;" title="${escapeHtml(p.fullAddress || p.address || 'N/A')}">
                    <i class="bi bi-geo-alt text-primary me-1"></i>${escapeHtml(address)}
                </td>
                <td>
                    <span class="d-block">${p.createdBy || "N/A"}</span>
                    <small class="text-muted">${p.createdByPhone || ''}</small>
                </td>
                <td><span class="badge bg-light text-dark border">${date}</span></td>
                <td>${getStatusBadge(statusName)}</td>
                <td>${getActionButtons(p, statusName)}</td>
            </tr>
        `);
    });

    // Add hover effect to rows
    $("tr[data-property-id]").hover(
        function() {
            $(this).css('background-color', '#f8f9fa');
        },
        function() {
            $(this).css('background-color', '');
        }
    );
}

// ================== STATUS BADGE ==================
function getStatusBadge(statusName) {
    if (!statusName) {
        return '<span class="badge bg-secondary">Không xác định</span>';
    }

    const status = statusName.toLowerCase().trim();
    const statusMap = {
        'pending': { class: 'bg-warning text-dark', text: 'Chờ duyệt', icon: 'clock' },
        'active': { class: 'bg-success', text: 'Đang hiển thị', icon: 'check-circle' },
        'rejected': { class: 'bg-danger', text: 'Từ chối', icon: 'x-circle' },
        'paused': { class: 'bg-secondary', text: 'Tạm dừng', icon: 'pause-circle' },
        'completed': { class: 'bg-info', text: 'Hoàn thành', icon: 'check-all' },
        'expired': { class: 'bg-dark', text: 'Hết hạn', icon: 'calendar-x' },
        'approved': { class: 'bg-success', text: 'Đã duyệt', icon: 'check-circle-fill' },
        'draft': { class: 'bg-light text-dark border', text: 'Bản nháp', icon: 'file-earmark' }
    };

    const info = statusMap[status] || { class: 'bg-secondary', text: statusName, icon: 'question-circle' };

    return `<span class="badge ${info.class} d-flex align-items-center" style="width: fit-content;">
                <i class="bi bi-${info.icon} me-1"></i>
                <span>${info.text}</span>
            </span>`;
}

// ================== ACTION BUTTONS ==================
function getActionButtons(property, statusName) {
    const id = property.id;
    const status = statusName.toLowerCase().trim();

    switch (status) {
        case "pending":
            return `
                <div class="d-flex gap-1">
                    <button class="btn btn-success btn-sm" onclick="approve(${id})" title="Phê duyệt">
                        <i class="bi bi-check-lg"></i>
                    </button>
                    <button class="btn btn-danger btn-sm" onclick="showRejectModal(${id})" title="Từ chối">
                        <i class="bi bi-x-lg"></i>
                    </button>
                    <button class="btn btn-info btn-sm" onclick="quickView(${id})" title="Xem chi tiết">
                        <i class="bi bi-eye"></i>
                    </button>
                </div>
            `;
        case "active":
            return `
                <div class="d-flex gap-1">
                    <button class="btn btn-warning btn-sm" onclick="pause(${id})" title="Tạm dừng">
                        <i class="bi bi-pause-circle"></i>
                    </button>
                    <button class="btn btn-info btn-sm" onclick="quickView(${id})" title="Xem chi tiết">
                        <i class="bi bi-eye"></i>
                    </button>
                    <button class="btn btn-outline-secondary btn-sm" onclick="copyLink(${id})" title="Copy link">
                        <i class="bi bi-link-45deg"></i>
                    </button>
                </div>
            `;
        case "paused":
            return `
                <div class="d-flex gap-1">
                    <button class="btn btn-success btn-sm" onclick="resume(${id})" title="Kích hoạt">
                        <i class="bi bi-play-circle"></i>
                    </button>
                    <button class="btn btn-info btn-sm" onclick="quickView(${id})" title="Xem chi tiết">
                        <i class="bi bi-eye"></i>
                    </button>
                </div>
            `;
        case "rejected":
            return `
                <div class="d-flex gap-1">
                    <button class="btn btn-outline-warning btn-sm" 
                            onclick="showRejectReason(
                                '${escapeHtml(property.rejectReason || "Không có lý do")}',
                                '${escapeHtml(property.rejectedBy || "N/A")}',
                                '${property.rejectedAt || ""}'
                            )">
                        <i class="bi bi-info-circle me-1"></i> Lý do
                    </button>
                    <button class="btn btn-info btn-sm" onclick="quickView(${id})" title="Xem chi tiết">
                        <i class="bi bi-eye"></i>
                    </button>
                    <button class="btn btn-outline-success btn-sm" onclick="resubmit(${id})" title="Yêu cầu duyệt lại">
                        <i class="bi bi-arrow-repeat"></i>
                    </button>
                </div>
            `;
        default:
            return `
                <div class="d-flex gap-1">
                    <button class="btn btn-info btn-sm" onclick="quickView(${id})" title="Xem chi tiết">
                        <i class="bi bi-eye"></i> Xem
                    </button>
                </div>
            `;
    }
}

// ================== IMAGE GALLERY MODAL ==================
function showImageGallery(id, title, imageUrls) {
    const images = typeof imageUrls === 'string' ? JSON.parse(imageUrls) : imageUrls;

    if (!images || images.length === 0) {
        showToast("Không có ảnh để hiển thị", "warning");
        return;
    }

    const $modal = $('#imageGalleryModal');
    $('#galleryTitle').text(title || 'Không có tiêu đề');
    $('#galleryPropertyId').text(id);

    const $container = $('#galleryContainer');
    $container.empty();

    images.forEach((url, index) => {
        $container.append(`
            <div class="col-md-4 col-sm-6 mb-3">
                <div class="card border-0 shadow-sm">
                    <img src="${url}" 
                         class="card-img-top hover-zoom" 
                         style="height: 200px; object-fit: cover; cursor: pointer;"
                         onclick="openFullImage('${url}')"
                         alt="Ảnh ${index + 1}">
                    <div class="card-body text-center p-2">
                        <small class="text-muted">Ảnh ${index + 1}/${images.length}</small>
                    </div>
                </div>
            </div>
        `);
    });

    $modal.modal('show');
}

function openFullImage(url) {
    window.open(url, '_blank');
}

// ================== QUICK VIEW MODAL ==================
function quickView(id) {
    showLoading(true);

    $.ajax({
        url: `http://localhost:8080/api/properties/get/${id}`,
        method: "GET",
        headers: { "Authorization": "Bearer " + token },
        success: function(res) {
            showLoading(false);
            const p = res.result || res;
            showQuickViewModal(p);
        },
        error: function(err) {
            showLoading(false);
            console.error("Lỗi load chi tiết:", err);
            showToast("Không thể tải thông tin chi tiết", "danger");
        }
    });
}

function showQuickViewModal(property) {
    // Basic info
    $('#modalId').text(property.id);
    $('#modalTitle').text(property.title || "N/A");
    $('#modalPrice').text(formatPrice(property.price));
    $('#modalArea').text((property.area || "N/A") + ' m²');
    $('#modalAddress').text(`${property.address || ''}, ${property.district || ''}, ${property.city || ''}`);

    // Description with reject reason if exists
    let description = property.description || 'Không có mô tả';
    if (property.rejectReason) {
        description += `<hr><div class="alert alert-warning mt-2">
            <h6 class="alert-heading"><i class="bi bi-exclamation-triangle me-2"></i>Lý do từ chối:</h6>
            <p class="mb-1">${escapeHtml(property.rejectReason)}</p>
            ${property.rejectedBy ? `<small class="text-muted">Người từ chối: ${escapeHtml(property.rejectedBy)}</small>` : ''}
        </div>`;
    }
    $('#modalDescription').html(description);

    // Images
    const $imgContainer = $('#modalImages');
    $imgContainer.empty();

    if (property.imageUrls && property.imageUrls.length > 0) {
        $('#imgCount').text(property.imageUrls.length);
        property.imageUrls.forEach((url, index) => {
            $imgContainer.append(`
                <div class="position-relative">
                    <img src="${url}" 
                         class="img-thumbnail" 
                         style="width:100px;height:100px;object-fit:cover;cursor:pointer"
                         onclick="openFullImage('${url}')"
                         alt="Ảnh ${index + 1}"
                         title="Click để xem ảnh lớn">
                    <span class="position-absolute top-0 start-0 badge bg-dark opacity-75" style="font-size: 0.6rem;">
                        ${index + 1}
                    </span>
                </div>
            `);
        });
    } else {
        $imgContainer.html('<div class="alert alert-light w-100 text-center">Không có ảnh</div>');
        $('#imgCount').text('0');
    }

    // Detailed info
    $('#quickInfo').html(`
        <div class="row g-2">
            <div class="col-6">
                <div class="border rounded p-2 bg-light">
                    <small class="text-muted d-block">Loại BĐS</small>
                    <strong>${property.typeName || 'N/A'}</strong>
                </div>
            </div>
            <div class="col-6">
                <div class="border rounded p-2 bg-light">
                    <small class="text-muted d-block">Danh mục</small>
                    <strong>${property.categoryName || 'N/A'}</strong>
                </div>
            </div>
            <div class="col-6">
                <div class="border rounded p-2 bg-light">
                    <small class="text-muted d-block">Phòng ngủ</small>
                    <strong>${property.room || 0}</strong>
                </div>
            </div>
            <div class="col-6">
                <div class="border rounded p-2 bg-light">
                    <small class="text-muted d-block">Phòng tắm</small>
                    <strong>${property.bathroom || 0}</strong>
                </div>
            </div>
            <div class="col-6">
                <div class="border rounded p-2 bg-light">
                    <small class="text-muted d-block">Hướng</small>
                    <strong>${property.direction || 'N/A'}</strong>
                </div>
            </div>
            <div class="col-6">
                <div class="border rounded p-2 bg-light">
                    <small class="text-muted d-block">Trạng thái</small>
                    <strong>${property.statusName || property.approvalStatus?.name || 'N/A'}</strong>
                </div>
            </div>
        </div>
        <div class="mt-3">
            <p class="mb-1"><i class="bi bi-person-circle me-2"></i><strong>Người đăng:</strong> ${property.createdBy || 'N/A'}</p>
            <p class="mb-1"><i class="bi bi-calendar me-2"></i><strong>Ngày đăng:</strong> ${formatDate(property.createdDate)}</p>
            <p class="mb-0"><i class="bi bi-telephone me-2"></i><strong>SĐT liên hệ:</strong> ${property.contactPhone || 'N/A'}</p>
        </div>
    `);
    $('#fullDetailLink').attr('href', `/superadmin/property-detail.jsp?id=${property.id}`);
    $('#quickViewModal').modal('show');
}

// ================== SHOW REJECT REASON ==================
function showRejectReason(reason, rejectedBy = null, rejectedAt = null) {
    const $modal = $('#rejectReasonModal');
    $('#rejectReasonText').text(reason || "Không có lý do được cung cấp");
    $('#rejectByUser').text(rejectedBy || "N/A");
    $('#rejectTime').text(rejectedAt ? formatDateTime(rejectedAt) : "N/A");

    $modal.modal('show');
}

// ================== ACTION APIs ==================
function approve(id) {
    if (!confirm(`Bạn có chắc muốn phê duyệt bài đăng #${id}?\nBài đăng sẽ được hiển thị công khai.`)) return;

    $.ajax({
        url: API_BASE + "/approve/" + id,
        method: "POST",
        headers: { "Authorization": "Bearer " + token },
        success: res => {
            showToast("Đã phê duyệt bài đăng thành công", "success");
            loadStatistics();
            const currentTab = $("#statusTabs .nav-link.active").data("status");
            loadProperties(currentTab);
        },
        error: err => {
            const msg = err.responseJSON?.message || "Lỗi phê duyệt";
            showToast(`${msg}`, "danger");
        }
    });
}

function pause(id) {
    if (!confirm(`Tạm dừng hiển thị bài đăng #${id}?\nBài đăng sẽ không hiển thị công khai nữa.`)) return;

    $.ajax({
        url: API_BASE + "/pause/" + id,
        method: "POST",
        headers: { "Authorization": "Bearer " + token },
        success: () => {
            showToast("Đã tạm dừng bài đăng", "success");
            loadStatistics();
            loadProperties("active");
        },
        error: err => {
            const msg = err.responseJSON?.message || "Lỗi tạm dừng";
            showToast(`${msg}`, "danger");
        }
    });
}

function resume(id) {
    if (!confirm(`Kích hoạt lại bài đăng #${id}?\nBài đăng sẽ được hiển thị công khai trở lại.`)) return;

    $.ajax({
        url: API_BASE + "/resume/" + id,
        method: "POST",
        headers: { "Authorization": "Bearer " + token },
        success: () => {
            showToast("Đã kích hoạt lại bài đăng", "success");
            loadStatistics();
            loadProperties("paused");
        },
        error: err => {
            const msg = err.responseJSON?.message || "Lỗi kích hoạt";
            showToast(`${msg}`, "danger");
        }
    });
}

function resubmit(id) {
    if (!confirm(`Gửi yêu cầu duyệt lại bài đăng #${id}?\nBài đăng sẽ chuyển sang trạng thái chờ duyệt.`)) return;

    $.ajax({
        url: API_BASE + "/resubmit/" + id,
        method: "POST",
        headers: { "Authorization": "Bearer " + token },
        success: () => {
            showToast("Đã gửi yêu cầu duyệt lại", "success");
            loadStatistics();
            loadProperties("rejected");
        },
        error: err => {
            const msg = err.responseJSON?.message || "Lỗi gửi yêu cầu";
            showToast(`${msg}`, "danger");
        }
    });
}

function copyLink(id) {
    const link = `${window.location.origin}/property/detail/${id}`;
    navigator.clipboard.writeText(link).then(() => {
        showToast("Đã copy link bài đăng vào clipboard", "success");
    }).catch(() => {
        prompt("Copy link sau:", link);
    });
}

// ================== REJECT MODAL ==================
function showRejectModal(id) {
    $("#rejectPropertyId").val(id);
    $("#rejectModal input[type=checkbox]").prop("checked", false);
    $("#customReason").val("");
    $('#rejectModal').modal('show');
}

function confirmReject() {
    const id = $("#rejectPropertyId").val();
    let reason = "";

    $("#rejectModal input[type=checkbox]:checked").each(function () {
        reason += "• " + $(this).parent().text().trim() + "\n";
    });

    const custom = $("#customReason").val().trim();
    if (custom) {
        if (reason) reason += "\n";
        reason += custom;
    }

    if (!reason) {
        showToast("Vui lòng chọn hoặc nhập lý do từ chối", "warning");
        return;
    }

    if (!confirm(`Bạn có chắc muốn từ chối bài đăng #${id}?\nBài đăng sẽ bị ẩn khỏi công khai.`)) return;

    $.ajax({
        url: API_BASE + "/reject/" + id,
        method: "POST",
        headers: {
            "Authorization": "Bearer " + token,
            "Content-Type": "application/json"
        },
        data: JSON.stringify({ reason }),
        success: res => {
            $('#rejectModal').modal('hide');
            showToast("Đã từ chối bài đăng", "success");
            loadStatistics();
            loadProperties("pending");
        },
        error: err => {
            const msg = err.responseJSON?.message || "Lỗi từ chối";
            showToast(`${msg}`, "danger");
        }
    });
}

// ================== HELPER FUNCTIONS ==================
function showLoading(show) {
    if (show) {
        if ($('#loadingOverlay').length === 0) {
            $('body').append(`
                <div id="loadingOverlay" style="position:fixed;top:0;left:0;width:100%;height:100%;background:rgba(255,255,255,0.8);z-index:9998;display:flex;align-items:center;justify-content:center;">
                    <div class="spinner-border text-primary" role="status">
                        <span class="visually-hidden">Loading...</span>
                    </div>
                </div>
            `);
        }
    } else {
        $('#loadingOverlay').remove();
    }
}

function showToast(message, type = 'info') {
    let toastContainer = $('#toast-container');
    if (toastContainer.length === 0) {
        $('body').append('<div id="toast-container" class="position-fixed top-0 end-0 p-3" style="z-index:9999"></div>');
        toastContainer = $('#toast-container');
    }

    const bgClassMap = {
        'success': 'bg-success',
        'danger': 'bg-danger',
        'warning': 'bg-warning',
        'info': 'bg-info'
    };
    const bgClass = bgClassMap[type] || 'bg-info';
    const iconMap = {
        'success': 'bi-check-circle',
        'danger': 'bi-x-circle',
        'warning': 'bi-exclamation-triangle',
        'info': 'bi-info-circle'
    };
    const icon = iconMap[type] || 'bi-info-circle';

    const toastHtml = `
        <div class="toast align-items-center text-white ${bgClass} border-0 shadow" role="alert">
            <div class="d-flex align-items-center">
                <div class="toast-body d-flex align-items-center">
                    <i class="bi ${icon} me-2 fs-5"></i>
                    <span>${message}</span>
                </div>
                <button type="button" class="btn-close btn-close-white me-2 m-auto" data-bs-dismiss="toast"></button>
            </div>
        </div>
    `;

    const $toast = $(toastHtml);
    toastContainer.append($toast);

    const toast = new bootstrap.Toast($toast[0], { autohide: true, delay: 3000 });
    toast.show();

    $toast.on('hidden.bs.toast', function () {
        $(this).remove();
    });
}

function formatPrice(p) {
    if (!p) return "N/A";
    const price = parseFloat(p);
    if (price >= 1e9) return (price / 1e9).toFixed(1) + " Tỷ";
    if (price >= 1e6) return (price / 1e6).toFixed(1) + " Triệu";
    return price.toLocaleString("vi-VN") + " VNĐ";
}

function formatDate(d) {
    if (!d) return "N/A";
    const date = new Date(d);
    return date.toLocaleDateString("vi-VN");
}

function formatDateTime(d) {
    if (!d) return "N/A";
    const date = new Date(d);
    return date.toLocaleString("vi-VN");
}

function escapeHtml(text) {
    if (!text) return '';
    const div = document.createElement('div');
    div.textContent = text;
    return div.innerHTML;
}

function getStatusLabel(status) {
    const labels = {
        'all': 'Tất cả',
        'pending': 'Chờ duyệt',
        'active': 'Đang hiển thị',
        'rejected': 'Bị từ chối',
        'paused': 'Tạm dừng',
        'completed': 'Hoàn thành',
        'expired': 'Hết hạn'
    };
    return labels[status] || status;
}

// ================== EXPORT FUNCTIONS ==================
window.approve = approve;
window.pause = pause;
window.resume = resume;
window.resubmit = resubmit;
window.quickView = quickView;
window.showRejectModal = showRejectModal;
window.showRejectReason = showRejectReason;
window.confirmReject = confirmReject;
window.showImageGallery = showImageGallery;
window.openFullImage = openFullImage;
window.copyLink = copyLink;