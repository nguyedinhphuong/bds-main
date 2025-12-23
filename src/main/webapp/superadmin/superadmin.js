$(document).ready(function() {
    const API_BASE = 'http://localhost:8080/api/projects'; // Thay đổi nếu cần
    const token = localStorage.getItem('accessToken'); // Giả sử token lưu ở localStorage
    const roles = JSON.parse(localStorage.getItem('userRoles') || '[]');
    const isAdmin = roles.some(role => role === 'ADMIN' || role === 'ROLE_ADMIN');

    // Khởi tạo DataTable
    const projectTable = $('#projectTable').DataTable({
        ajax: {
            url: `${API_BASE}/getAll`,
            type: 'GET',
            headers: {
                'Authorization': `Bearer ${token}`
            },
            dataSrc: function(json) {
                return json.result || json; // Điều chỉnh theo response API
            }
        },
        columns: [
            { data: 'id' },
            { data: 'name' },
            { data: 'investor' },
            { data: 'location' },
            {
                data: 'startDate',
                render: function(data) {
                    return data ? new Date(data).toLocaleDateString('vi-VN') : 'N/A';
                }
            },
            {
                data: 'endDate',
                render: function(data) {
                    return data ? new Date(data).toLocaleDateString('vi-VN') : 'N/A';
                }
            },
            { data: 'createdBy' },
            {
                data: null,
                orderable: false,
                render: function(data, type, row) {
                    return `
                        <div class="btn-group" role="group">
                            <button class="btn btn-sm btn-warning edit-btn" data-id="${row.id}">
                                <i class="bi bi-pencil"></i> Sửa
                            </button>
                            <button class="btn btn-sm btn-danger delete-btn" data-id="${row.id}">
                                <i class="bi bi-trash"></i> Xóa
                            </button>
                        </div>
                    `;
                }
            }
        ],
        language: {
            url: '//cdn.datatables.net/plug-ins/1.13.4/i18n/vi.json' // Ngôn ngữ tiếng Việt
        },
        responsive: true,
        pageLength: 10,
        order: [[0,'desc']]
    });

    // Mở modal thêm dự án
    $('#addProjectBtn').click(function() {
        resetForm();
        $('#projectModalLabel').html('<i class="bi bi-folder-plus"></i> Thêm Dự án Mới');
        $('#projectModal').modal('show');
    });

    // Sửa dự án
    $('#projectTable').on('click', '.edit-btn', function() {
        const id = $(this).data('id');
        $.ajax({
            url: `${API_BASE}/${id}`,
            type: 'GET',
            headers: { 'Authorization': `Bearer ${token}` },
            success: function(response) {
                const data = response.result || response;
                $('#projectId').val(data.id);
                $('#projectName').val(data.name);
                $('#projectInvestor').val(data.investor);
                $('#projectLocation').val(data.location);
                $('#projectDescription').val(data.description);
                $('#projectStartDate').val(data.startDate ? data.startDate.split('T')[0] : '');
                $('#projectEndDate').val(data.endDate ? data.endDate.split('T')[0] : '');
                $('#projectModalLabel').html('<i class="bi bi-pencil"></i> Sửa Dự án');
                $('#projectModal').modal('show');
            },
            error: function() {
                alert('Lỗi khi tải dữ liệu dự án!');
            }
        });
    });

    // Xóa dự án
    $('#projectTable').on('click', '.delete-btn', function() {
        const id = $(this).data('id');
        $('#deleteProjectId').val(id);
        $('#deleteConfirmModal').modal('show');
    });

    // Xác nhận xóa
    $('#confirmDeleteBtn').click(function() {
        const id = $('#deleteProjectId').val();
        $.ajax({
            url: `${API_BASE}/${id}`,
            type: 'DELETE',
            headers: { 'Authorization': `Bearer ${token}` },
            success: function() {
                $('#deleteConfirmModal').modal('hide');
                projectTable.ajax.reload();
                alert('Xóa dự án thành công!');
            },
            error: function() {
                alert('Lỗi khi xóa dự án!');
            }
        });
    });

    // Lưu dự án (Thêm/Sửa)
    $('#saveProjectBtn').click(function() {
        const formData = {
            name: $('#projectName').val(),
            investor: $('#projectInvestor').val(),
            location: $('#projectLocation').val(),
            description: $('#projectDescription').val(),
            startDate: $('#projectStartDate').val(),
            endDate: $('#projectEndDate').val(),
            userId: 1 // Giả sử userId từ session hoặc context, thay đổi theo logic của bạn
        };

        if (!formData.name) {
            alert('Tên dự án là bắt buộc!');
            return;
        }

        const id = $('#projectId').val();
        const url = id ? `${API_BASE}/${id}` : `${API_BASE}/create`;
        const method = id ? 'PUT' : 'POST';

        $.ajax({
            url: url,
            type: method,
            contentType: 'application/json',
            headers: { 'Authorization': `Bearer ${token}` },
            data: JSON.stringify(formData),
            success: function() {
                $('#projectModal').modal('hide');
                projectTable.ajax.reload();
                alert(id ? 'Cập nhật dự án thành công!' : 'Thêm dự án thành công!');
            },
            error: function() {
                alert('Lỗi khi lưu dự án!');
            }
        });
    });

    // Reset form
    function resetForm() {
        $('#projectForm')[0].reset();
        $('#projectId').val('');
    }
});