$(document).ready(function() {

    // =====================================================
    // MODULE: USER AUTHENTICATION & INFO
    // =====================================================
    const UserAuth = {
        token: localStorage.getItem('accessToken'),
        currentUser: null,

        init() {
            this.checkAuth();
            this.loadUserInfo();
            this.bindLogout();
        },

        checkAuth() {
            if (!this.token) {
                window.location.href = '/auth/login';
                return;
            }
        },

        loadUserInfo() {
            console.log('Starting loadUserInfo...');

            try {
                const userStr = localStorage.getItem('user');
                console.log('User from localStorage:', userStr);

                if (userStr) {
                    this.currentUser = JSON.parse(userStr);
                    if (this.currentUser && this.currentUser.name) {
                        $('#user-name').text(this.currentUser.name);
                        console.log('✓ Loaded user from localStorage:', this.currentUser);
                        return;
                    }
                }
            } catch (e) {
                console.warn('Failed to parse user from localStorage:', e);
            }

            console.log('Fetching user from API...');
            $.ajax({
                url: 'http://localhost:8080/api/users/getMyInfo',
                method: 'GET',
                headers: { 'Authorization': `Bearer ${this.token}` },
                success: (response) => {
                    console.log('API Response:', response);
                    if (response.code === 1000 && response.result) {
                        this.currentUser = response.result;
                        localStorage.setItem('user', JSON.stringify(response.result));
                        $('#user-name').text(this.currentUser.name || 'User');
                        console.log('✓ Loaded user from API:', this.currentUser);
                    }
                },
                error: (err) => {
                    console.error('✗ Error loading user info:', err);
                    if (err.status === 401) {
                        this.handleUnauthorized();
                    } else {
                        $('#user-name').text('User');
                    }
                }
            });
        },

        bindLogout() {
            $('#btn-logout').on('click', () => {
                Swal.fire({
                    title: 'Đăng xuất?',
                    text: 'Bạn có chắc muốn đăng xuất khỏi tài khoản?',
                    icon: 'question',
                    showCancelButton: true,
                    confirmButtonColor: '#2563eb',
                    cancelButtonColor: '#64748b',
                    confirmButtonText: 'Đăng xuất',
                    cancelButtonText: 'Hủy'
                }).then((result) => {
                    if (result.isConfirmed) {
                        localStorage.removeItem('accessToken');
                        localStorage.removeItem('userRoles');
                        window.location.href = '/auth/login';
                    }
                });
            });
        },

        handleUnauthorized() {
            Swal.fire({
                title: 'Phiên đăng nhập hết hạn',
                text: 'Vui lòng đăng nhập lại',
                icon: 'warning',
                confirmButtonColor: '#2563eb'
            }).then(() => {
                localStorage.removeItem('accessToken');
                window.location.href = '/auth/login';
            });
        }
    };

    // =====================================================
    // MODULE: PROPERTIES MANAGER
    // =====================================================
    const PropertiesManager = {
        apiUrl: 'http://localhost:8080/api/properties/user',
        statisticsUrl: 'http://localhost:8080/api/properties/user/statistics',
        token: localStorage.getItem('accessToken'),
        properties: [],
        filteredProperties: [],
        currentFilter: 'all',

        init() {
            this.loadStatistics();
            this.loadProperties();
            this.bindEvents();
        },

        bindEvents() {
            $('#status-filter').on('change', (e) => {
                this.currentFilter = $(e.target).val();
                this.applyFilter();
            });

            $('#btn-refresh').on('click', () => {
                this.loadStatistics();
                this.loadProperties();
            });
        },

        loadStatistics() {
            console.log('Loading statistics...');
            $.ajax({
                url: this.statisticsUrl,
                method: 'GET',
                headers: { 'Authorization': `Bearer ${this.token}` },
                success: (response) => {
                    console.log('Statistics Response:', response);
                    if (response.code === 1000 && response.result) {
                        const stats = response.result;
                        $('#stat-total').text(stats.totalProperties || 0);
                        $('#stat-pending').text(stats.pendingProperties || 0);
                        $('#stat-approved').text(stats.activeProperties || 0);
                        $('#stat-rejected').text(stats.rejectedProperties || 0);
                        console.log('✓ Statistics loaded successfully');
                    }
                },
                error: (err) => {
                    console.error('✗ Error loading statistics:', err);
                }
            });
        },

        loadProperties() {
            console.log('Loading properties...');
            this.showLoading();

            $.ajax({
                url: `${this.apiUrl}/my-properties`,
                method: 'GET',
                headers: { 'Authorization': `Bearer ${this.token}` },
                success: (response) => {
                    console.log('Properties API Response:', response);

                    if (response.code === 1000 && response.result) {
                        this.properties = Array.isArray(response.result) ? response.result :
                            (response.result.content ? response.result.content : []);
                        console.log('✓ Loaded properties:', this.properties.length);

                        this.applyFilter();
                    } else {
                        console.error('Unexpected API response:', response);
                        this.showEmptyState();
                    }
                },
                error: (err) => {
                    console.error('✗ Error loading properties:', err);

                    if (err.status === 401) {
                        UserAuth.handleUnauthorized();
                    } else {
                        Swal.fire({
                            title: 'Lỗi',
                            text: err.responseJSON?.message || 'Không thể tải danh sách tin đăng. Vui lòng thử lại.',
                            icon: 'error',
                            confirmButtonColor: '#2563eb'
                        });
                        this.showEmptyState();
                    }
                }
            });
        },

        applyFilter() {
            console.log('Applying filter:', this.currentFilter);

            if (this.currentFilter === '' || this.currentFilter === 'all') {
                this.filteredProperties = [...this.properties];
            } else {
                this.filteredProperties = this.properties.filter(prop => {
                    const statusName = prop.approvalStatus?.name?.toLowerCase() || '';
                    console.log(`Property ${prop.id} status:`, statusName, 'Filter:', this.currentFilter);
                    return statusName === this.currentFilter.toLowerCase();
                });
            }

            console.log('Filtered properties:', this.filteredProperties.length);
            this.renderProperties();
        },

        getPropertyImages(property) {
            // ✅ Case 1: imageUrls as array
            if (property.imageUrls && Array.isArray(property.imageUrls)) {
                return property.imageUrls;
            }

            // ✅ Case 2: imageUrls as JSON string
            if (property.imageUrls && typeof property.imageUrls === 'string') {
                try {
                    const parsed = JSON.parse(property.imageUrls);
                    if (Array.isArray(parsed)) {
                        return parsed;
                    }
                } catch (e) {
                    console.warn('Failed to parse imageUrls:', e);
                }
            }

            // Case 3: images array with objects
            if (property.images && Array.isArray(property.images)) {
                return property.images.map(img => {
                    if (typeof img === 'string') return img;
                    if (img.imageUrl) return img.imageUrl;
                    if (img.url) return img.url;
                    return null;
                }).filter(Boolean);
            }

            if (property.image) {
                return [property.image];
            }

            return [];
        },

        renderProperties() {
            const $tbody = $('#properties-tbody');
            const $emptyState = $('#empty-state');

            $tbody.empty();

            if (this.filteredProperties.length === 0) {
                this.showEmptyState();
                return;
            }

            $emptyState.hide();
            $('#properties-table').show();

            this.filteredProperties.forEach(property => {
                const row = this.createPropertyRow(property);
                $tbody.append(row);
            });
        },

        createPropertyRow(property) {
            console.log('Creating row for property:', property.id, property);

            const images = this.getPropertyImages(property);
            const imageUrl = images.length > 0
                ? images[0]
                : 'https://via.placeholder.com/80x60?text=No+Image';

            const statusBadge = this.getStatusBadge(property.approvalStatus?.name || 'unknown');
            const price = this.formatPrice(property.price);
            const area = property.area ? `${property.area} m²` : 'N/A';
            const location = this.formatLocation(property);
            const date = this.formatDate(property.createdAt || property.createdDate);

            // ✅ THÊM: Kiểm tra rejectReason
            const hasRejectReason = property.rejectReason && property.rejectReason.trim().length > 0;
            const rejectReasonBtn = hasRejectReason ? `
                <button class="btn btn-sm btn-outline-warning btn-icon btn-reject-reason" 
                        data-id="${property.id}" 
                        data-reason="${this.escapeHtml(property.rejectReason)}"
                        data-by="${this.escapeHtml(property.rejectedBy || 'N/A')}"
                        data-at="${property.rejectedAt || ''}"
                        title="Xem lý do từ chối">
                    <i class="bi bi-exclamation-triangle"></i>
                </button>
            ` : '';

            return $(`
                <tr data-id="${property.id}">
                    <td>
                        <div class="d-flex align-items-center">
                            <img src="${imageUrl}" 
                                 alt="${property.title}" 
                                 class="property-image me-3"
                                 onerror="this.src='https://via.placeholder.com/80x60?text=No+Image'">
                            <div>
                                <div class="property-title">${property.title || 'Chưa có tiêu đề'}</div>
                                <div class="property-details">
                                    <i class="bi bi-tag me-1"></i>${property.propertyCategory?.name || property.category?.name || ''}
                                </div>
                            </div>
                        </div>
                    </td>
                    <td class="fw-semibold text-danger">${price}</td>
                    <td>${area}</td>
                    <td>
                        <div class="property-details">
                            <i class="bi bi-geo-alt me-1"></i>${location}
                        </div>
                    </td>
                    <td>${statusBadge}</td>
                    <td class="text-muted small">${date}</td>
                    <td>
                        <div class="action-buttons">
                            ${rejectReasonBtn}
                            <button class="btn btn-sm btn-outline-primary btn-icon btn-view" 
                                    data-id="${property.id}" title="Xem chi tiết">
                                <i class="bi bi-eye"></i>
                            </button>
                            <button class="btn btn-sm btn-outline-warning btn-icon btn-edit" 
                                    data-id="${property.id}" title="Chỉnh sửa">
                                <i class="bi bi-pencil"></i>
                            </button>
                            <button class="btn btn-sm btn-outline-danger btn-icon btn-delete" 
                                    data-id="${property.id}" title="Xóa">
                                <i class="bi bi-trash"></i>
                            </button>
                        </div>
                    </td>
                </tr>
            `);
        },

        escapeHtml(text) {
            if (!text) return '';
            const div = document.createElement('div');
            div.textContent = text;
            return div.innerHTML;
        },

        getStatusBadge(statusName) {
            const status = statusName.toLowerCase();
            const statusConfig = {
                'pending': { label: 'Chờ duyệt', class: 'bg-warning text-dark' },
                'approved': { label: 'Đã duyệt', class: 'bg-success' },
                'rejected': { label: 'Bị từ chối', class: 'bg-danger' },
                'active': { label: 'Đang hiển thị', class: 'bg-info' },
                'paused': { label: 'Tạm dừng', class: 'bg-secondary' },
                'completed': { label: 'Hoàn thành', class: 'bg-primary' },
                'expired': { label: 'Hết hạn', class: 'bg-dark' }
            };

            const config = statusConfig[status] || { label: statusName, class: 'bg-secondary' };
            return `<span class="badge ${config.class}">${config.label}</span>`;
        },

        formatPrice(price) {
            if (!price) return 'N/A';

            const num = parseFloat(price);
            if (num >= 1000000000) {
                return `${(num / 1000000000).toFixed(2)} tỷ`;
            } else if (num >= 1000000) {
                return `${(num / 1000000).toFixed(2)} triệu`;
            }
            return num.toLocaleString('vi-VN') + ' đ';
        },

        formatLocation(property) {
            const parts = [];
            if (property.district?.name) parts.push(property.district.name);
            if (property.city?.name) parts.push(property.city.name);
            return parts.length > 0 ? parts.join(', ') : 'N/A';
        },

        formatDate(dateString) {
            if (!dateString) return 'N/A';

            const date = new Date(dateString);
            const day = String(date.getDate()).padStart(2, '0');
            const month = String(date.getMonth() + 1).padStart(2, '0');
            const year = date.getFullYear();

            return `${day}/${month}/${year}`;
        },

        showLoading() {
            const $tbody = $('#properties-tbody');
            $tbody.html(`
                <tr>
                    <td colspan="7" class="text-center py-5">
                        <div class="spinner-border text-primary" role="status">
                            <span class="visually-hidden">Đang tải...</span>
                        </div>
                        <p class="mt-3 text-muted">Đang tải danh sách tin đăng...</p>
                    </td>
                </tr>
            `);
            $('#empty-state').hide();
        },

        showEmptyState() {
            $('#properties-table').hide();
            $('#empty-state').show();
        }
    };

    // =====================================================
    // MODULE: PROPERTY ACTIONS
    // =====================================================
    const PropertyActions = {
        token: localStorage.getItem('accessToken'),

        init() {
            this.bindEvents();
        },

        bindEvents() {
            // ✅ THÊM: Event cho nút "Xem lý do từ chối"
            $(document).on('click', '.btn-reject-reason', function() {
                const reason = $(this).data('reason');
                const rejectedBy = $(this).data('by');
                const rejectedAt = $(this).data('at');

                PropertyActions.showRejectReasonModal(reason, rejectedBy, rejectedAt);
            });

            $(document).on('click', '.btn-view', (e) => {
                const id = $(e.currentTarget).data('id');
                this.viewProperty(id);
            });

            $(document).on('click', '.btn-edit', (e) => {
                const id = $(e.currentTarget).data('id');
                this.editProperty(id);
            });

            $(document).on('click', '.btn-delete', (e) => {
                const id = $(e.currentTarget).data('id');
                this.deleteProperty(id);
            });
        },

        // ✅ THÊM: Hiển thị modal lý do từ chối
        showRejectReasonModal(reason, rejectedBy, rejectedAt) {
            const formatDateTime = (dateStr) => {
                if (!dateStr) return 'N/A';
                const date = new Date(dateStr);
                return date.toLocaleString('vi-VN');
            };

            Swal.fire({
                icon: 'warning',
                title: '<i class="bi bi-exclamation-triangle me-2"></i>Lý do từ chối',
                html: `
                    <div class="text-start">
                        <div class="alert alert-warning">
                            <i class="bi bi-info-circle me-2"></i>
                            Bài đăng của bạn đã bị từ chối với lý do sau:
                        </div>
                        <div class="border rounded p-3 bg-light mb-3" style="max-height: 300px; overflow-y: auto;">
                            <p style="white-space: pre-line;">${reason || 'Không có lý do'}</p>
                        </div>
                        <small class="text-muted">
                            <i class="bi bi-person-circle me-1"></i>
                            Người từ chối: <strong>${rejectedBy || 'N/A'}</strong><br>
                            <i class="bi bi-clock-history me-1"></i>
                            Thời gian: <strong>${formatDateTime(rejectedAt)}</strong>
                        </small>
                    </div>
                `,
                confirmButtonText: 'Đóng',
                confirmButtonColor: '#6c757d',
                width: '600px'
            });
        },

        viewProperty(id) {
            window.open(`/property/detail/${id}`, '_blank');
        },

        editProperty(id) {
            window.location.href = `/customer/property/edit/${id}`;
        },

        deleteProperty(id) {
            Swal.fire({
                title: 'Xác nhận xóa?',
                text: 'Bạn có chắc muốn xóa tin đăng này? Hành động này không thể hoàn tác.',
                icon: 'warning',
                showCancelButton: true,
                confirmButtonColor: '#ef4444',
                cancelButtonColor: '#64748b',
                confirmButtonText: 'Xóa',
                cancelButtonText: 'Hủy'
            }).then((result) => {
                if (result.isConfirmed) {
                    this.performDelete(id);
                }
            });
        },

        performDelete(id) {
            console.log('Deleting property:', id);

            $.ajax({
                url: `http://localhost:8080/api/properties/user/my-properties/${id}`,
                method: 'DELETE',
                headers: { 'Authorization': `Bearer ${this.token}` },
                success: (response) => {
                    console.log('Delete response:', response);

                    Swal.fire({
                        title: 'Đã xóa!',
                        text: 'Tin đăng đã được xóa thành công.',
                        icon: 'success',
                        confirmButtonColor: '#2563eb'
                    });

                    PropertiesManager.loadStatistics();
                    PropertiesManager.loadProperties();
                },
                error: (err) => {
                    console.error('✗ Error deleting property:', err);

                    Swal.fire({
                        title: 'Lỗi',
                        text: err.responseJSON?.message || 'Không thể xóa tin đăng. Vui lòng thử lại.',
                        icon: 'error',
                        confirmButtonColor: '#2563eb'
                    });
                }
            });
        }
    };

    // =====================================================
    // INITIALIZATION
    // =====================================================
    UserAuth.init();
    PropertiesManager.init();
    PropertyActions.init();
});