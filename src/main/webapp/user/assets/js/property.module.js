// property.module.js
class PropertyModule {
    constructor() {
        this.allProperties = [];
        this.filteredProperties = [];
        this.premiumProperties = [];
        this.regularProperties = [];
        this.propertyTypes = [];
        this.currentFilter = 'all';
        this.currentView = 'all';
        this.currentPage = 1;
        this.itemsPerPage = CONFIG.ITEMS_PER_PAGE;
        this.totalPages = 1;
        this.searchTerm = '';
        this.filters = {
            type: 'all',
            priceMin: 0,
            priceMax: CONFIG.PREMIUM_THRESHOLD * 5,
            areaMin: 0,
            areaMax: 1000,
            bedrooms: 0,
            bathrooms: 0
        };

        this.selectedProvince = 'all';
        this.selectedDistrict = 'all';
        this.provinces = [];
        this.districts = [];

        $(document).ready(() => {
            this.init();
        });
    }

    init() {
        this.loadProvinces();
        this.bindEvents();
        this.loadPropertyTypes();
        this.loadProperties();
    }

    bindEvents() {
        // Navigation
        $('#nav-all').on('click', (e) => {
            e.preventDefault();
            this.switchView('all');
        });

        $('#nav-my-properties').on('click', (e) => {
            e.preventDefault();
            if (!authModule.currentUser) {
                Utils.showToast('Vui lòng đăng nhập!', 'warning');
                $('#btn-login').click();
                return;
            }
            this.switchView('my-properties');
        });

        $('#nav-admin').on('click', (e) => {
            e.preventDefault();
            if (!authModule.hasAnyRole(['ADMIN', 'SUPERADMIN'])) {
                Utils.showToast('Bạn không có quyền truy cập!', 'warning');
                return;
            }
            this.switchView('admin');
        });

        $('#home-link').on('click', (e) => {
            e.preventDefault();
            this.switchView('all');
        });

        // Search
        $('#global-search').on('input', Utils.debounce(() => {
            this.searchTerm = $('#global-search').val().trim();
            this.applyFilters();
        }, 300));

        $('#btn-clear-search').on('click', () => {
            $('#global-search').val('');
            this.searchTerm = '';
            this.applyFilters();
        });

        // Filters - Sửa lại selector để phù hợp với HTML
        $(document).on('click', '.filter-chip', function() {
            const type = $(this).data('type');
            const value = $(this).data('value');
            PropertyModule.handleFilterChip(type, value);
        });

        $('#price-range').on('input', () => {
            const value = parseInt($('#price-range').val());
            this.filters.priceMax = value;
            $('#price-current').text(Utils.formatPrice(value));
            this.applyFilters();
        });

        $('#area-min, #area-max').on('input', Utils.debounce(() => {
            this.filters.areaMin = parseInt($('#area-min').val()) || 0;
            this.filters.areaMax = parseInt($('#area-max').val()) || 1000;
            this.applyFilters();
        }, 300));

        $('#sort-by').on('change', () => {
            this.sortProperties();
        });

        $('#btn-apply-filters').on('click', () => this.applyFilters());
        $('#btn-reset-filters').on('click', () => this.resetFilters());

        // Carousel controls
        $('#btn-prev-premium').on('click', () => this.scrollCarousel('prev'));
        $('#btn-next-premium').on('click', () => this.scrollCarousel('next'));

        // Pagination
        $(document).on('click', '.pagination-btn', function() {
            const page = $(this).data('page');
            propertyModule.goToPage(page);
        });

        // Property interactions - Sử dụng event delegation
        $(document).on('click', '.property-card, .premium-card', function(e) {
            if (!$(e.target).closest('.btn-contact, .property-actions, .btn-favorite').length) {
                const id = $(this).data('id');
                propertyModule.showPropertyDetail(id);
            }
        });

        $(document).on('click', '.btn-contact', function(e) {
            e.stopPropagation();
            const id = $(this).closest('.property-card, .premium-card').data('id');
            propertyModule.showContactModal(id);
        });

        $(document).on('click', '.btn-favorite', function(e) {
            e.stopPropagation();
            const id = $(this).closest('.property-card, .premium-card').data('id');
            propertyModule.toggleFavorite(id);
        });

        // Admin actions
        $(document).on('click', '.btn-edit-property', function(e) {
            e.stopPropagation();
            const id = $(this).data('id');
            propertyModule.editProperty(id);
        });

        $(document).on('click', '.btn-delete-property', function(e) {
            e.stopPropagation();
            const id = $(this).data('id');
            propertyModule.deleteProperty(id);
        });
    }

    static handleFilterChip(type, value) {
        const instance = window.propertyModule;
        if (!instance) return;

        instance.filters[type] = value;
        $('.filter-chip').removeClass('active');
        $(`.filter-chip[data-type="${type}"][data-value="${value}"]`).addClass('active');
        instance.applyFilters();
    }

