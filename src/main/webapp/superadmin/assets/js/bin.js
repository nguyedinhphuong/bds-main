$(document).ready(function() {
    loadDeletedProperties();

    $("#selectAllCheckbox").on("change", function() {
        $(".item-checkbox").prop("checked", this.checked);
        updateSelectedCount();
    });

    $(document).on("change", ".item-checkbox", function() {
        updateSelectedCount();
        const total = $(".item-checkbox").length;
        const checked = $(".item-checkbox:checked").length;
        $("#selectAllCheckbox").prop("checked", total === checked && total > 0);
    });

    $("#btnRestoreSelected").on("click", function() {
        const selectedIds = getSelectedIds();
        if (selectedIds.length === 0) {
            alert("Vui lòng chọn ít nhất một mục!");
            return;
        }
        if (confirm(`Bạn có chắc muốn khôi phục ${selectedIds.length} mục đã chọn?`)) {
            restoreMultiple(selectedIds);
        }
    });

    $("#btnDeleteSelected").on("click", function() {
        const selectedIds = getSelectedIds();
        if (selectedIds.length === 0) {
            alert("Vui lòng chọn ít nhất một mục!");
            return;
        }
        if (confirm(`⚠️ CẢNH BÁO: Bạn có chắc muốn xóa vĩnh viễn ${selectedIds.length} mục?\nHành động này KHÔNG THỂ hoàn tác!`)) {
            permanentDeleteMultiple(selectedIds);
        }
    });

    function updateSelectedCount() {
        const count = $(".item-checkbox:checked").length;
        $("#selectedCount").text(count);
        $("#btnRestoreSelected, #btnDeleteSelected").prop("disabled", count === 0);
    }

    function getSelectedIds() {
        const ids = [];
        $(".item-checkbox:checked").each(function() {
            ids.push(parseInt($(this).data("id")));
        });
        return ids;
    }
});

function loadDeletedProperties() {
    $.ajax({
        url: "http://localhost:8080/api/bin/lists",
        method: "GET",
        headers: {
            "Authorization": `Bearer ${localStorage.getItem("accessToken")}`
        },
        success: function(response) {
            console.log("API response:", response);
            const items = response.result;

            if (!items || items.length === 0) {
                $("#deletedItemsTable").html("");
                $("#emptyState").show();
                $("#paginationSection").hide();
                return;
            }

            $("#emptyState").hide();
            $("#paginationSection").show();

            let rows = "";
            $.each(items, function(index, item) {
                const id = item.id;
                const thumb = item.thumbnailUrl || "https://via.placeholder.com/64";
                const category = item.categoryName || "—";
                const price = item.price ? item.price.toLocaleString("vi-VN") + " đ" : "—";
                const deletedDate = item.deletedDate ? new Date(item.deletedDate).toLocaleDateString("vi-VN") : "—";

                // === HIỂN THỊ TRẠNG THÁI DUYỆT (approvalStatus) ===
                let statusBadge = '<span class="chip">Không xác định</span>';

                if (item.approvalStatusName) {
                    const normalized = item.approvalStatusName.toLowerCase().trim();
                    const statusMap = {
                        'pending':   { text: 'Chờ duyệt',     class: 'chip warning' },
                        'approved':  { text: 'Đã duyệt',     class: 'chip success' },
                        'rejected':  { text: 'Từ chối',      class: 'chip danger' },
                        'active':    { text: 'Đang hiển thị', class: 'chip success' },
                        'paused':    { text: 'Tạm dừng',     class: 'chip' },
                        'completed': { text: 'Hoàn thành',   class: 'chip primary' },
                        'expired':   { text: 'Hết hạn',      class: 'chip danger' }
                    };

                    const config = statusMap[normalized] || { text: item.approvalStatusName, class: 'chip' };
                    statusBadge = `<span class="${config.class}">${config.text}</span>`;
                }

                let daysChip = '';
                if (item.daysRemaining != null) {
                    const daysText = `Còn ${item.daysRemaining} ngày`;
                    const daysClass = item.daysRemaining <= 7 ? "chip danger" : "chip warning";
                    daysChip = `<span class="${daysClass} ms-2">${daysText}</span>`;
                }

                rows += `
                    <tr>
                        <td>
                            <input type="checkbox" class="checkbox-material item-checkbox" data-id="${id}">
                        </td>
                        <td>
                            <div class="property-info">
                                <img src="${thumb}" alt="${item.title}" class="property-thumbnail" data-id="${id}" style="cursor: pointer;">
                                <div>
                                    <div class="property-title">${item.title}</div>
                                    <div class="property-id">#${id}</div>
                                </div>
                            </div>
                        </td>
                        <td>${category}</td>
                        <td>${item.district || ''}, ${item.city || ''}</td>
                        <td>${price}</td>
                        <td>${item.deletedBy || "—"}</td>
                        <td>${deletedDate}</td>
                        <td>
                            ${statusBadge}
                            ${daysChip}
                        </td>
                        <td style="text-align: center;">
                            <button class="btn-icon primary" onclick="viewDeletedProperty(${id})" title="Xem chi tiết">
                                <i class="bi bi-eye"></i>
                            </button>
                            <button class="btn-icon success" onclick="restoreSingle(${id})" title="Khôi phục">
                                <i class="bi bi-arrow-counterclockwise"></i>
                            </button>
                            <button class="btn-icon danger" onclick="confirmPermanentDelete(${id})" title="Xóa vĩnh viễn">
                                <i class="bi bi-trash3"></i>
                            </button>
                        </td>
                    </tr>
                `;
            });

            $("#deletedItemsTable").html(rows);

            // Gắn sự kiện click cho thumbnail để xem ảnh
            $(".property-thumbnail").on("click", function() {
                const propertyId = $(this).data("id");
                viewPropertyImages(propertyId);
            });

            const total = items.length;
            $("#paginationInfo").html(`Hiển thị 1-${total} của ${total} mục`);
        },
        error: function(xhr) {
            console.error("Error loading bin:", xhr);
            if (xhr.status === 403) {
                alert("Bạn không có quyền truy cập thùng rác!");
            } else if (xhr.status === 401) {
                alert("Phiên đăng nhập đã hết hạn. Vui lòng đăng nhập lại!");
                window.location.href = "/login";
            } else {
                alert("Lỗi khi tải dữ liệu thùng rác!");
            }
        }
    });
}

