const UserManager = {
    baseUrl: 'http://localhost:8080/api/users/',
    allUsers: [],
    currentFilter: 'all',

    init() {
        this.loadRoles();
        this.loadUsers();
        this.loadRoleStats();
        this.setupEvents();
        setInterval(() => this.loadRoleStats(), 60000);
    },

    showLoading() {
        $('#loadingOverlay').css('display', 'flex');
    },

    hideLoading() {
        $('#loadingOverlay').css('display', 'none');
    },

    getToken() {
        const token = localStorage.getItem('accessToken');
        if (!token) {
            alert('Phiên đăng nhập hết hạn!');
            window.location.href = '/auth/login';
            return null;
        }
        return token;
    },

    loadRoles() {
        const token = this.getToken();
        if (!token) return;

        $.ajax({
            url: this.baseUrl.replace('/users/', '/roles/') + 'getAllRoles',
            type: 'GET',
            headers: { 'Authorization': 'Bearer ' + token },
            success: (response) => {
                const roles = response.result || [];
                const $selectAdd = $('#add-role');
                const $selectEdit = $('#edit-role');

                $selectAdd.empty().append('<option value="">-- Chọn vai trò --</option>');
                $selectEdit.empty().append('<option value="">-- Chọn vai trò --</option>');

                roles.forEach(role => {
                    $selectAdd.append(`<option value="${role.id}">${role.code}</option>`);
                    $selectEdit.append(`<option value="${role.id}">${role.code}</option>`);
                });
            }
        });
    },

    loadUsers() {
        const token = this.getToken();
        if (!token) {
            alert('Bạn chưa đăng nhập!');
            return;
        }

        const userRoles = JSON.parse(localStorage.getItem('userRoles') || '[]');
        if (!userRoles.includes('SUPERADMIN')) {
            alert('Bạn không có quyền truy cập danh sách admin!');
            return;
        }

        this.showLoading();

        $.ajax({
            url: this.baseUrl + 'admins',
            type: 'GET',
            headers: { 'Authorization': 'Bearer ' + token },
            success: (response) => {
                if (response.code === 1000) {  // Giả sử code 1000 là thành công
                    this.allUsers = (response.result || []).sort((a, b) => b.id - a.id);
                    this.renderUsers();
                } else {
                    alert('Lỗi từ server: ' + (response.message || 'Không xác định'));
                }
                this.hideLoading();
            },
            error: (xhr) => {
                this.hideLoading();
                console.error('Lỗi tải danh sách:', xhr);
                if (xhr.status === 401) {
                    alert('Phiên đăng nhập hết hạn. Vui lòng đăng nhập lại!');
                    // Chuyển hướng về login nếu cần
                    window.location.href = '/auth/login';
                } else if (xhr.status === 403) {
                    alert('Bạn không có quyền truy cập!');
                } else {
                    alert('Không thể tải danh sách người dùng! Lỗi: ' + xhr.status);
                }
            }
        });
    },


    loadRoleStats() {
        const token = this.getToken();
        if (!token) return;

        $.ajax({
            url: this.baseUrl + 'statistic/role',
            type: 'GET',
            headers: { 'Authorization': 'Bearer ' + token },
            success: (response) => {
                const stats = response.result;
                $('#customerCount').text(stats.customerCount || 0);
                $('#agentCount').text(stats.agentCount || 0);
            }
        });
    },

    getInitials(name) {
        return name.split(' ').map(word => word[0]).join('').toUpperCase().slice(0, 2);
    },

    getRoleBadge(roles) {
        if (!roles || roles.length === 0) return '<span class="badge-custom badge-customer">N/A</span>';

        return roles.map(role => {
            let badgeClass = 'badge-customer';
            if (role.code === 'ADMIN') badgeClass = 'badge-admin';
            else if (role.code === 'AGENT') badgeClass = 'badge-agent';

            return `<span class="badge-custom ${badgeClass}">${role.code}</span>`;
        }).join('');
    },

    getStatusBadge(active) {
        return active
            ? '<span class="badge-custom badge-active"><i class="bi bi-check-circle"></i> Hoạt động</span>'
            : '<span class="badge-custom badge-banned"><i class="bi bi-x-circle"></i> Bị khóa</span>';
    },

    filterUsers() {
        let filtered = this.allUsers;

        // Filter by role
        if (this.currentFilter !== 'all') {
            filtered = filtered.filter(user =>
                user.roles && user.roles.some(role => role.code === this.currentFilter)
            );
        }

        // Search
        const searchTerm = $('#searchInput').val().toLowerCase();
        if (searchTerm) {
            filtered = filtered.filter(user =>
                user.name.toLowerCase().includes(searchTerm) ||
                user.email.toLowerCase().includes(searchTerm) ||
                (user.phone && user.phone.includes(searchTerm))
            );
        }

        return filtered;
    },

    renderUsers() {
        const filtered = this.filterUsers();
        const $grid = $('#usersGrid');
        const $empty = $('#emptyState');

        if (filtered.length === 0) {
            $grid.hide();
            $empty.show();
            return;
        }

        $grid.show();
        $empty.hide();

        $grid.html(filtered.map(user => `
                    <div class="user-card" data-user-id="${user.id}">
                        <div class="user-header">
                            <div class="user-avatar">${this.getInitials(user.name)}</div>
                            <div class="user-info">
                                <div class="user-name" title="${user.name}">${user.name}</div>
                                <div class="user-id">#${user.id}</div>
                            </div>
                        </div>

                        <div class="user-details">
                            <div class="detail-item">
                                <i class="bi bi-envelope"></i>
                                <span class="detail-value" title="${user.email}">${user.email}</span>
                            </div>
                            <div class="detail-item">
                                <i class="bi bi-telephone"></i>
                                <span class="detail-value">${user.phone || 'Chưa cập nhật'}</span>
                            </div>
                        </div>

                        <div class="user-badges">
                            ${this.getRoleBadge(user.roles)}
                            ${this.getStatusBadge(user.active)}
                        </div>

                        <div class="user-actions">
                            <button class="action-btn view" data-id="${user.id}">
                                <i class="bi bi-eye"></i> Xem
                            </button>
                            <button class="action-btn edit" data-id="${user.id}">
                                <i class="bi bi-pencil"></i> Sửa
                            </button>
                            <button class="action-btn delete" data-id="${user.id}">
                                <i class="bi bi-trash"></i> Xóa
                            </button>
                        </div>
                    </div>
                `).join(''));
    },

    setupEvents() {
        // Search
        $('#searchInput').on('input', () => this.renderUsers());

        // Filter buttons
        $('.filter-btn').on('click', function() {
            $('.filter-btn').removeClass('active');
            $(this).addClass('active');
            UserManager.currentFilter = $(this).data('filter');
            UserManager.renderUsers();
        });

        // Add user
        $('#btnAddUser').on('click', () => {
            $('#formAddUser')[0].reset();
            $('#addUserModal').modal('show');
        });

        // Generate password
        $('#generatePassword').on('click', () => {
            const chars = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789!@#$%^&*";
            let password = '';
            for (let i = 0; i < 12; i++) {
                password += chars.charAt(Math.floor(Math.random() * chars.length));
            }
            $('#add-password, #add-confirmPassword').val(password);
            alert('Đã tạo mật khẩu: ' + password);
        });

        // Save user
        $('#btnSaveUser').on('click', () => this.saveUser());

        // Update user
        $('#btnUpdateUser').on('click', () => this.updateUser());

        // Confirm delete
        $('#btnConfirmDelete').on('click', () => this.deleteUser());

        // View user
        $(document).on('click', '.action-btn.view', function() {
            const userId = $(this).data('id');
            UserManager.showUserDetail(userId);
        });

        // Edit user
        $(document).on('click', '.action-btn.edit', function() {
            const userId = $(this).data('id');
            UserManager.fillEditModal(userId);
        });

        // Delete user
        $(document).on('click', '.action-btn.delete', function() {
            const userId = $(this).data('id');
            UserManager.fillDeleteModal(userId);
        });

        // Edit from detail modal
        $('.btn-edit-modal').on('click', () => {
            const userId = $('#userDetailModal').data('current-user-id');
            $('#userDetailModal').modal('hide');
            UserManager.fillEditModal(userId);
        });

        // Delete from detail modal
        $('.btn-delete-modal').on('click', () => {
            const userId = $('#userDetailModal').data('current-user-id');
            $('#userDetailModal').modal('hide');
            UserManager.fillDeleteModal(userId);
        });
    },

    showUserDetail(userId) {
        const token = this.getToken();
        if (!token) return;

        $.ajax({
            url: this.baseUrl + userId,
            type: 'GET',
            headers: { 'Authorization': 'Bearer ' + token },
            success: (response) => {
                const user = response.result;
                $('#detail-id').text('#' + user.id);
                $('#detail-name').text(user.name);
                $('#detail-email').text(user.email);
                $('#detail-phone').text(user.phone || 'Chưa cập nhật');
                $('#detail-role').html(this.getRoleBadge(user.roles));
                $('#detail-status').html(this.getStatusBadge(user.active));
                $('#userDetailModal').data('current-user-id', userId);
                $('#userDetailModal').modal('show');
            }
        });
    },

    fillEditModal(userId) {
        const token = this.getToken();
        if (!token) return;

        $.ajax({
            url: this.baseUrl + userId,
            type: 'GET',
            headers: { 'Authorization': 'Bearer ' + token },
            success: (response) => {
                const user = response.result;
                $('#edit-id').val(user.id);
                $('#edit-fullName').val(user.name);
                $('#edit-email').val(user.email);
                $('#edit-phone').val(user.phone || '');

                if (user.roles && user.roles.length > 0) {
                    $('#edit-role').val(user.roles[0].id);
                }

                const statusValue = user.active ? 'active' : 'banned';
                $(`input[name="edit-status"][value="${statusValue}"]`).prop('checked', true);

                $('#editUserModal').modal('show');
            }
        });
    },

    fillDeleteModal(userId) {
        const token = this.getToken();
        if (!token) return;

        $.ajax({
            url: this.baseUrl + userId,
            type: 'GET',
            headers: { 'Authorization': 'Bearer ' + token },
            success: (response) => {
                const user = response.result;
                $('#delete-id').text('#' + user.id);
                $('#delete-name').text(user.name);
                $('#delete-email').text(user.email);
                $('#deleteUserModal').modal('show');
            }
        });
    },

    saveUser() {
        const token = this.getToken();
        if (!token) return;

        const roleId = $('#add-role').val();
        if (!roleId) {
            alert('Vui lòng chọn vai trò!');
            return;
        }

        const password = $('#add-password').val().trim();
        const confirmPassword = $('#add-confirmPassword').val().trim();

        if (password !== confirmPassword) {
            alert('Mật khẩu không khớp!');
            return;
        }

        if (password.length < 6) {
            alert('Mật khẩu phải có ít nhất 6 ký tự!');
            return;
        }

        const newUser = {
            name: $('#add-name').val().trim(),
            email: $('#add-email').val().trim(),
            phone: $('#add-phone').val().trim(),
            password: password,
            roleIds: [parseInt(roleId)]
        };

        if (!newUser.name || !newUser.email) {
            alert('Vui lòng điền đầy đủ thông tin!');
            return;
        }

        this.showLoading();

        $.ajax({
            url: this.baseUrl + 'create',
            type: 'POST',
            contentType: 'application/json',
            headers: { 'Authorization': 'Bearer ' + token },
            data: JSON.stringify(newUser),
            success: (response) => {
                this.hideLoading();
                alert(response.message || 'Thêm người dùng thành công!');
                $('#addUserModal').modal('hide');
                this.loadUsers();
                this.loadRoleStats();
            },
            error: (xhr) => {
                this.hideLoading();
                const errorMsg = xhr.responseJSON?.message || 'Lỗi khi tạo người dùng!';
                alert(errorMsg);
            }
        });
    },

    updateUser() {
        const token = this.getToken();
        if (!token) return;

        const userId = $('#edit-id').val();
        const roleId = $('#edit-role').val();

        if (!roleId) {
            alert('Vui lòng chọn vai trò!');
            return;
        }

        const updatedUser = {
            name: $('#edit-fullName').val().trim(),
            email: $('#edit-email').val().trim(),
            phone: $('#edit-phone').val().trim(),
            roleIds: [parseInt(roleId)],
            active: $('input[name="edit-status"]:checked').val() === 'active'
        };

        if (!updatedUser.name || !updatedUser.email) {
            alert('Vui lòng điền đầy đủ thông tin!');
            return;
        }

        this.showLoading();

        $.ajax({
            url: this.baseUrl + userId,
            type: 'PUT',
            contentType: 'application/json',
            headers: { 'Authorization': 'Bearer ' + token },
            data: JSON.stringify(updatedUser),
            success: (response) => {
                this.hideLoading();
                alert(response.message || 'Cập nhật thành công!');
                $('#editUserModal').modal('hide');
                this.loadUsers();
                this.loadRoleStats();
            },
            error: (xhr) => {
                this.hideLoading();
                const errorMsg = xhr.responseJSON?.message || 'Lỗi khi cập nhật!';
                alert(errorMsg);
            }
        });
    },

    deleteUser() {
        const token = this.getToken();
        if (!token) return;

        const userId = $('#delete-id').text().replace('#', '').trim();

        this.showLoading();

        $.ajax({
            url: this.baseUrl + userId,
            type: 'DELETE',
            headers: { 'Authorization': 'Bearer ' + token },
            success: (response) => {
                this.hideLoading();
                alert(response.message || 'Xóa người dùng thành công!');
                $('#deleteUserModal').modal('hide');
                this.loadUsers();
                this.loadRoleStats();
            },
            error: (xhr) => {
                this.hideLoading();
                const errorMsg = xhr.responseJSON?.message || 'Lỗi khi xóa!';
                alert(errorMsg);
            }
        });
    }
};

$(document).ready(() => {
    UserManager.init();
});