    async loadProperties() {
        try {
            this.showLoading();

            let endpoint = '/properties/getAllProperties';
            if (this.currentView === 'my-properties') {
                endpoint = '/properties/user/my-properties';
            } else if (this.currentView === 'admin') {
                endpoint = '/properties/admin/all';
            }

            const response = await apiService.get(endpoint);
            this.allProperties = response.result || response || [];

            this.processProperties();
            this.updateStatistics();
            this.renderProperties();

            // Update map markers if available
            if (window.mapModule) {
                window.mapModule.updateMarkers(this.filteredProperties);
            }

        } catch (error) {
            console.error('Load properties error:', error);
            Utils.showToast('Lỗi tải dữ liệu bất động sản', 'error');
            this.showEmptyState();
        } finally {
            this.hideLoading();
        }
    }

    async loadPropertyTypes() {
        try {
            const response = await apiService.get('/property-types/getAll');

            if (response.code === 1000) {
                this.propertyTypes = response.result || [];
                this.renderPropertyTypeFilters();
            } else {
                this.propertyTypes = [
                    { id: 1, name: "Chung cư", slug: "apartment" },
                    { id: 2, name: "Nhà riêng", slug: "house" },
                    { id: 3, name: "Biệt thự", slug: "villa" },
                    { id: 4, name: "Đất nền", slug: "land" },
                    { id: 5, name: "Văn phòng", slug: "office" },
                    { id: 6, name: "Căn hộ dịch vụ", slug: "service-apartment" }
                ];
                this.renderPropertyTypeFilters();
            }

        } catch (error) {
            console.error('Load property types error:', error);
            this.propertyTypes = [
                { id: 1, name: "Chung cư", slug: "apartment" },
                { id: 2, name: "Nhà riêng", slug: "house" },
                { id: 3, name: "Biệt thự", slug: "villa" },
                { id: 4, name: "Đất nền", slug: "land" }
            ];
            this.renderPropertyTypeFilters();
        }
    }

    processProperties() {
        // Apply current filters
        this.filteredProperties = this.filterProperties(this.allProperties);

        // Separate premium and regular properties
        this.premiumProperties = this.filteredProperties.filter(
            prop => prop.price >= CONFIG.PREMIUM_THRESHOLD
        );

        this.regularProperties = this.filteredProperties.filter(
            prop => prop.price < CONFIG.PREMIUM_THRESHOLD
        );

        // Sort regular properties by date (newest first)
        this.sortProperties();
    }

    filterProperties(properties) {
        return properties.filter(property => {
            // Search term filter
            if (this.searchTerm) {
                const searchLower = this.searchTerm.toLowerCase();
                const searchFields = [
                    property.title,
                    property.description,
                    property.address,
                    property.district,
                    property.city,
                    property.ward
                ];

                const matchesSearch = searchFields.some(field =>
                    field && field.toLowerCase().includes(searchLower)
                );

                if (!matchesSearch) return false;
            }

            // Property type filter
            if (this.filters.type !== 'all' && property.type) {
                if (property.type.slug !== this.filters.type &&
                    property.type.name !== this.filters.type) {
                    return false;
                }
            }

            // Price filter
            if (property.price) {
                if (property.price < this.filters.priceMin ||
                    property.price > this.filters.priceMax) {
                    return false;
                }
            }

            // Area filter
            if (property.area) {
                if (property.area < this.filters.areaMin ||
                    property.area > this.filters.areaMax) {
                    return false;
                }
            }

            // Bedrooms filter
            if (this.filters.bedrooms > 0 && property.bedroom) {
                if (property.bedroom < this.filters.bedrooms) return false;
            }

            // Bathrooms filter
            if (this.filters.bathrooms > 0 && property.bathroom) {
                if (property.bathroom < this.filters.bathrooms) return false;
            }

            return true;
        });
    }

    sortProperties() {
        const sortBy = $('#sort-by').val();

        switch (sortBy) {
            case 'price_asc':
                this.regularProperties.sort((a, b) => (a.price || 0) - (b.price || 0));
                break;

            case 'price_desc':
                this.regularProperties.sort((a, b) => (b.price || 0) - (a.price || 0));
                break;

            case 'area_asc':
                this.regularProperties.sort((a, b) => (a.area || 0) - (b.area || 0));
                break;

            case 'area_desc':
                this.regularProperties.sort((a, b) => (b.area || 0) - (a.area || 0));
                break;

            case 'newest':
            default:
                this.regularProperties.sort((a, b) =>
                    new Date(b.createdDate || 0) - new Date(a.createdDate || 0)
                );
                break;
        }
    }

    applyFilters() {
        this.processProperties();
        this.updateStatistics();
        this.renderProperties();
    }

    resetFilters() {
        this.filters = {
            type: 'all',
            priceMin: 0,
            priceMax: CONFIG.PREMIUM_THRESHOLD * 5,
            areaMin: 0,
            areaMax: 1000,
            bedrooms: 0,
            bathrooms: 0
        };

        $('#global-search').val('');
        this.searchTerm = '';

        $('.filter-chip').removeClass('active');
        $('.filter-chip[data-value="all"]').addClass('active');

        $('#price-range').val(CONFIG.PREMIUM_THRESHOLD * 5);
        $('#price-current').text(Utils.formatPrice(CONFIG.PREMIUM_THRESHOLD * 5));

        $('#area-min').val('');
        $('#area-max').val('');

        $('#sort-by').val('newest');

        this.applyFilters();

        Utils.showToast('Đã đặt lại tất cả bộ lọc', 'success');
    }