// Xem chi tiết bất động sản đã xóa
function viewDeletedProperty(id) {
    $.ajax({
        url: `http://localhost:8080/api/properties/${id}`,
        method: "GET",
        headers: {
            "Authorization": `Bearer ${localStorage.getItem("accessToken")}`
        },
        success: function(response) {
            const property = response.result;
            displayPropertyModal(property);
        },
        error: function(xhr) {
            console.error("Error loading property:", xhr);
            alert("Không thể tải thông tin bất động sản!");
        }
    });
}

// Hiển thị modal xem chi tiết (tương tự properties.jsp)
function displayPropertyModal(property) {
    // Cập nhật carousel
    const carouselInner = $("#propertyCarousel .carousel-inner");
    const carouselIndicators = $("#propertyCarousel .carousel-indicators");
    carouselInner.empty();
    carouselIndicators.empty();

    if (property.images && property.images.length > 0) {
        property.images.forEach((img, index) => {
            const activeClass = index === 0 ? "active" : "";
            carouselInner.append(`
                <div class="carousel-item ${activeClass}">
                    <img src="${img.imageUrl}" class="d-block w-100" alt="Hình ${index + 1}" loading="lazy" style="cursor: pointer;" onclick="showImagePreview('${img.imageUrl}')">
                </div>
            `);
            carouselIndicators.append(`
                <button type="button" data-bs-target="#propertyCarousel" data-bs-slide-to="${index}" 
                    class="${activeClass}" aria-label="Slide ${index + 1}"></button>
            `);
        });
    } else {
        carouselInner.append(`
            <div class="carousel-item active">
                <img src="https://via.placeholder.com/800x500" class="d-block w-100" alt="Không có ảnh">
            </div>
        `);
    }

    // Cập nhật thông tin
    $(".property-title").text(property.title || "Không có tiêu đề");
    $(".property-price").html(`${property.price?.toLocaleString("vi-VN") || "0"} <small class="fs-6 text-muted">VNĐ</small>`);

    // Cập nhật badges với approvalStatus
    const badgesHtml = `
        <span class="badge bg-primary px-3 py-2">${property.typeName || "—"}</span>
        <span class="badge ${getApprovalStatusClass(property.approvalStatusName)} px-3 py-2">
            ${getApprovalStatusText(property.approvalStatusName)}
        </span>
        <span class="badge bg-info px-3 py-2">${property.categoryName || "—"}</span>
        <span class="badge bg-danger px-3 py-2">Đã xóa</span>
    `;
    $(".property-badges").html(badgesHtml);

    // Thông tin chi tiết
    const quickInfoHtml = `
        <div class="col-6">
            <div class="info-item">
                <i class="bi bi-rulers text-primary"></i>
                <div>
                    <small class="text-muted">Diện tích</small>
                    <div class="fw-semibold">${property.area || 0} m²</div>
                </div>
            </div>
        </div>
        <div class="col-6">
            <div class="info-item">
                <i class="bi bi-geo-alt text-primary"></i>
                <div>
                    <small class="text-muted">Địa chỉ</small>
                    <div class="fw-semibold">${property.address || "—"}</div>
                </div>
            </div>
        </div>
        <div class="col-6">
            <div class="info-item">
                <i class="bi bi-building text-primary"></i>
                <div>
                    <small class="text-muted">Quận/Huyện</small>
                    <div class="fw-semibold">${property.district || "—"}</div>
                </div>
            </div>
        </div>
        <div class="col-6">
            <div class="info-item">
                <i class="bi bi-map text-primary"></i>
                <div>
                    <small class="text-muted">Thành phố</small>
                    <div class="fw-semibold">${property.city || "—"}</div>
                </div>
            </div>
        </div>
        <div class="col-6">
            <div class="info-item">
                <i class="bi bi-door-open text-primary"></i>
                <div>
                    <small class="text-muted">Phòng ngủ</small>
                    <div class="fw-semibold">${property.room || 0}</div>
                </div>
            </div>
        </div>
        <div class="col-6">
            <div class="info-item">
                <i class="bi bi-droplet text-primary"></i>
                <div>
                    <small class="text-muted">Phòng tắm</small>
                    <div class="fw-semibold">${property.bathroom || 0}</div>
                </div>
            </div>
        </div>
    `;
    $(".property-quick-info").html(quickInfoHtml);

    // Thông tin cơ bản
    const detailsHtml = `
        <div class="detail-row">
            <span class="detail-label">Loại BĐS:</span>
            <span class="detail-value">${property.typeName || "—"}</span>
        </div>
        <div class="detail-row">
            <span class="detail-label">Danh mục:</span>
            <span class="detail-value">${property.categoryName || "—"}</span>
        </div>
        <div class="detail-row">
            <span class="detail-label">Hướng nhà:</span>
            <span class="detail-value">${property.direction || "—"}</span>
        </div>
        <div class="detail-row">
            <span class="detail-label">Số tầng:</span>
            <span class="detail-value">${property.floor || "—"}</span>
        </div>
        ${property.projectName ? `
        <div class="detail-row">
            <span class="detail-label">Dự án:</span>
            <span class="detail-value">${property.projectName}</span>
        </div>
        ` : ''}
    `;
    $(".property-details-container").html(detailsHtml);

    // Mô tả
    $("#propertyDescription").html(property.description || "Không có mô tả");

    // Hiển thị modal
    const modal = new bootstrap.Modal(document.getElementById('viewPropertyModal'));
    modal.show();
}

