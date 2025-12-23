$(document).ready(function () {

    // ========== CONFIG ==========
    const API_BASE = "http://localhost:8080/api/projects";
    const token = localStorage.getItem("accessToken");
    const roles = JSON.parse(localStorage.getItem("roles")) || [];
    const isAdmin = roles.some(r => r === "ADMIN" || r === "ROLE_ADMIN" || r?.code === "ADMIN");

    // Auth check
    if (!token) {
        alert("Vui lòng đăng nhập để tiếp tục");
        window.location.href = "/auth/login";
        return;
    }

    if (!isAdmin) $('#addProjectBtn').hide();

    // ========== TOAST HELPER ==========
    function showToast(message, type = 'info') {
        let container = $('#toast-container');
        if (!container.length) {
            $('body').append('<div id="toast-container" class="position-fixed top-0 end-0 p-3" style="z-index:9999"></div>');
            container = $('#toast-container');
        }

        const colors = { success: 'bg-success', danger: 'bg-danger', warning: 'bg-warning', info: 'bg-info' };
        const $toast = $(`
            <div class="toast align-items-center text-white ${colors[type] || 'bg-info'} border-0" role="alert">
                <div class="d-flex">
                    <div class="toast-body">${message}</div>
                    <button type="button" class="btn-close btn-close-white me-2 m-auto" data-bs-dismiss="toast"></button>
                </div>
            </div>
        `);

        container.append($toast);
        const toast = new bootstrap.Toast($toast[0], { autohide: true, delay: 3000 });
        toast.show();
        $toast.on('hidden.bs.toast', () => $(this).remove());
    }

    // ========== DATATABLES ==========
    const table = $('#projectTable').DataTable({
        ajax: {
            url: `${API_BASE}/getAll`,
            type: 'GET',
            dataSrc: response => response?.result || [],
            beforeSend: xhr => xhr.setRequestHeader('Authorization', `Bearer ${token}`),
            error: xhr => {
                console.error('Load error:', xhr);
                showToast('Không thể tải danh sách dự án!', 'danger');
            }
        },
        columns: [
            { data: 'id', className: 'text-center fw-bold' },
            {
                data: 'name',
                render: data => `<div class="fw-semibold text-dark">${data || '---'}</div>`
            },
            { data: 'investor', defaultContent: '<span class="text-muted">---</span>' },
            { data: 'location', defaultContent: '<span class="text-muted">---</span>' },
            {
                data: 'startDate',
                render: d => d ? new Date(d).toLocaleDateString('vi-VN') : '<span class="text-muted">---</span>',
                className: 'text-center'
            },
            {
                data: 'endDate',
                render: d => d ? new Date(d).toLocaleDateString('vi-VN') : '<span class="text-muted">---</span>',
                className: 'text-center'
            },
            {
                data: 'userName',
                defaultContent: '<span class="text-muted">---</span>',
                className: 'text-center'
            },
            {
                data: 'id',
                orderable: false,
                className: 'text-center',
                render: id => {
                    if (!isAdmin) return '<span class="badge bg-secondary">Chỉ xem</span>';
                    return `
                        <div class="btn-group btn-group-sm" role="group">
                            <button class="btn btn-outline-primary edit-btn" data-id="${id}" title="Sửa">
                                <i class="bi bi-pencil"></i>
                            </button>
                            <button class="btn btn-outline-danger delete-btn" data-id="${id}" title="Xóa">
                                <i class="bi bi-trash"></i>
                            </button>
                        </div>
                    `;
                }
            }
        ],
        order: [[0, 'desc']],
        pageLength: 10,
        lengthMenu: [[10, 25, 50, 100], [10, 25, 50, 100]],
        responsive: true,
        language: {
            url: '//cdn.datatables.net/plug-ins/1.13.4/i18n/vi.json',
            emptyTable: "Không có dữ liệu dự án",
            zeroRecords: "Không tìm thấy dự án nào"
        }
    });

    // ========== OPEN ADD MODAL ==========
    $('#addProjectBtn').click(function () {
        if (!isAdmin) return showToast('Bạn không có quyền!', 'warning');
        $('#projectModalLabel').html('<i class="bi bi-folder-plus me-2"></i>Thêm Dự án Mới');
        $('#projectForm')[0].reset();
        $('#projectId').val('');
        $('#projectModal').modal('show');
    });

    // ========== SAVE (CREATE/UPDATE) ==========
    $('#saveProjectBtn').click(function () {
        if (!isAdmin) return showToast('Bạn không có quyền!', 'warning');

        const id = $('#projectId').val();
        const isEdit = !!id;

        const data = {
            name: $('#projectName').val().trim(),
            investor: $('#projectInvestor').val().trim() || null,
            location: $('#projectLocation').val().trim() || null,
            description: $('#projectDescription').val().trim() || null,
            startDate: $('#projectStartDate').val() || null,
            endDate: $('#projectEndDate').val() || null
        };

        // Validation
        if (!data.name) return showToast('Tên dự án không được trống!', 'warning');
        if (data.startDate && data.endDate && new Date(data.startDate) > new Date(data.endDate)) {
            return showToast('Ngày bắt đầu phải trước ngày kết thúc!', 'warning');
        }

        const $btn = $(this);
        const originalHtml = $btn.html();
        $btn.html('<span class="spinner-border spinner-border-sm me-1"></span>Đang lưu...').prop('disabled', true);

        $.ajax({
            url: isEdit ? `${API_BASE}/${id}` : `${API_BASE}/create`,
            type: isEdit ? 'PUT' : 'POST',
            contentType: 'application/json',
            data: JSON.stringify(data),
            beforeSend: xhr => xhr.setRequestHeader('Authorization', `Bearer ${token}`),
            success: () => {
                showToast(isEdit ? 'Cập nhật thành công!' : 'Thêm dự án thành công!', 'success');
                $('#projectModal').modal('hide');
                table.ajax.reload(null, false);
            },
            error: xhr => {
                console.error('Save error:', xhr);
                showToast(xhr.responseJSON?.message || 'Lỗi khi lưu dự án!', 'danger');
            },
            complete: () => $btn.html(originalHtml).prop('disabled', false)
        });
    });

    // ========== EDIT ==========
    $('#projectTable').on('click', '.edit-btn', function () {
        if (!isAdmin) return showToast('Bạn không có quyền!', 'warning');

        const id = $(this).data('id');
        $.ajax({
            url: `${API_BASE}/${id}`,
            type: 'GET',
            beforeSend: xhr => xhr.setRequestHeader('Authorization', `Bearer ${token}`),
            success: response => {
                const p = response.result;
                $('#projectModalLabel').html('<i class="bi bi-pencil-square me-2"></i>Chỉnh sửa Dự án');
                $('#projectId').val(p.id);
                $('#projectName').val(p.name || '');
                $('#projectInvestor').val(p.investor || '');
                $('#projectLocation').val(p.location || '');
                $('#projectDescription').val(p.description || '');
                $('#projectStartDate').val(p.startDate ? p.startDate.split('T')[0] : '');
                $('#projectEndDate').val(p.endDate ? p.endDate.split('T')[0] : '');
                $('#projectModal').modal('show');
            },
            error: xhr => {
                console.error('Load error:', xhr);
                showToast('Không thể tải thông tin dự án!', 'danger');
            }
        });
    });

    // ========== DELETE ==========
    $('#projectTable').on('click', '.delete-btn', function () {
        if (!isAdmin) return showToast('Bạn không có quyền!', 'warning');
        $('#deleteProjectId').val($(this).data('id'));
        $('#deleteConfirmModal').modal('show');
    });

    $('#confirmDeleteBtn').click(function () {
        const id = $('#deleteProjectId').val();
        const $btn = $(this);
        const originalHtml = $btn.html();
        $btn.html('<span class="spinner-border spinner-border-sm me-1"></span>Đang xóa...').prop('disabled', true);

        $.ajax({
            url: `${API_BASE}/${id}`,
            type: 'DELETE',
            beforeSend: xhr => xhr.setRequestHeader('Authorization', `Bearer ${token}`),
            success: () => {
                showToast('Xóa dự án thành công!', 'success');
                $('#deleteConfirmModal').modal('hide');
                table.ajax.reload(null, false);
            },
            error: xhr => {
                console.error('Delete error:', xhr);
                showToast('Lỗi khi xóa dự án!', 'danger');
            },
            complete: () => $btn.html(originalHtml).prop('disabled', false)
        });
    });

    // ========== RESET ON MODAL CLOSE ==========
    $('#projectModal').on('hidden.bs.modal', () => {
        $('#projectForm')[0].reset();
        $('#projectId').val('');
    });

    console.log(' Project Management Initialized');
});