    updateStatistics() {
        const total = this.filteredProperties.length;
        const premium = this.premiumProperties.length;
        const regular = this.regularProperties.length;

        $('#total-properties').text(total);
        $('#premium-properties').text(premium);
        $('#regular-properties').text(regular);
    }

    renderProperties() {
        this.renderPremiumProperties();
        this.renderRegularProperties();
        this.renderPagination();
    }

    renderPremiumProperties() {
        const container = $('#premium-carousel');

        if (this.premiumProperties.length === 0) {
            container.html(`
                <div class="empty-state">
                    <i class="fas fa-crown fa-3x text-muted mb-3"></i>
                    <h5>Không có bất động sản cao cấp</h5>
                    <p class="text-muted">Thử thay đổi bộ lọc tìm kiếm</p>
                </div>
            `);
            return;
        }

        const cards = this.premiumProperties.map(property =>
            this.createPremiumCard(property)
        ).join('');

        container.html(cards);

        this.updateCarouselControls();
    }

    renderRegularProperties() {
        const container = $('#regular-grid');

        if (this.regularProperties.length === 0) {
            container.html(`
                <div class="empty-state">
                    <i class="fas fa-home fa-3x text-muted mb-3"></i>
                    <h5>Không có bất động sản nào</h5>
                    <p class="text-muted">Thử thay đổi bộ lọc tìm kiếm</p>
                </div>
            `);
            return;
        }

        const startIndex = (this.currentPage - 1) * this.itemsPerPage;
        const endIndex = startIndex + this.itemsPerPage;
        const paginatedProperties = this.regularProperties.slice(startIndex, endIndex);

        const cards = paginatedProperties.map(property =>
            this.createRegularCard(property)
        ).join('');

        container.html(cards);
    }

    renderPagination() {
        const container = $('#regular-pagination');
        const totalItems = this.regularProperties.length;
        this.totalPages = Math.ceil(totalItems / this.itemsPerPage);

        if (this.totalPages <= 1) {
            container.empty();
            return;
        }

        let paginationHtml = `
            <button class="pagination-btn ${this.currentPage === 1 ? 'disabled' : ''}" 
                    data-page="${this.currentPage - 1}" 
                    ${this.currentPage === 1 ? 'disabled' : ''}>
                <i class="fas fa-chevron-left"></i>
            </button>
        `;

        const maxVisiblePages = 5;
        let startPage = Math.max(1, this.currentPage - Math.floor(maxVisiblePages / 2));
        let endPage = Math.min(this.totalPages, startPage + maxVisiblePages - 1);

        if (endPage - startPage + 1 < maxVisiblePages) {
            startPage = Math.max(1, endPage - maxVisiblePages + 1);
        }

        for (let i = startPage; i <= endPage; i++) {
            paginationHtml += `
                <button class="pagination-btn ${i === this.currentPage ? 'active' : ''}" 
                        data-page="${i}">
                    ${i}
                </button>
            `;
        }

        paginationHtml += `
            <button class="pagination-btn ${this.currentPage === this.totalPages ? 'disabled' : ''}" 
                    data-page="${this.currentPage + 1}" 
                    ${this.currentPage === this.totalPages ? 'disabled' : ''}>
                <i class="fas fa-chevron-right"></i>
            </button>
        `;

        container.html(paginationHtml);
    }

    renderPropertyTypeFilters() {
        const container = $('#property-type-filters');

        let chipsHtml = `
            <button class="filter-chip active" data-type="type" data-value="all">
                Tất cả
            </button>
        `;

        this.propertyTypes.forEach(type => {
            chipsHtml += `
                <button class="filter-chip" 
                        data-type="type" 
                        data-value="${type.slug || type.name.toLowerCase()}">
                    ${type.name}
                </button>
            `;
        });

        container.html(chipsHtml);
    }

    createPremiumCard(property) {
        const imageUrl = property.imageUrls?.[0] || CONFIG.DEFAULT_IMAGE;
        const formattedPrice = Utils.formatPrice(property.price);
        const formattedDate = Utils.formatDate(property.createdDate);
        const address = this.formatAddress(property);
        const isFavorite = this.isPropertyFavorite(property.id);
        const statusBadge = this.getStatusBadge(property);

        return `
            <div class="premium-card" data-id="${property.id}" 
                 data-lat="${property.lat || 0}" 
                 data-lng="${property.lng || 0}">
                ${statusBadge}
                <div class="premium-badge">
                    <i class="fas fa-crown me-1"></i>Cao cấp
                </div>
                <img src="${imageUrl}" 
                     class="premium-image" 
                     alt="${property.title}"
                     loading="lazy"
                     onerror="this.src='${CONFIG.DEFAULT_IMAGE}'">
                <div class="premium-content">
                    <h5 class="premium-title text-truncate-2">${property.title}</h5>
                    <div class="premium-location">
                        <i class="fas fa-map-marker-alt me-1"></i>
                        ${address}
                    </div>
                    <div class="premium-price">${formattedPrice}</div>
                    <div class="premium-features">
                        ${property.bedroom ? `
                            <span class="premium-feature">
                                <i class="fas fa-bed me-1"></i>${property.bedroom} PN
                            </span>` : ''}
                        ${property.bathroom ? `
                            <span class="premium-feature">
                                <i class="fas fa-bath me-1"></i>${property.bathroom} WC
                            </span>` : ''}
                        ${property.area ? `
                            <span class="premium-feature">
                                <i class="fas fa-ruler-combined me-1"></i>${property.area} m²
                            </span>` : ''}
                    </div>
                    <div class="premium-footer">
                        <div class="premium-date">
                            <i class="far fa-clock me-1"></i>${formattedDate}
                        </div>
                        <div class="premium-actions">
                            <button class="btn-favorite ${isFavorite ? 'active' : ''}">
                                <i class="fas fa-heart"></i>
                            </button>
                            <button class="btn btn-primary btn-sm btn-contact">
                                <i class="fas fa-phone-alt me-1"></i>Liên hệ
                            </button>
                        </div>
                    </div>
                </div>
            </div>
        `;
    }