// Xem tất cả ảnh của property
function viewPropertyImages(propertyId) {
    $.ajax({
        url: `http://localhost:8080/api/properties/${propertyId}`,
        method: "GET",
        headers: {
            "Authorization": `Bearer ${localStorage.getItem("accessToken")}`
        },
        success: function(response) {
            const property = response.result;
            if (property.images && property.images.length > 0) {
                displayImageGalleryModal(property.images, property.title);
            } else {
                alert("Bất động sản này không có hình ảnh!");
            }
        },
        error: function(xhr) {
            console.error("Error loading images:", xhr);
            alert("Không thể tải hình ảnh!");
        }
    });
}

// Hiển thị modal gallery ảnh
function displayImageGalleryModal(images, title) {
    let galleryHtml = `
        <div class="modal fade" id="imageGalleryModal" tabindex="-1">
            <div class="modal-dialog modal-xl modal-dialog-centered">
                <div class="modal-content">
                    <div class="modal-header">
                        <h5 class="modal-title"><i class="bi bi-images me-2"></i>${title}</h5>
                        <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                    </div>
                    <div class="modal-body p-0">
                        <div id="imageGalleryCarousel" class="carousel slide" data-bs-ride="carousel">
                            <div class="carousel-indicators">
    `;

    images.forEach((img, index) => {
        galleryHtml += `<button type="button" data-bs-target="#imageGalleryCarousel" data-bs-slide-to="${index}" 
            class="${index === 0 ? 'active' : ''}" aria-label="Slide ${index + 1}"></button>`;
    });

    galleryHtml += `
                            </div>
                            <div class="carousel-inner">
    `;

    images.forEach((img, index) => {
        galleryHtml += `
            <div class="carousel-item ${index === 0 ? 'active' : ''}">
                <img src="${img.imageUrl}" class="d-block w-100" alt="Ảnh ${index + 1}" style="max-height: 80vh; object-fit: contain;">
            </div>
        `;
    });

    galleryHtml += `
                            </div>
                            <button class="carousel-control-prev" type="button" data-bs-target="#imageGalleryCarousel" data-bs-slide="prev">
                                <span class="carousel-control-prev-icon bg-dark rounded-circle p-3"></span>
                            </button>
                            <button class="carousel-control-next" type="button" data-bs-target="#imageGalleryCarousel" data-bs-slide="next">
                                <span class="carousel-control-next-icon bg-dark rounded-circle p-3"></span>
                            </button>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    `;

    // Xóa modal cũ nếu có
    $("#imageGalleryModal").remove();

    // Thêm modal mới
    $("body").append(galleryHtml);

    // Hiển thị modal
    const modal = new bootstrap.Modal(document.getElementById('imageGalleryModal'));
    modal.show();

    // Xóa modal sau khi đóng
    $('#imageGalleryModal').on('hidden.bs.modal', function() {
        $(this).remove();
    });
}