    createRegularCard(property) {
        const imageUrl = property.imageUrls?.[0] || CONFIG.DEFAULT_IMAGE;
        const formattedPrice = Utils.formatPrice(property.price);
        const formattedDate = Utils.formatDate(property.createdDate);
        const address = this.formatAddress(property);
        const typeName = property.type?.name || 'Không xác định';
        const isFavorite = this.isPropertyFavorite(property.id);
        const isOwnedByUser = this.isPropertyOwnedByUser(property);
        const statusBadge = this.getStatusBadge(property);
        const typeBadgeColor = this.getTypeBadgeColor(typeName);

        return `
            <div class="regular-card" data-id="${property.id}" 
                 data-lat="${property.lat || 0}" 
                 data-lng="${property.lng || 0}">
                <img src="${imageUrl}" 
                     class="regular-image" 
                     alt="${property.title}"
                     loading="lazy"
                     onerror="this.src='${CONFIG.DEFAULT_IMAGE}'">
                <div class="regular-content">
                    <div class="regular-header">
                        <h6 class="regular-title text-truncate-2 mb-1">${property.title}</h6>
                    </div>
                    ${statusBadge}
                    <div class="regular-location mb-2">
                        <i class="fas fa-map-marker-alt me-1"></i>
                        ${address}
                    </div>
                    <div class="regular-price mb-2">${formattedPrice}</div>
                    <div class="regular-features mb-3">
                        ${property.bedroom ? `
                            <div class="regular-feature">
                                <i class="fas fa-bed"></i>
                                <span>${property.bedroom} PN</span>
                            </div>` : ''}
                        ${property.bathroom ? `
                            <div class="regular-feature">
                                <i class="fas fa-bath"></i>
                                <span>${property.bathroom} WC</span>
                            </div>` : ''}
                        ${property.area ? `
                            <div class="regular-feature">
                                <i class="fas fa-ruler-combined"></i>
                                <span>${property.area} m²</span>
                            </div>` : ''}
                    </div>
                    <div class="regular-footer">
                        <div class="regular-date">
                            <i class="far fa-clock me-1"></i>${formattedDate}
                        </div>
                        <div class="regular-actions">
                            <button class="btn-favorite ${isFavorite ? 'active' : ''}">
                                <i class="fas fa-heart"></i>
                            </button>
                            ${isOwnedByUser ? `
                                <div class="property-actions">
                                    <button class="btn btn-sm btn-outline-primary btn-edit-property" 
                                            data-id="${property.id}">
                                        <i class="fas fa-edit"></i>
                                    </button>
                                    <button class="btn btn-sm btn-outline-danger btn-delete-property" 
                                            data-id="${property.id}">
                                        <i class="fas fa-trash"></i>
                                    </button>
                                </div>
                            ` : `
                                <button class="btn btn-primary btn-sm btn-contact">
                                    <i class="fas fa-phone-alt me-1"></i>Liên hệ
                                </button>
                            `}
                        </div>
                    </div>
                </div>
            </div>
        `;
    }

    formatAddress(property) {
        const parts = [];

        if (property.address) parts.push(property.address);
        if (property.ward) parts.push(property.ward);
        if (property.district) parts.push(property.district);
        if (property.city) parts.push(property.city);

        return parts.length > 0 ? parts.join(', ') : 'Địa chỉ đang cập nhật';
    }

    getStatusBadge(property) {
        const status = property.status || property.approvalStatus?.name;

        switch (status) {
            case 'pending':
            case 'PENDING':
                return '<span class="badge badge-warning position-absolute top-0 start-0 m-2">Chờ duyệt</span>';

            case 'active':
            case 'ACTIVE':
                return '<span class="badge badge-success position-absolute top-0 start-0 m-2">Đang hiển thị</span>';

            case 'rejected':
            case 'REJECTED':
                return '<span class="badge badge-danger position-absolute top-0 start-0 m-2">Từ chối</span>';

            case 'sold':
            case 'SOLD':
                return '<span class="badge badge-secondary position-absolute top-0 start-0 m-2">Đã bán</span>';

            default:
                return '';
        }
    }

    getTypeBadgeColor(typeName) {
        const typeMap = {
            'Chung cư': 'bg-primary',
            'Nhà riêng': 'bg-success',
            'Biệt thự': 'bg-warning',
            'Đất nền': 'bg-info',
            'Văn phòng': 'bg-secondary',
            'Căn hộ dịch vụ': 'bg-dark'
        };

        return typeMap[typeName] || 'bg-secondary';
    }

    isPropertyFavorite(propertyId) {
        const favorites = JSON.parse(localStorage.getItem('favorites') || '[]');
        return favorites.includes(propertyId);
    }

    isPropertyOwnedByUser(property) {
        if (!authModule.currentUser) return false;
        return property.user?.id === authModule.currentUser.id;
    }

    scrollCarousel(direction) {
        const carousel = $('.properties-carousel');
        const scrollAmount = 320;

        if (direction === 'prev') {
            carousel.scrollLeft(carousel.scrollLeft() - scrollAmount);
        } else {
            carousel.scrollLeft(carousel.scrollLeft() + scrollAmount);
        }

        this.updateCarouselControls();
    }

    updateCarouselControls() {
        const carousel = $('.properties-carousel');
        const scrollLeft = carousel.scrollLeft();
        const scrollWidth = carousel[0].scrollWidth;
        const clientWidth = carousel[0].clientWidth;

        $('#btn-prev-premium').prop('disabled', scrollLeft === 0);
        $('#btn-next-premium').prop('disabled', scrollLeft + clientWidth >= scrollWidth);
    }

    goToPage(page) {
        if (page < 1 || page > this.totalPages || page === this.currentPage) return;

        this.currentPage = page;
        this.renderRegularProperties();
        this.renderPagination();

        $('.regular-section').get(0).scrollIntoView({ behavior: 'smooth' });
    }

    switchView(view) {
        this.currentView = view;
        this.currentPage = 1;

        $('.nav-link').removeClass('active');
        $(`#nav-${view}`).addClass('active');

        let title = 'Bất động sản tại Hà Nội';
        if (view === 'my-properties') title = 'Tin đăng của tôi';
        if (view === 'admin') title = 'Quản lý bất động sản';

        $('h1').text(title);

        this.loadProperties();
    }

    async showPropertyDetail(propertyId) {
        try {
            const response = await apiService.get(`/properties/${propertyId}`);
            const property = response.result || response;

            const modalContent = this.createPropertyDetailModal(property);

            $('#propertyModal .modal-content').html(modalContent);
            $('#propertyModal').modal('show');

        } catch (error) {
            console.error('Show property detail error:', error);
            Utils.showToast('Không thể tải thông tin chi tiết', 'error');
        }
    }

    createPropertyDetailModal(property) {
        return `
            <div class="modal-header">
                <h5 class="modal-title">${property.title}</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
            </div>
            <div class="modal-body">
                <div class="row">
                    <div class="col-md-6">
                        <img src="${property.imageUrls?.[0] || CONFIG.DEFAULT_IMAGE}" 
                             class="img-fluid rounded" 
                             alt="${property.title}"
                             onerror="this.src='${CONFIG.DEFAULT_IMAGE}'">
                    </div>
                    <div class="col-md-6">
                        <h4 class="text-primary">${Utils.formatPrice(property.price)}</h4>
                        <p><i class="fas fa-map-marker-alt me-2"></i>${this.formatAddress(property)}</p>
                        <p>${property.description || 'Không có mô tả'}</p>
                    </div>
                </div>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Đóng</button>
                <button type="button" class="btn btn-primary btn-contact" 
                        onclick="propertyModule.showContactModal(${property.id})">
                    <i class="fas fa-phone-alt me-2"></i>Liên hệ ngay
                </button>
            </div>
        `;
    }

    showContactModal(propertyId) {
        const property = this.allProperties.find(p => p.id === propertyId);
        if (!property) return;

        if (!authModule.isAuthenticated()) {
            Utils.showToast('Vui lòng đăng nhập để liên hệ!', 'warning');
            $('#btn-login').click();
            return;
        }

        // Hiển thị modal liên hệ
        $('#contact-property-title').text(property.title);
        $('#contact-name').text(property.contactName || property.user?.name || 'Chưa có thông tin');
        $('#contact-phone').text(property.contactPhone || property.user?.phone || 'Chưa có thông tin');
        $('#contact-email').text(property.contactEmail || property.user?.email || 'Chưa có thông tin');
        $('#contact-message').val(`Xin chào, tôi quan tâm đến bất động sản "${property.title}"`);

        $('#contactModal').modal('show');
    }

    async toggleFavorite(propertyId) {
        if (!authModule.isAuthenticated()) {
            Utils.showToast('Vui lòng đăng nhập để thêm vào yêu thích', 'warning');
            $('#btn-login').click();
            return;
        }

        try {
            const favorites = JSON.parse(localStorage.getItem('favorites') || '[]');
            const index = favorites.indexOf(propertyId);

            if (index === -1) {
                favorites.push(propertyId);
                Utils.showToast('Đã thêm vào danh sách yêu thích', 'success');
            } else {
                favorites.splice(index, 1);
                Utils.showToast('Đã xóa khỏi danh sách yêu thích', 'info');
            }

            localStorage.setItem('favorites', JSON.stringify(favorites));

            $(`.btn-favorite[data-id="${propertyId}"]`).toggleClass('active');

        } catch (error) {
            console.error('Toggle favorite error:', error);
            Utils.showToast('Có lỗi xảy ra', 'error');
        }
    }

    async editProperty(propertyId) {
        Utils.showToast('Chức năng chỉnh sửa đang phát triển', 'info');
    }