// Hiển thị ảnh phóng to
function showImagePreview(imageUrl) {
    $("#previewImage").attr("src", imageUrl);
    const modal = new bootstrap.Modal(document.getElementById('imagePreviewModal'));
    modal.show();
}

function restoreSingle(id) {
    if (!confirm("Bạn có chắc muốn khôi phục mục này?")) {
        return;
    }

    $.ajax({
        url: `http://localhost:8080/api/bin/restore/${id}`,
        method: "POST",
        headers: {
            "Authorization": `Bearer ${localStorage.getItem("accessToken")}`
        },
        success: function(response) {
            alert(response.message || "Khôi phục thành công!");
            loadDeletedProperties();
            $("#selectAllCheckbox").prop("checked", false);
        },
        error: function(xhr) {
            console.error("Error restoring item:", xhr);
            if (xhr.status === 403) {
                alert("Bạn không có quyền khôi phục mục này!");
            } else {
                alert("Lỗi khi khôi phục mục!");
            }
        }
    });
}

function restoreMultiple(ids) {
    $.ajax({
        url: "http://localhost:8080/api/bin/restore-multiple",
        method: "POST",
        headers: {
            "Authorization": `Bearer ${localStorage.getItem("accessToken")}`,
            "Content-Type": "application/json"
        },
        data: JSON.stringify(ids),
        success: function(response) {
            alert(response.message || "Khôi phục thành công!");
            loadDeletedProperties();
            $("#selectAllCheckbox").prop("checked", false);
        },
        error: function(xhr) {
            console.error("Error restoring multiple items:", xhr);
            if (xhr.status === 403) {
                alert("Bạn không có quyền khôi phục các mục này!");
            } else {
                alert("Lỗi khi khôi phục các mục đã chọn!");
            }
        }
    });
}

function confirmPermanentDelete(id) {
    if (!confirm(`⚠️ CẢNH BÁO: Bạn có chắc muốn xóa vĩnh viễn mục này?\nHành động này KHÔNG THỂ hoàn tác!`)) {
        return;
    }
    permanentDeleteSingle(id);
}

function permanentDeleteSingle(id) {
    $.ajax({
        url: `http://localhost:8080/api/bin/permanent-delete/${id}`,
        method: "POST",
        headers: {
            "Authorization": `Bearer ${localStorage.getItem("accessToken")}`
        },
        success: function(response) {
            alert(response.message || "Xóa vĩnh viễn thành công!");
            loadDeletedProperties();
            $("#selectAllCheckbox").prop("checked", false);
        },
        error: function(xhr) {
            console.error("Error deleting item:", xhr);
            if (xhr.status === 403) {
                alert("Bạn không có quyền xóa mục này!");
            } else {
                alert("Lỗi khi xóa mục!");
            }
        }
    });
}

function permanentDeleteMultiple(ids) {
    $.ajax({
        url: "http://localhost:8080/api/bin/permanent-delete-multiple",
        method: "POST",
        headers: {
            "Authorization": `Bearer ${localStorage.getItem("accessToken")}`,
            "Content-Type": "application/json"
        },
        data: JSON.stringify(ids),
        success: function(response) {
            alert(response.message || "Xóa vĩnh viễn thành công!");
            loadDeletedProperties();
            $("#selectAllCheckbox").prop("checked", false);
        },
        error: function(xhr) {
            console.error("Error deleting multiple items:", xhr);
            if (xhr.status === 403) {
                alert("Bạn không có quyền xóa các mục này!");
            } else {
                alert("Lỗi khi xóa các mục đã chọn!");
            }
        }
    });
}