    async deleteProperty(propertyId) {
        if (!confirm('Bạn có chắc chắn muốn xóa bất động sản này?')) return;

        try {
            await apiService.delete(`/properties/user/my-properties/${propertyId}`);
            Utils.showToast('Đã xóa bất động sản thành công', 'success');
            this.loadProperties();

        } catch (error) {
            console.error('Delete property error:', error);
            Utils.showToast('Lỗi xóa bất động sản', 'error');
        }
    }

    showLoading() {
        // Tạo loading state nếu chưa có
        if (!$('.loading-state').length) {
            $('.properties-carousel, .properties-grid').prepend(`
                <div class="loading-state">
                    <div class="spinner"></div>
                    <p>Đang tải dữ liệu...</p>
                </div>
            `);
        } else {
            $('.loading-state').show();
        }
    }

    hideLoading() {
        $('.loading-state').hide();
    }

    showEmptyState() {
        $('#premium-carousel, #regular-grid').html(`
            <div class="empty-state">
                <i class="fas fa-search fa-3x text-muted mb-3"></i>
                <h5>Không tìm thấy bất động sản nào</h5>
                <p class="text-muted">Thử thay đổi bộ lọc tìm kiếm hoặc làm mới trang</p>
                <button class="btn btn-primary mt-3" onclick="propertyModule.loadProperties()">
                    <i class="fas fa-sync-alt me-2"></i>Làm mới
                </button>
            </div>
        `);
    }
    async loadProperties() {
        try {
            this.showLoading();

            let endpoint = '/properties/getAllProperties';
            if (this.currentView === 'my-properties') {
                endpoint = '/properties/user/my-properties';
            } else if (this.currentView === 'admin') {
                endpoint = '/properties/admin/all';
            }

            const response = await apiService.get(endpoint);
            this.allProperties = response.result || response || [];

            // Xử lý tọa độ cho các bất động sản
            await this.processPropertyCoordinates();

            this.processProperties();
            this.updateStatistics();
            this.renderProperties();

            // Update map markers
            if (window.mapModule) {
                window.mapModule.updateMarkers(this.filteredProperties);
            }

        } catch (error) {
            console.error('Load properties error:', error);
            Utils.showToast('Lỗi tải dữ liệu bất động sản', 'error');
            this.showEmptyState();
        } finally {
            this.hideLoading();
        }
    }

    async processPropertyCoordinates() {
        // Lưu vào localStorage để cache tọa độ
        const cachedCoordinates = JSON.parse(localStorage.getItem('propertyCoordinates') || '{}');
        let needsUpdate = false;

        for (const property of this.allProperties) {
            const propertyId = property.id;

            // Kiểm tra nếu đã có tọa độ trong cache
            if (cachedCoordinates[propertyId] &&
                cachedCoordinates[propertyId].lat &&
                cachedCoordinates[propertyId].lng) {

                // Sử dụng tọa độ từ cache
                property.lat = cachedCoordinates[propertyId].lat;
                property.lng = cachedCoordinates[propertyId].lng;
                property.coordinateSource = cachedCoordinates[propertyId].source || 'cache';

            } else {
                // Lấy tọa độ mới
                needsUpdate = true;
                try {
                    const coords = await Utils.getCoordinatesForProperty(property);
                    property.lat = coords.lat;
                    property.lng = coords.lng;
                    property.coordinateSource = coords.source;

                    // Lưu vào cache
                    cachedCoordinates[propertyId] = {
                        lat: coords.lat,
                        lng: coords.lng,
                        source: coords.source,
                        address: Utils.formatFullAddress(property),
                        timestamp: new Date().toISOString()
                    };

                    // Delay để tránh rate limiting
                    await Utils.sleep(50);

                } catch (error) {
                    console.error(`Error getting coordinates for property ${propertyId}:`, error);
                    // Sử dụng fallback
                    const fallback = Utils.getRandomCoordinatesInDistrict(property.district);
                    property.lat = fallback.lat;
                    property.lng = fallback.lng;
                    property.coordinateSource = 'error_fallback';
                }
            }
        }

        // Lưu cache nếu có update
        if (needsUpdate) {
            localStorage.setItem('propertyCoordinates', JSON.stringify(cachedCoordinates));
            console.log('Updated property coordinates cache');
        }
    }

    async getPropertyCoordinates(property) {
        // Kiểm tra cache trước
        const cachedCoordinates = JSON.parse(localStorage.getItem('propertyCoordinates') || '{}');

        if (cachedCoordinates[property.id]) {
            return {
                lat: cachedCoordinates[property.id].lat,
                lng: cachedCoordinates[property.id].lng,
                source: cachedCoordinates[property.id].source || 'cache'
            };
        }

        // Lấy tọa độ mới
        try {
            const coords = await Utils.getCoordinatesForProperty(property);

            // Lưu vào cache
            cachedCoordinates[property.id] = {
                lat: coords.lat,
                lng: coords.lng,
                source: coords.source,
                address: Utils.formatFullAddress(property),
                timestamp: new Date().toISOString()
            };
            localStorage.setItem('propertyCoordinates', JSON.stringify(cachedCoordinates));

            return coords;

        } catch (error) {
            console.error('Error getting property coordinates:', error);
            const fallback = Utils.getRandomCoordinatesInDistrict(property.district);
            return fallback;
        }
    }

    formatAddress(property) {
        return Utils.formatFullAddress(property);
    }

    async refreshPropertyCoordinates() {
        Utils.showToast('Đang cập nhật tọa độ bất động sản...', 'info');

        try {
            // Xóa cache
            localStorage.removeItem('propertyCoordinates');

            // Xử lý lại tọa độ
            await this.processPropertyCoordinates();

            // Cập nhật UI
            this.processProperties();
            this.renderProperties();

            // Cập nhật bản đồ
            if (window.mapModule) {
                window.mapModule.updateMarkers(this.filteredProperties);
            }

            Utils.showToast('Đã cập nhật tọa độ thành công!', 'success');

        } catch (error) {
            console.error('Error refreshing coordinates:', error);
            Utils.showToast('Lỗi cập nhật tọa độ', 'error');
        }
    }

    async showPropertyOnMap(propertyId) {
        const property = this.allProperties.find(p => p.id === propertyId);
        if (!property) return;

        // Đảm bảo có tọa độ
        if (!property.lat || !property.lng) {
            await this.getPropertyCoordinates(property);
        }

        if (window.mapModule && mapModule.map) {
            // Zoom vào property
            mapModule.map.setView([property.lat, property.lng], 15);

            // Mở popup
            const markers = mapModule.currentMarkers;
            const marker = markers.find(m =>
                m.getLatLng().lat === property.lat &&
                m.getLatLng().lng === property.lng
            );

            if (marker) {
                marker.openPopup();
            }

            const card = $(`.property-card[data-id="${propertyId}"], .premium-card[data-id="${propertyId}"]`);
            if (card.length) {
                card.addClass('highlight');
                setTimeout(() => card.removeClass('highlight'), 3000);

                // Scroll to card
                $('.sidebar').animate({
                    scrollTop: card.offset().top - $('.sidebar').offset().top + $('.sidebar').scrollTop() - 100
                }, 500);
            }
        }
    }

    addCoordinateManagementUI() {
        if (this.currentView === 'admin') {
            // Thêm nút refresh coordinates
            $('.section-header').append(`
                <button class="btn btn-sm btn-outline-warning ms-2" id="btn-refresh-coordinates" 
                        title="Làm mới tọa độ từ địa chỉ">
                    <i class="fas fa-map-marker-alt"></i>
                    <span class="d-none d-md-inline">Làm mới tọa độ</span>
                </button>
            `);

            $('#btn-refresh-coordinates').on('click', () => {
                this.refreshPropertyCoordinates();
            });
        }
    }
    async loadProvinces() {
        try {
            // Lấy danh sách tỉnh thành từ Utils
            this.provinces = Utils.getProvincesList();
            this.renderProvinceFilter();

        } catch (error) {
            console.error('Load provinces error:', error);
            // Fallback provinces
            this.provinces = [
                { id: 'hà nội', name: 'Hà Nội' },
                { id: 'hồ chí minh', name: 'Hồ Chí Minh' },
                { id: 'đà nẵng', name: 'Đà Nẵng' },
                { id: 'hải phòng', name: 'Hải Phòng' },
                { id: 'cần thơ', name: 'Cần Thơ' }
            ];
            this.renderProvinceFilter();
        }
    }

    renderProvinceFilter() {
        const container = $('#province-filter');
        if (!container.length) {
            // Thêm container nếu chưa có
            $('.filter-section').prepend(`
                <div class="filter-group">
                    <label class="filter-label">
                        <i class="fas fa-map me-2"></i>
                        Tỉnh/Thành phố
                    </label>
                    <div class="filter-chips" id="province-filter">
                        <button class="filter-chip active" data-type="province" data-value="all">
                            Tất cả tỉnh thành
                        </button>
                    </div>
                </div>
            `);
        }

        // Thêm các tỉnh thành
        this.provinces.forEach(province => {
            $('#province-filter').append(`
                <button class="filter-chip" 
                        data-type="province" 
                        data-value="${province.id}"
                        title="${province.name}">
                    ${province.name}
                </button>
            `);
        });

        // Bind events
        $(document).on('click', '.filter-chip[data-type="province"]', function() {
            const value = $(this).data('value');
            propertyModule.handleProvinceChange(value);
        });
    }

    handleProvinceChange(provinceId) {
        this.selectedProvince = provinceId;
        this.selectedDistrict = 'all';

        // Update UI
        $('.filter-chip[data-type="province"]').removeClass('active');
        $(`.filter-chip[data-type="province"][data-value="${provinceId}"]`).addClass('active');

        // Load districts nếu chọn tỉnh cụ thể
        if (provinceId !== 'all') {
            this.loadDistricts(provinceId);
        } else {
            this.clearDistrictFilter();
        }

        // Áp dụng filter
        this.applyFilters();

        // Cập nhật map center nếu cần
        if (provinceId !== 'all' && window.mapModule) {
            const province = this.provinces.find(p => p.id === provinceId);
            if (province && province.center) {
                mapModule.map.setView(province.center, 10);
            }
        }
    }

    async loadDistricts(provinceId) {
        try {
            this.districts = Utils.getDistrictsByProvince(provinceId);
            this.renderDistrictFilter();

        } catch (error) {
            console.error('Load districts error:', error);
            this.districts = [];
            this.renderDistrictFilter();
        }
    }

    renderDistrictFilter() {
        let container = $('#district-filter');

        if (!container.length) {
            // Thêm container
            $('#province-filter').closest('.filter-group').after(`
                <div class="filter-group" id="district-filter-container">
                    <label class="filter-label">
                        <i class="fas fa-map-marker-alt me-2"></i>
                        Quận/Huyện
                    </label>
                    <div class="filter-chips" id="district-filter">
                        <button class="filter-chip active" data-type="district" data-value="all">
                            Tất cả quận huyện
                        </button>
                    </div>
                </div>
            `);
            container = $('#district-filter');
        }

        // Clear và thêm districts mới
        container.empty().append(`
            <button class="filter-chip active" data-type="district" data-value="all">
                Tất cả quận huyện
            </button>
        `);

        this.districts.forEach(district => {
            container.append(`
                <button class="filter-chip" 
                        data-type="district" 
                        data-value="${district.id}"
                        title="${district.name}">
                    ${district.name}
                </button>
            `);
        });

        // Show container
        $('#district-filter-container').show();

        // Bind events
        $(document).on('click', '.filter-chip[data-type="district"]', function() {
            const value = $(this).data('value');
            propertyModule.handleDistrictChange(value);
        });
    }

    handleDistrictChange(districtId) {
        this.selectedDistrict = districtId;

        // Update UI
        $('.filter-chip[data-type="district"]').removeClass('active');
        $(`.filter-chip[data-type="district"][data-value="${districtId}"]`).addClass('active');

        // Áp dụng filter
        this.applyFilters();

        // Cập nhật map center nếu cần
        if (districtId !== 'all' && this.selectedProvince !== 'all') {
            const district = this.districts.find(d => d.id === districtId);
            if (district && district.coordinates) {
                mapModule.map.setView(district.coordinates, 13);
            }
        }
    }

    clearDistrictFilter() {
        $('#district-filter-container').hide();
        this.selectedDistrict = 'all';
    }

    filterProperties(properties) {
        return properties.filter(property => {
            // ... các filter hiện tại ...
            // Search term filter
            if (this.searchTerm) {
                const searchLower = this.searchTerm.toLowerCase();
                const searchFields = [
                    property.title,
                    property.description,
                    property.address,
                    property.district,
                    property.city,
                    property.ward
                ];

                const matchesSearch = searchFields.some(field =>
                    field && field.toLowerCase().includes(searchLower)
                );

                if (!matchesSearch) return false;
            }

            // Property type filter
            if (this.filters.type !== 'all' && property.type) {
                if (property.type.slug !== this.filters.type &&
                    property.type.name !== this.filters.type) {
                    return false;
                }
            }

            // Price filter
            if (property.price) {
                if (property.price < this.filters.priceMin ||
                    property.price > this.filters.priceMax) {
                    return false;
                }
            }

            // Area filter
            if (property.area) {
                if (property.area < this.filters.areaMin ||
                    property.area > this.filters.areaMax) {
                    return false;
                }
            }

            // Bedrooms filter
            if (this.filters.bedrooms > 0 && property.bedroom) {
                if (property.bedroom < this.filters.bedrooms) return false;
            }

            if (this.filters.bathrooms > 0 && property.bathroom) {
                if (property.bathroom < this.filters.bathrooms) return false;
            }

            // Filter by province
            if (this.selectedProvince !== 'all') {
                const propertyProvince = property.province || property.city || '';
                const normalizedPropertyProvince = Utils.normalizeCityName(propertyProvince);

                if (normalizedPropertyProvince !== this.selectedProvince) {
                    return false;
                }
            }

            // Filter by district
            if (this.selectedDistrict !== 'all' && this.selectedProvince !== 'all') {
                const propertyDistrict = property.district || '';
                const normalizedPropertyDistrict = Utils.normalizeDistrictName(propertyDistrict);

                if (!Utils.districtMatches(this.selectedDistrict, normalizedPropertyDistrict)) {
                    return false;
                }
            }

            return true;
        });
    }

    // Thêm statistics theo tỉnh
    updateStatistics() {
        const total = this.filteredProperties.length;
        const premium = this.premiumProperties.length;
        const regular = this.regularProperties.length;

        $('#total-properties').text(total);
        $('#premium-properties').text(premium);
        $('#regular-properties').text(regular);

        // Thêm thống kê theo tỉnh nếu đang filter
        if (this.selectedProvince !== 'all') {
            const provinceName = this.provinces.find(p => p.id === this.selectedProvince)?.name || this.selectedProvince;
            $('#page-title').text(`Bất động sản tại ${provinceName}`);
        } else {
            $('#page-title').text('Bất động sản toàn quốc');
        }
    }

    // Thêm chức năng hiển thị trên bản đồ theo tỉnh
    async showProvinceOnMap(provinceId) {
        if (!window.mapModule) return;

        const province = this.provinces.find(p => p.id === provinceId);
        if (!province || !province.center) return;

        // Center map on province
        mapModule.map.setView(province.center, 10);

        // Hiển thị properties của tỉnh đó
        this.selectedProvince = provinceId;
        this.selectedDistrict = 'all';
        this.applyFilters();

        Utils.showToast(`Đang hiển thị bất động sản tại ${province.name}`, 'info');
    }
}

// Khởi tạo khi DOM ready
$(document).ready(function() {
    window.propertyModule = new PropertyModule();
});