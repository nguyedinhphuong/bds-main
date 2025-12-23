$(document).ready(function () {


    const PropertyDashBoard = {
        apiUrl: "http://localhost:8080/api/properties/statistics",
        token: localStorage.getItem('accessToken'),
        roles: JSON.parse(localStorage.getItem("userRoles") || "[]"),

        elements: {
            totalProperties: $('#totalProperties'),
            activeThisMonth: $('#activeThisMonth'),
            growthRate: $('#growthRate'),
            compareLastMonth: $('#compareLastMonth')
        },

        init() {
            if (!this.roles.includes('ADMIN')) {
                console.warn('Bạn không có quyền xem thống kê BDS')
                $('.dashboard').hide()
                return
            }
            this.fetchStatistics()
        },
// THỐNG KÊ Ở PHẦN HEAD
        fetchStatistics() {
            $.ajax({
                url: this.apiUrl,
                method: 'GET',
                headers: {
                    'Authorization': `Bearer ${this.token}`
                },
                success: (response) => {
                    if (response.code === 1000 && response.result) {
                        this.updateStatistics(response.result)
                    } else {
                        console.error('Lỗi API', response)
                    }
                },
                error: (x) => {
                    console.error("Không thể tải dữ liệu", x)
                }
            })
        },

        updateStatistics(data) {
            const totalActive = data?.totalActiveProperties ?? 0
            const totalThisMonth = data?.totalThisMonth ?? 0
            const totalLastMonth = data?.totalLastMonth ?? 0
            const growth = data?.growthRate ?? 0;


            this.elements.totalProperties.text(totalActive)
            this.elements.activeThisMonth.text(totalThisMonth)
            this.elements.growthRate.text(`${growth}%`)

            const comparePercent = totalLastMonth === 0 ?
                100 :
                (((totalThisMonth - totalLastMonth) / totalLastMonth) * 100).toFixed(1)
            this.elements.compareLastMonth.text(`${comparePercent}%`)
            this.toggleTextColor(growth >= 0)
        },

        toggleTextColor(isPositive) {
            const addClass = isPositive ? "text-success" : "text-danger"
            const removeClass = isPositive ? "text-danger" : "text-success"

            this.elements.growthRate.addClass(addClass).removeClass(removeClass)
            this.elements.compareLastMonth.addClass(addClass).removeClass(removeClass)


        }
    }
    PropertyDashBoard.init()

    //========= Loại
    const PropertyType = {
        apiUrl: "http://localhost:8080/api/property-types/getAll",
        token: localStorage.getItem('accessToken'),

        init() {
            this.fetchPropertyType()
        },

        fetchPropertyType() {
            $.ajax({
                url: this.apiUrl,
                method: 'GET',
                headers: {
                    'Authorization': `Bearer ${this.token}`
                },
                success: (response) => {
                    if (response.code === 1000 && response.result) {
                        this.renderOptions(response.result)
                    } else {
                        console.error("Không lấy được loại BĐS", response);
                    }
                },
                error: (err) => {
                    console.error("Lỗi khi gọi API loại BĐS:", err);
                }
            })
        },

        renderOptions(data) {
            const $select = $('#propertyTypeSelect')
            $select.empty()

            $select.append(`<option value = ""> Tất cả </option>`)
            data.forEach(item => {
                $select.append(`<option value = "${item.id}">${item.name}</option>`)
            })
        }
    }
    PropertyType.init()

    //========= Trang thai
    const PropertyStatus = {
        apiUrl: "http://localhost:8080/api/property-statuses/getAll",
        token: localStorage.getItem('accessToken'),

        translations: {
            active: "Hoạt động",
            completed: "Hoàn thành",
            paused: "Tạm dừng",
            pending: "Đang chờ",
            approved: "Đã duyệt",
            rejected: "Từ chối"
        },
        init() {
            this.fetchPropertyStatus()
        },

        fetchPropertyStatus() {
            $.ajax({
                url: this.apiUrl,
                method: 'GET',
                headers: {
                    'Authorization': `Bearer ${this.token}`
                },
                success: (response) => {
                    if (response.code === 1000 && Array.isArray(response.result)) {
                        this.renderOptions(response.result)
                    } else {
                        console.error("Không lấy được loại BĐS", response);
                    }
                },
                error: (err) => {
                    console.error("Lỗi khi gọi API loại BĐS:", err);
                }
            })
        },

        renderOptions(data) {
            const $select = $('#statusFilter')
            $select.empty()

            $select.append(`<option value = ""> Tất cả </option>`)
            data.forEach(item => {
                const viLabel = this.translations[item.name] || item.name
                $select.append(`<option value = "${item.id}">${viLabel}</option>`)
            })
        }
    }
    PropertyStatus.init()

    // Category
    const PropertyCategory = {
        apiUrl: "http://localhost:8080/api/property-categories/getAll",
        token: localStorage.getItem('accessToken'),

        init() {
            this.fetchPropertyCategory()
        },

        fetchPropertyCategory() {
            $.ajax({
                url: this.apiUrl,
                method: 'GET',
                headers: {
                    'Authorization': `Bearer ${this.token}`
                },
                success: (response) => {
                    if (response.code === 1000 && response.result) {
                        this.renderOptions(response.result)
                    } else {
                        console.error("Không lấy được danh mục BĐS", response);
                    }
                },
                error: (err) => {
                    console.error("Lỗi khi gọi API danh mục BĐS:", err);
                }
            })
        },

        renderOptions(data) {
            const $select = $('#propertyCategory')
            $select.empty()

            $select.append(`<option value = ""> Tất cả </option>`)
            data.forEach(item => {
                $select.append(`<option value = "${item.id}">${item.name}</option>`)
            })
        }
    }
    PropertyCategory.init()

    // Du an
    const Project = {
        apiUrl: "http://localhost:8080/api/projects/getAll",
        token: localStorage.getItem('accessToken'),

        init() {
            this.fetchProject()
        },

        fetchProject() {
            $.ajax({
                url: this.apiUrl,
                method: 'GET',
                headers: {
                    'Authorization': `Bearer ${this.token}`
                },
                success: (response) => {
                    if (response.code === 1000 && response.result) {
                        this.renderOptions(response.result)
                    } else {
                        console.error("Không lấy được danh mục BĐS", response);
                    }
                },
                error: (err) => {
                    console.error("Lỗi khi gọi API danh mục BĐS:", err);
                }
            })
        },

        renderOptions(data) {
            const $select = $('#projectSelect')
            $select.empty()

            $select.append(`<option value = ""> Tất cả </option>`)
            data.forEach(item => {
                $select.append(`<option value = "${item.id}">${item.name}</option>`)
            })
        }
    }
    Project.init()

    // Thành phố
    const City = {
        apiUrl: "http://localhost:8080/api/city/getAll",
        data: [],
        init() {
            this.fetchCity()
        },
        fetchCity() {
            $.ajax({
                url: this.apiUrl,
                method: 'GET',
                headers: {
                    'Authorization': `Bearer ${localStorage.getItem('accessToken')}`
                },
                success: (response) => {
                    if (response.code === 1000 && response.result) {
                        this.data = response.result
                        this.renderOptions(response.result)
                        this.bindChangeEvent()
                    } else {
                        console.error("Không lấy được tỉnh/thành phố", response)
                    }
                },
                error: (err) => {
                    console.error("Lỗi khi gọi API tỉnh/thành phố:", err)
                }
            })
        },
        renderOptions(data) {
            const $select = $('#citySelect')
            $select.empty()
            $select.append(`<option value="">Chọn tỉnh/thành phố</option>`)
            data.forEach(item => {
                $select.append(`<option value="${item.id}">${item.name}</option>`)
            })
        },
        bindChangeEvent() {
            $('#citySelect').on('change', (e) => {
                const cityId = parseInt($(e.target).val())

                if (!cityId) {
                    // Khi chưa chọn thành phố hoặc chọn "Tất cả"
                    District.resetSelect()
                    return
                }

                // Tìm thành phố được chọn và render quận/huyện
                const city = this.data.find(c => c.id === cityId)
                if (city && city.districts) {
                    District.renderOptions(city.districts)
                    $('#districtSelect').prop('disabled', false)
                } else {
                    District.resetSelect()
                }
            })
        }
    }
    // Quận / Huyện
    const District = {
        renderOptions(data) {
            const $select = $('#districtSelect')
            $select.empty()
            $select.append(`<option value="">Tất cả</option>`)
            data.forEach(item => {
                $select.append(`<option value="${item.id}">${item.name}</option>`)
            })
        },
        resetSelect() {
            const $select = $('#districtSelect')
            $select.empty()
            $select.append(`<option value="">Tất cả</option>`)
            $select.prop('disabled', true)
        },
        init() {
            // Khởi tạo select quận/huyện ở trạng thái disabled
            this.resetSelect()
        }
    }
    // Khởi tạo
    City.init()
    District.init()
    // Load Proper ties
    // Load Properties - Card View
    const PropertiesList = {
        apiUrl: "http://localhost:8080/api/properties/getAllProperties",
        token: localStorage.getItem('accessToken'),
        allData: [],
        currentPage: 1,
        itemsPerPage: 20,

        init() {
            this.loadData();
            this.setupPaginationControls();
        },

        loadData() {
            const self = this;

            // Hiển thị loading
            $('#propertyCardGrid').html('<div class="col-12 text-center py-5"><div class="spinner-border text-primary" role="status"><span class="visually-hidden">Đang tải...</span></div></div>');

            $.ajax({
                url: self.apiUrl,
                type: 'GET',
                headers: {
                    'Authorization': `Bearer ${self.token}`
                },
                success: (response) => {
                    let data = [];

                    if (Array.isArray(response)) {
                        data = response;
                    } else if (response && response.result && Array.isArray(response.result)) {
                        data = response.result;
                    }

                    if (data.length > 0) {

                        data.sort((a, b) => new Date(b.createdDate) - new Date(a.createdDate))

                        self.allData = data;
                        self.currentPage = 1;
                        self.renderCards();
                        self.updatePagination();
                    } else {
                        self.allData = [];
                        self.renderCards();
                        self.updatePagination();
                        console.warn("Không lấy được danh sách BDS", response);
                    }
                },
                error: (err) => {
                    console.error("Lỗi khi gọi API danh sách BĐS:", err);
                    $('#propertyCardGrid').html('<div class="col-12 text-center text-danger py-5"><p>Không thể tải dữ liệu. Vui lòng thử lại!</p></div>');
                }
            });
        },

        renderCards() {
            const container = $('#propertyCardGrid');
            container.empty();

            if (this.allData.length === 0) {
                container.html('<div class="col-12 text-center text-muted py-5"><p>Không có dữ liệu bất động sản</p></div>');
                return;
            }

            const start = (this.currentPage - 1) * this.itemsPerPage;
            const end = start + this.itemsPerPage;
            const paginatedData = this.allData.slice(start, end);

            paginatedData.forEach((property) => {
                const imgUrl = property.imageUrls && property.imageUrls.length > 0
                    ? property.imageUrls[0]
                    : 'https://via.placeholder.com/280x180?text=No+Image';

                const price = parseFloat(property.price);
                let priceText = '';
                if (price >= 1000000000) {
                    priceText = `${(price / 1000000000).toFixed(1)} tỷ`;
                } else if (price >= 1000000) {
                    priceText = `${(price / 1000000).toFixed(0)} triệu`;
                } else {
                    priceText = `${price.toLocaleString('vi-VN')}đ`;
                }


                let statusClass = 'bg-secondary';
                let statusText = property.statusName || 'N/A';

                if (property.statusName === 'active') {
                    statusClass = 'bg-success';
                    statusText = 'Hoạt động';
                } else if (property.statusName === 'completed') {
                    statusClass = 'bg-primary';
                    statusText = 'Hoàn thành';
                } else if (property.statusName === 'paused') {
                    statusClass = 'bg-warning';
                    statusText = 'Tạm dừng';
                } else if (property.statusName === 'pending') {
                    statusClass = 'bg-info';
                    statusText = 'Đang chờ';
                } else if (property.statusName === 'approved') {
                    statusClass = 'bg-success';
                    statusText = 'Đã duyệt';
                } else if (property.statusName === 'rejected') {
                    statusClass = 'bg-danger';
                    statusText = 'Từ chối';
                }

                // ============================================
                // PROPERTY CARD HTML
                // ============================================
                const card = `
                    <div class="col-lg-3 col-md-6 col-sm-12 col-12">
                        <div class="property-card">
                            <!-- Image Section -->
                            <div class="property-image">
                                <img src="${imgUrl}" alt="${property.title}" onerror="this.src='https://via.placeholder.com/400x280?text=No+Image'">
                                <div class="image-overlay"></div>
                                <span class="property-status ${statusClass}">${statusText}</span>
                                <button class="favorite-btn" title="Yêu thích">
                                    <i class="bi bi-heart"></i>
                                </button>
                            </div>
                
                            <!-- Content Section -->
                            <div class="property-content">
                                <!-- Title -->
                                <h3 class="property-title">${property.title || 'N/A'}</h3>
                
                                <!-- Location -->
                                <div class="property-location">
                                    <i class="bi bi-geo-alt-fill"></i>
                                    <span>${property.address || ''}, ${property.district || ''}, ${property.city || ''}</span>
                                </div>
                                <!-- Price & Actions -->
                                <div class="property-footer">
                                    <div class="property-price">
                                        <span class="price-label">Giá công khai</span>
                                        <span class="price-value">${priceText}</span>
                                    </div>
                                    <div class="property-actions">
                                        <button class="action-btn view-btn" data-id="${property.id}" 
                                                data-bs-toggle="modal" data-bs-target="#viewPropertyModal" 
                                                title="Xem chi tiết">
                                            <i class="bi bi-eye-fill"></i>
                                        </button>
                                        <button class="action-btn edit-btn" data-id="${property.id}"
                                                data-bs-toggle="modal" data-bs-target="#editPropertyModal" 
                                                title="Chỉnh sửa">
                                            <i class="bi bi-pencil-fill"></i>
                                        </button>
                                        <button class="action-btn delete-btn" data-id="${property.id}" 
                                                title="Xóa">
                                            <i class="bi bi-trash-fill"></i>
                                        </button>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                `
                container.append(card)
            })

            this.attachEventHandlers()
        },

        attachEventHandlers() {
            const self = this;

            $('#propertyCardGrid').on('click', '.delete-btn', function () {
                const id = $(this).data('id');
                self.deleteProperty(id);
            });

            $('#propertyCardGrid').on('click', '.view-btn', function () {
                const id = $(this).data('id');
                self.viewPropertyDetail(id);
            });

            $('#propertyCardGrid').on('click', '.edit-btn', function () {
                const id = $(this).data('id');
                self.loadPropertyForEdit(id);
            });
        },
        setupPaginationControls() {
            const self = this;

            // Xử lý thay đổi số lượng items per page
            $('#itemsPerPage').on('change', function () {
                self.itemsPerPage = parseInt($(this).val());
                self.currentPage = 1;
                self.renderCards();
                self.updatePagination();
            });

            // Xử lý nút phân trang
            $(document).on('click', '.pagination button', function () {
                if ($(this).hasClass('page-btn')) {
                    self.currentPage = parseInt($(this).data('page'));
                    self.renderCards();
                    self.updatePagination();
                    window.scrollTo(0, 0);
                } else if ($(this).hasClass('prev-btn')) {
                    if (self.currentPage > 1) {
                        self.currentPage--;
                        self.renderCards();
                        self.updatePagination();
                        window.scrollTo(0, 0);
                    }
                } else if ($(this).hasClass('next-btn')) {
                    const maxPage = Math.ceil(self.allData.length / self.itemsPerPage);
                    if (self.currentPage < maxPage) {
                        self.currentPage++;
                        self.renderCards();
                        self.updatePagination();
                        window.scrollTo(0, 0);
                    }
                }
            });
        },
        updatePagination() {
            const totalPages = Math.ceil(this.allData.length / this.itemsPerPage);
            const totalItems = this.allData.length;
            const start = (this.currentPage - 1) * this.itemsPerPage + 1;
            const end = Math.min(this.currentPage * this.itemsPerPage, totalItems);

            // Update info text
            $('#paginationInfo').text(`Hiển thị ${start} đến ${end} trên tổng số ${totalItems} bản ghi`);
            // Render pagination buttons
            const paginationContainer = $('#paginationControls');
            paginationContainer.empty();

            // Previous button
            paginationContainer.append(`
            <button class="btn btn-sm btn-outline-secondary prev-btn" ${this.currentPage === 1 ? 'disabled' : ''}>
                <i class="bi bi-chevron-left"></i> Trước
            </button>
        `);

            // Page buttons
            let startPage = Math.max(1, this.currentPage - 2);
            let endPage = Math.min(totalPages, this.currentPage + 2);

            if (startPage > 1) {
                paginationContainer.append(`<button class="btn btn-sm btn-outline-secondary page-btn" data-page="1">1</button>`);
                if (startPage > 2) {
                    paginationContainer.append(`<span class="mx-1">...</span>`);
                }
            }

            for (let i = startPage; i <= endPage; i++) {
                const activeClass = i === this.currentPage ? 'btn-primary' : 'btn-outline-secondary';
                paginationContainer.append(`
                <button class="btn btn-sm ${activeClass} page-btn" data-page="${i}">${i}</button>
            `);
            }

            if (endPage < totalPages) {
                if (endPage < totalPages - 1) {
                    paginationContainer.append(`<span class="mx-1">...</span>`);
                }
                paginationContainer.append(`<button class="btn btn-sm btn-outline-secondary page-btn" data-page="${totalPages}">${totalPages}</button>`);
            }

            // Next button
            paginationContainer.append(`
            <button class="btn btn-sm btn-outline-secondary next-btn" ${this.currentPage === totalPages ? 'disabled' : ''}>
                Tiếp <i class="bi bi-chevron-right"></i>
            </button>
        `);
        },
        deleteProperty(id) {
            if (confirm('Bạn có chắc chắn muốn xóa bất động sản này?')) {
                $.ajax({
                    url: `http://localhost:8080/api/properties/delete/${id}`,
                    method: 'DELETE',
                    headers: {
                        'Authorization': `Bearer ${this.token}`
                    },
                    success: (response) => {
                        alert('Xóa thành công!');
                        this.loadData();
                    },
                    error: (err) => {
                        console.error("Lỗi khi xóa:", err);
                        alert('Xóa thất bại!');
                    }
                });
            }
        },
        viewPropertyDetail(id) {
            const property = this.allData.find(p => p.id === id);
            if (property) {
                this.renderPropertyDetail(property);
            } else {
                alert('Không tìm thấy BDS');
            }
        },
        loadPropertyForEdit(id) {
            const property = this.allData.find(p => p.id === id);
            if (property) {
                // Load edit form data
                console.log('Edit property:', property);
            }
        },
        renderPropertyDetail(data) {
            const carouselInner = $('#propertyCarousel .carousel-inner');
            const carouselIndicators = $('#propertyCarousel .carousel-indicators');
            const thumbnailGallery = $('#viewPropertyModal .d-flex.gap-2.mb-3.property-image');

            carouselInner.empty();
            carouselIndicators.empty();
            thumbnailGallery.empty();

            if (data.imageUrls && data.imageUrls.length > 0) {
                data.imageUrls.forEach((url, index) => {
                    carouselInner.append(`
                    <div class="carousel-item ${index === 0 ? 'active' : ''}">
                        <img src="${url}" class="d-block w-100" alt="Property ${index}"
                             style="height: 400px; object-fit: cover;">
                    </div>
                `);

                    carouselIndicators.append(`
                    <button type="button" data-bs-target="#propertyCarousel" data-bs-slide-to="${index}"
                            class="${index === 0 ? 'active' : ''}" aria-label="Slide ${index + 1}"></button>
                `);

                    thumbnailGallery.append(`
                    <img src="${url}" class="img-thumbnail" style="width: 80px; height: 60px; object-fit: cover; cursor: pointer;"
                         data-bs-target="#propertyCarousel" data-bs-slide-to="${index}">
                `);
                });
            } else {
                carouselInner.html(`
                <div class="carousel-item active">
                    <img src="https://via.placeholder.com/800x400?text=No+Image" class="d-block w-100" alt="No image"
                         style="height: 400px; object-fit: cover;">
                </div>
            `);
            }

            const price = parseFloat(data.price);
            let priceText = '';
            if (price >= 1000000000) {
                priceText = `${(price / 1000000000).toFixed(3)} tỷ VNĐ`;
            } else if (price >= 1000000) {
                priceText = `${(price / 1000000).toFixed(3)} triệu VNĐ`;
            } else {
                priceText = `${price.toLocaleString('vi-VN')} VNĐ`;
            }

            $('#viewPropertyModal .modal-body .property-description').html(data.description || 'Chưa có mô tả'); // 31/10/2025 chuyển text thanh html
            $('#viewPropertyModal .modal-body .property-title').text(data.title || 'N/A');
            $('#viewPropertyModal .modal-body .property-price').text(priceText);

            // const statusText = data.statusName === 'active' ? 'Hoạt động' : 'Đã thuê';
            // const statusClass = data.statusName === 'active' ? 'bg-success' : 'bg-secondary';

            let statusClass = 'bg-secondary';
            let statusText = data.statusName || 'N/A'

            if(data.statusName === 'active'){
                statusClass = 'bg-success'
                statusText = 'Hoạt động'
            }else if (data.statusName === 'completed') {
                statusClass = 'bg-primary';
                statusText = 'Hoàn thành';
            } else if (data.statusName === 'paused') {
                statusClass = 'bg-warning';
                statusText = 'Tạm dừng';
            } else if (data.statusName === 'pending') {
                statusClass = 'bg-info';
                statusText = 'Đang chờ';
            } else if (data.statusName === 'approved') {
                statusClass = 'bg-success';
                statusText = 'Đã duyệt';
            } else if (data.statusName === 'rejected') {
                statusClass = 'bg-danger';
                statusText = 'Từ chối';
            }
            $('#viewPropertyModal .modal-body .property-badges').html(`
            <span class="badge bg-info">${data.typeName}</span>
            <span class="badge ${statusClass}">${statusText}</span>
            <span class="badge bg-primary">${data.categoryName}</span>
            `);

            $('#viewPropertyModal .card-body .property-quick-info').html(`  
                <div class="row g-3">
                    <!-- Diện tích -->
                    <div class="col-6 col-md-4 col-lg-3">
                        <div class="card h-100 shadow-sm border-0">
                            <div class="card-body text-center p-3">
                                <i class="bi bi-rulers text-primary fs-2 d-block mb-2"></i>
                                <small class="text-muted d-block mb-1">Diện tích</small>
                                <div class="fw-bold text-dark">${data.area || 0} m²</div>
                            </div>
                        </div>
                    </div>
                
                    <!-- Phòng ngủ -->
                    <div class="col-6 col-md-4 col-lg-3">
                        <div class="card h-100 shadow-sm border-0">
                            <div class="card-body text-center p-3">
                                <i class="bi bi-door-closed text-success fs-2 d-block mb-2"></i>
                                <small class="text-muted d-block mb-1">Phòng ngủ</small>
                                <div class="fw-bold text-dark">${data.room || 0} phòng</div>
                            </div>
                        </div>
                    </div>
                
                    <!-- Phòng tắm -->
                    <div class="col-6 col-md-4 col-lg-3">
                        <div class="card h-100 shadow-sm border-0">
                            <div class="card-body text-center p-3">
                                <i class="bi bi-droplet text-info fs-2 d-block mb-2"></i>
                                <small class="text-muted d-block mb-1">Phòng tắm</small>
                                <div class="fw-bold text-dark">${data.bathroom || 0} phòng</div>
                            </div>
                        </div>
                    </div>
                
                    <!-- Hướng nhà -->
                    <div class="col-6 col-md-4 col-lg-3">
                        <div class="card h-100 shadow-sm border-0">
                            <div class="card-body text-center p-3">
                                <i class="bi bi-compass text-warning fs-2 d-block mb-2"></i>
                                <small class="text-muted d-block mb-1">Hướng nhà</small>
                                <div class="fw-bold text-dark">${data.direction || 'N/A'}</div>
                            </div>
                        </div>
                    </div>
                
                    <!-- Hướng ban công -->
                    <div class="col-6 col-md-4 col-lg-3">
                        <div class="card h-100 shadow-sm border-0">
                            <div class="card-body text-center p-3">
                                <i class="bi bi-balloon text-purple fs-2 d-block mb-2" style="color: #6f42c1;"></i>
                                <small class="text-muted d-block mb-1">Hướng ban công</small>
                                <div class="fw-bold text-dark">${data.balconyDirection || 'Không'}</div>
                            </div>
                        </div>
                    </div>
                
                    <!-- Số tầng -->
                    <div class="col-6 col-md-4 col-lg-3">
                        <div class="card h-100 shadow-sm border-0">
                            <div class="card-body text-center p-3">
                                <i class="bi bi-building text-secondary fs-2 d-block mb-2"></i>
                                <small class="text-muted d-block mb-1">Số tầng</small>
                                <div class="fw-bold text-dark">${data.floorCount || 0} tầng</div>
                            </div>
                        </div>
                    </div>
                
                    <!-- Đường vào -->
                    <div class="col-6 col-md-4 col-lg-3">
                        <div class="card h-100 shadow-sm border-0">
                            <div class="card-body text-center p-3">
                                <i class="bi bi-arrow-left-right text-danger fs-2 d-block mb-2"></i>
                                <small class="text-muted d-block mb-1">Đường vào</small>
                                <div class="fw-bold text-dark">${data.frontWidth || 0} m</div>
                            </div>
                        </div>
                    </div>
                
                    <!-- Mặt tiền -->
                    <div class="col-6 col-md-4 col-lg-3">
                        <div class="card h-100 shadow-sm border-0">
                            <div class="card-body text-center p-3">
                                <i class="bi bi-house text-dark fs-2 d-block mb-2"></i>
                                <small class="text-muted d-block mb-1">Mặt tiền</small>
                                <div class="fw-bold text-dark">${data.roadWidth || 0} m</div>
                            </div>
                        </div>
                    </div>
                
                    <!-- Nội thất -->
                    <div class="col-6 col-md-4 col-lg-3">
                        <div class="card h-100 shadow-sm border-0">
                            <div class="card-body text-center p-3">
                                <i class="bi bi-lamp text-warning fs-2 d-block mb-2"></i>
                                <small class="text-muted d-block mb-1">Nội thất</small>
                                <div class="fw-bold text-dark">${data.furnitureLabel || 'Chưa có'}</div>
                            </div>
                        </div>
                    </div>
                    <hr>
<!--                    Thông tin liên hệ-->
                    <div class="card mt-4 border-0 shadow-sm">
                        <div class="card-body">
                            <h6 class="fw-semibold mb-3 text-primary">
                                <i class="bi bi-person-lines-fill me-2"></i>Thông tin liên hệ
                            </h6>
                            <div class="row g-3">
                                <div class="col-md-4 col-sm-6">
                                    <div class="d-flex align-items-center">
                                        <i class="bi bi-person-circle text-secondary fs-4 me-2"></i>
                                        <div>
                                            <small class="text-muted d-block">Người liên hệ</small>
                                            <div class="fw-bold text-dark">${data.contactName || 'Không rõ'}</div>
                                        </div>
                                    </div>
                                </div>
                
                                <div class="col-md-4 col-sm-6">
                                    <div class="d-flex align-items-center">
                                        <i class="bi bi-telephone text-success fs-4 me-2"></i>
                                        <div>
                                            <small class="text-muted d-block">Số điện thoại</small>
                                            <div class="fw-bold text-dark">${data.contactPhone || 'Không có'}</div>
                                        </div>
                                    </div>
                                </div>
                
                               <div class="col-md-4 col-sm-6">
                                    <div class="d-flex align-items-center">
                                        
                                        <span class="bi bi-envelope text-info fs-4 me-2" aria-hidden="true"></span>
                                        
                                        <div>
                                            <span class="text-muted d-block">Email</span>
                                            
                                            ${
                                                data.contactEmail
                                                    ? // NẾU CÓ EMAIL: Render ra một thẻ <a>
                                                    `<a href="mailto:${data.contactEmail}" class="fw-bold text-dark text-decoration-none">
                                                     ${data.contactEmail}
                                                   </a>`
                                                    : // NẾU KHÔNG CÓ EMAIL: Render ra văn bản tĩnh
                                                    `<div class="fw-bold text-dark">Không có</div>`
                                            }
                                
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
                         
        `);
            const formatDate = (dateStr) => {
                if (!dateStr) return 'N/A';
                const date = new Date(dateStr);
                return date.toLocaleDateString('vi-VN');
            };
            $('#viewPropertyModal .property-details-container').html(`
    <div class="row g-3">
        <!-- Dự án -->
        <div class="col-md-6">
            <div class="d-flex align-items-center p-3 bg-white rounded">
                <div class="flex-shrink-0">
                    <div class="rounded-circle bg-primary bg-opacity-10 d-flex align-items-center justify-content-center" 
                         style="width: 40px; height: 40px;">
                        <i class="bi bi-building text-primary"></i>
                    </div>
                </div>
                <div class="flex-grow-1 ms-3">
                    <small class="text-muted d-block">Dự án</small>
                    <div class="fw-semibold text-dark">${data.projectName || 'N/A'}</div>
                </div>
            </div>
        </div>

        <!-- Địa chỉ -->
        <div class="col-md-6">
            <div class="d-flex align-items-center p-3 bg-white rounded">
                <div class="flex-shrink-0">
                    <div class="rounded-circle bg-success bg-opacity-10 d-flex align-items-center justify-content-center" 
                         style="width: 40px; height: 40px;">
                        <i class="bi bi-geo-alt text-success"></i>
                    </div>
                </div>
                <div class="flex-grow-1 ms-3">
                    <small class="text-muted d-block">Địa chỉ</small>
                    <div class="fw-semibold text-dark">${data.address || 'N/A'}</div>
                </div>
            </div>
        </div>

        <!-- Quận/Huyện -->
        <div class="col-md-6">
            <div class="d-flex align-items-center p-3 bg-white rounded">
                <div class="flex-shrink-0">
                    <div class="rounded-circle bg-info bg-opacity-10 d-flex align-items-center justify-content-center" 
                         style="width: 40px; height: 40px;">
                        <i class="bi bi-pin-map text-info"></i>
                    </div>
                </div>
                <div class="flex-grow-1 ms-3">
                    <small class="text-muted d-block">Quận/Huyện</small>
                    <div class="fw-semibold text-dark">${data.district || 'N/A'}</div>
                </div>
            </div>
        </div>

        <!-- Thành phố -->
        <div class="col-md-6">
            <div class="d-flex align-items-center p-3 bg-white rounded ">
                <div class="flex-shrink-0">
                    <div class="rounded-circle bg-warning bg-opacity-10 d-flex align-items-center justify-content-center" 
                         style="width: 40px; height: 40px;">
                        <i class="bi bi-map text-warning"></i>
                    </div>
                </div>
                <div class="flex-grow-1 ms-3">
                    <small class="text-muted d-block">Thành phố</small>
                    <div class="fw-semibold text-dark">${data.city || 'N/A'}</div>
                </div>
            </div>
        </div>

        <!-- Người tạo -->
        <div class="col-md-6">
            <div class="d-flex align-items-center p-3 bg-white rounded ">
                <div class="flex-shrink-0">
                    <div class="rounded-circle bg-secondary bg-opacity-10 d-flex align-items-center justify-content-center" 
                         style="width: 40px; height: 40px;">
                        <i class="bi bi-person text-secondary"></i>
                    </div>
                </div>
                <div class="flex-grow-1 ms-3">
                    <small class="text-muted d-block">Người tạo</small>
                    <div class="fw-semibold text-dark">${data.createdBy || 'N/A'}</div>
                </div>
            </div>
        </div>

        <!-- Ngày tạo -->
        <div class="col-md-6">
            <div class="d-flex align-items-center p-3 bg-white rounded">
                <div class="flex-shrink-0">
                    <div class="rounded-circle bg-danger bg-opacity-10 d-flex align-items-center justify-content-center" 
                         style="width: 40px; height: 40px;">
                        <i class="bi bi-calendar text-danger"></i>
                    </div>
                </div>
                <div class="flex-grow-1 ms-3">
                    <small class="text-muted d-block">Ngày tạo</small>
                    <div class="fw-semibold text-dark">${formatDate(data.createdDate)}</div>
                </div>
            </div>
        </div>

        <!-- Cập nhật -->
        <div class="col-md-6">
            <div class="d-flex align-items-center p-3 bg-white rounded ">
                <div class="flex-shrink-0">
                    <div class="rounded-circle bg-dark bg-opacity-10 d-flex align-items-center justify-content-center" 
                         style="width: 40px; height: 40px;">
                        <i class="bi bi-clock-history text-dark"></i>
                    </div>
                </div>
                <div class="flex-grow-1 ms-3">
                    <small class="text-muted d-block">Cập nhật</small>
                    <div class="fw-semibold text-dark">${formatDate(data.modifiedDate)}</div>
                </div>
            </div>
        </div>
    </div>
`);
            $('#viewPropertyModal .btn-warning').attr('data-property-id', data.id);
        },
        reload() {
            this.loadData();
        }
    };
    PropertiesList.init();

    /*   Bản cũ của propertylist
    const PropertiesList = {
            apiUrl: "http://localhost:8080/api/properties/getAllProperties",
            token: localStorage.getItem('accessToken'),
            table: null,

            init() {
                this.loadData()
            },

            loadData() {

                const self = this // luu tham chiếu

                if (self.table) {
                    self.table.destroy() // tồn tài hủy nó
                }

                self.table = $('#propertyTable').DataTable({
                    serverSide: false,
                    processing: true,
                    ajax: {
                        url: self.apiUrl,
                        type: 'GET',
                        headers: {
                            'Authorization': `Bearer ${self.token}`
                        },
                        dataSrc: function (response) {
                            if (Array.isArray(response)) {
                                return response
                            }
                            console.error("Không lấy được danh sách BDS ", response)
                            return []
                        },
                        error: function (err) {
                            console.error("Lỗi khi gọi API danh sách BĐS:", err);
                            alert("Không thể tải dữ liệu. Vui lòng thử lại!");
                        }
                    },

                    columns: [
                        {data: 'id'},
                        {
                            data: 'imageUrls',
                            render: function (data) {
                                const imgUrl = data && data.length > 0
                                    ? data[0]
                                    : 'https://via.placeholder.com/100'
                                return `<img src="${imgUrl}" alt="Property" class="img-thumbnail"
                                    style="width: 60px; height: 45px; object-fit: cover;">`
                            },
                            orderable: false
                        },

                        {
                            data: null,
                            render: function (data) {
                                return `
                                <div style="display: flex; flex-direction: column; gap: 2px;">
                                    <strong>${data.typeName || 'N/A'}</strong>
                                    <small class="text-muted">${data.area || 0} m²</small>
                                </div>
                                `;
                            }
                        }
                        ,

                        {
                            data: null,
                            render: function (data) {
                                return `
                                <strong>${data.title || 'N/A'}</strong><br>
                                <small class="text-muted">${data.address || ''}, ${data.district || ''}, ${data.city || ''}</small>
                            `;
                            }
                        },
                        {
                            data: 'price',
                            render: function (data) {
                                const price = parseFloat(data);
                                if (price >= 1000000000) {
                                    return `<span class="text-danger fw-bold">${(price / 1000000000).toFixed(1)} tỷ</span>`;
                                } else if (price >= 1000000) {
                                    return `<span class="text-danger fw-bold">${(price / 1000000).toFixed(0)} triệu</span>`;
                                }
                                return `<span class="text-danger fw-bold">${price.toLocaleString('vi-VN')} đ</span>`;
                            }
                        },
                        {
                            data: 'statusName',
                            render: function (data, type, row) {
                                const statusTranslations = {
                                    active: "Hoạt động",
                                    completed: "Hoàn thành",
                                    paused: "Tạm dừng",
                                    pending: "Đang chờ",
                                    approved: "Đã duyệt",
                                    rejected: "Từ chối"
                                }
                                const statusText = statusTranslations[data] || data || 'N/A'

                                let statusClass = 'bg-secondary'
                                if(data === 'active') statusClass = 'bg-success'
                                else if(data === 'completed') statusClass = 'bg-primary'
                                else if(data === 'paused') statusClass = 'bg-warning'
                                else if(data === 'pending') statusClass = 'bg-info'
                                else if(data === 'approved') statusClass = 'bg-success'
                                else if(data === 'rejected') statusClass = 'bg-danger'
                                return `<span class="badge ${statusClass}">${statusText}</span>`;
                            }
                        },
                        {
                            data: 'id',
                            render: function (data) {
                                return `
                                <button class="btn btn-sm btn-outline-info view-btn" data-id="${data}"
                                        data-bs-toggle="modal" data-bs-target="#viewPropertyModal" title="Xem chi tiết">
                                    <i class="bi bi-eye"></i>
                                </button>
                                <button class="btn btn-sm btn-outline-warning edit-btn" data-id="${data}"
                                        data-bs-toggle="modal" data-bs-target="#editPropertyModal" title="Chỉnh sửa">
                                    <i class="bi bi-pencil"></i>
                                </button>
                                <button class="btn btn-sm btn-outline-danger delete-btn" data-id="${data}" title="Xóa">
                                    <i class="bi bi-trash"></i>
                                </button>
                            `;
                            },
                            orderable: false
                        }
                    ],
                    language: {
                        url: '//cdn.datatables.net/plug-ins/1.13.7/i18n/vi.json'
                    },
                    pageLength: 10,
                    responsive: true,
                    order: [[0, 'desc']]

                })

                // Xử lý sự kiện click cho các nút
                $('#propertyTable tbody').on('click', '.delete-btn', function () {
                    const id = $(this).data('id');
                    self.deleteProperty(id);
                });

                $('#propertyTable tbody').on('click', '.view-btn', function () {
                    const id = $(this).data('id');
                    self.viewPropertyDetail(id)
                });

                $('#propertyTable tbody').on('click', '.edit-btn', function () {
                    const id = $(this).data('id');
                    // Xử lý chỉnh sửa
                    console.log('Edit property:', id);
                });
            },

            deleteProperty(id) {
                if (confirm('Bạn có chắc chắn muốn xóa bất động sản này?')) {
                    $.ajax({
                        url: `http://localhost:8080/api/properties/delete/${id}`,
                        method: 'DELETE',
                        headers: {
                            'Authorization': `Bearer ${this.token}`
                        },
                        success: (response) => {
                            alert('Xóa thành công!');
                            this.table.ajax.reload();
                        },
                        error: (err) => {
                            console.error("Lỗi khi xóa:", err);
                            alert('Xóa thất bại!');
                        }
                    });
                }
            },
            viewPropertyDetail(id) {
                $.ajax({
                    url: this.apiUrl,
                    method: 'GET',
                    headers: {
                        'Authorization': `Bearer ${this.token}`
                    },
                    success: (response) => {
                        if (Array.isArray(response)) {
                            const property = response.find(p => p.id === id)
                            if (property) {
                                this.renderPropertyDetail(property)
                            } else {
                                alert('Không tìm thấy BDS')
                            }
                        }
                    },
                    error: (err) => {
                        console.error("Lỗi khi lấy chi tiết:", err);
                        alert('Không thể tải chi tiết bất động sản!');
                    }
                })
            },
            renderPropertyDetail(data) {
                const carouselInner = $('#propertyCarousel .carousel-inner')
                const carouselIndicators = $('#propertyCarousel .carousel-indicators')
                const thumbnailGallery = $('#viewPropertyModal .d-flex.gap-2.mb-3.property-image ')
                carouselInner.empty()
                carouselIndicators.empty()
                thumbnailGallery.empty()

                if (data.imageUrls && data.imageUrls.length > 0) {
                    data.imageUrls.forEach((url, index) => {
                        carouselInner.append(`
                            <div class="carousel-item ${index === 0 ? 'active' : ''}">
                                <img src= "${url}" class="d-block w-100 lazyload" alt="Property ${index}"
                                                 style="height: 400px; object-fit: cover;">
                            </div>
                        `)

                        carouselIndicators.append(`
                             <button type="button" data-bs-target="#propertyCarousel" data-bs-slide-to="${index}"
                                                class="${index === 0 ? 'active' : ''}"  aria-label="Slice ${index+1}"></button>
                        `)

                        thumbnailGallery.append(`
                             <img src="${url}" class="img-thumbnail"
                                         style="width: 80px; height: 60px; object-fit: cover; cursor: pointer;"
                                         data-bs-target="#propertyCarousel" data-bs-slide-to = "${index}">
                        `)
                    })
                } else {
                    carouselInner.html(`
                        <div class="carousel-item active">
                            <img src="https://via.placeholder.com/800x400?text=No+Image" class="d-block w-100" alt="No image"
                                 style="height: 400px; object-fit: cover;">
                        </div>
                    `);
                }

                // Lấy giá tiền
                const price = parseFloat(data.price)
                let priceText = ''

                if(price >= 1000000000) {
                    priceText = `${(price/1000000000).toFixed(3)} tỷ VNĐ`
                }else if(price >= 1000000) {
                    priceText = `${(price/1000000).toFixed(3)} triệu VNĐ`
                } else {
                    priceText = `${price.toLocaleString('vi-VN')} VNĐ`
                }
                $('#viewPropertyModal .modal-body .property-description').text(data.description || 'Chưa có mô tả')
                $('#viewPropertyModal .modal-body .property-title').text(data.title || 'N/A')
                $('#viewPropertyModal .modal-body .property-price').text(priceText || 'N/A')

                const statusText = data.statusName === 'active' ? 'Hoạt động' : 'Đã thuê';
                const statusClass = data.statusName === 'active' ? 'bg-success' : 'bg-secondary';
                // type
                $('#viewPropertyModal .modal-body .property-info').html(`
                    <span class="badge bg-info " title="Loại bất động sản">${data.typeName}</span>
                    <span class="badge ${statusClass}" title="Trạng thái">${statusText}</span>
                    <span class="badge bg-primary" title="Danh mục">${data.categoryName}</span>
                `)

                        // Update quick info card
                $('#viewPropertyModal .card-body .property-info-number').html(`
                    <div class="col-6">
                        <div class="d-flex align-items-center">
                            <i class="bi bi-rulers text-primary me-2" style="font-size: 1.5rem;"></i>
                            <div>
                                <small class="text-muted">Diện tích</small>
                                <div class="fw-bold">${data.area || 0} m²</div>
                            </div>
                        </div>
                    </div>
                    <div class="col-6">
                        <div class="d-flex align-items-center">
                            <i class="bi bi-door-open text-primary me-2" style="font-size: 1.5rem;"></i>
                            <div>
                                <small class="text-muted">Phòng ngủ</small>
                                <div class="fw-bold">${data.room || 0} phòng</div>
                            </div>
                        </div>
                    </div>
                    <div class="col-6">
                        <div class="d-flex align-items-center">
                            <i class="bi bi-droplet text-primary me-2" style="font-size: 1.5rem;"></i>
                            <div>
                                <small class="text-muted">Phòng tắm</small>
                                <div class="fw-bold">${data.bathroom || 0} phòng</div>
                            </div>
                        </div>
                    </div>
                    <div class="col-6">
                        <div class="d-flex align-items-center">
                            <i class="bi bi-compass text-primary me-2" style="font-size: 1.5rem;"></i>
                            <div>
                                <small class="text-muted">Hướng</small>
                                <div class="fw-bold">${data.direction || 'N/A'}</div>
                            </div>
                        </div>
                    </div>
                `)


                // Format dates
                const formatDate = (dateStr) => {
                    if (!dateStr) return 'N/A';
                    const date = new Date(dateStr);
                    return date.toLocaleDateString('vi-VN');
                };

                // Update detailed info table
                $('#viewPropertyModal .modal-body table').html(`
                    <tr>
                        <td style="width: 40%;"><i class="bi bi-building me-2 text-primary"></i><strong>Dự án:</strong></td>
                        <td>${data.projectName || 'N/A'}</td>
                    </tr>
                    <tr>
                        <td><i class="bi bi-geo-alt me-2 text-primary"></i><strong>Địa chỉ:</strong></td>
                        <td>${data.address || 'N/A'}</td>
                    </tr>
                    <tr>
                        <td><i class="bi bi-pin-map me-2 text-primary"></i><strong>Quận/Huyện:</strong></td>
                        <td>${data.district || 'N/A'}</td>
                    </tr>
                    <tr>
                        <td><i class="bi bi-pin-map me-2 text-primary"></i><strong>Thành phố:</strong></td>
                        <td>${data.city || 'N/A'}</td>
                    </tr>
                    <tr>
                        <td><i class="bi bi-person me-2 text-primary"></i><strong>Người tạo:</strong></td>
                        <td>${data.createdBy || 'N/A'}</td>
                    </tr>
                    <tr>
                        <td><i class="bi bi-calendar me-2 text-primary"></i><strong>Ngày tạo:</strong></td>
                        <td>${formatDate(data.createdDate)}</td>
                    </tr>
                    <tr>
                        <td><i class="bi bi-clock-history me-2 text-primary"></i><strong>Cập nhật:</strong></td>
                        <td>${formatDate(data.modifiedDate)}</td>
                    </tr>
                `)

                //
                $('#viewPropertyModal .btn-warning').attr('data-property-id', data.id);


            },

            reload() {
                if (this.table) {
                    this.table.ajax.reload();
                }
            }
        }
        PropertiesList.init();*/
    //Filter Nản cũ
    const PropertyFilter = {
        apiUrl: "http://localhost:8080/api/properties/filter",
        token: localStorage.getItem('accessToken'),
        filteredData: [], // Lưu data đã filter để render cards

        init() {
            this.bindEvents();
        },

        bindEvents() {
            const self = this;

            // Nút lọc - áp dụng filter
            $('#btnFilter').on('click', function (e) {
                e.preventDefault();
                self.applyFilter();
            });

            // Nút reset - xóa filter và load lại dữ liệu ban đầu
            $('#btnDefault').on('click', function (e) {
                e.preventDefault();
                self.resetFilter();
            });
        },

        /**
         * Thu thập tất cả tham số filter từ form
         * @returns {Object} - Object chứa các tham số filter đã được xử lý
         */
        getFilterParams() {
            const params = {};

            // === LẤY GIÁ TRỊ TỪ CÁC TRƯỜNG FORM ===

            // Các trường select dropdown
            const typeId = $('#propertyTypeSelect').val();           // ID loại BĐS (Căn hộ, Nhà phố, Đất nền...)
            const statusId = $('#statusFilter').val();               // ID trạng thái (active, completed, paused...)
            const categoryId = $('#propertyCategory').val();         // ID danh mục
            const projectId = $('#projectSelect').val();             // ID dự án
            const cityId = $('#citySelect').val();                   // ID tỉnh/thành phố
            const districtId = $('#districtSelect').val();           // ID quận/huyện

            // Các trường input số (giá và diện tích)
            const priceFrom = $('#priceFrom').val();                 // Giá từ (VNĐ)
            const priceTo = $('#priceTo').val();                     // Giá đến (VNĐ)
            const areaFrom = $('#areaFrom').val();                   // Diện tích từ (m²)
            const areaTo = $('#areaTo').val();                       // Diện tích đến (m²)

            // Các trường input text
            const createdBy = $('#createdBy').val() ? $('#createdBy').val().trim() : '';  // Người tạo
            const keyword = $('#keyword').val().trim();               // Từ khóa tìm kiếm

            // Lấy text hiển thị từ các option đã chọn (dùng cho fallback khi không có ID)
            const cityName = $('#citySelect option:selected').text().trim();
            const districtName = $('#districtSelect option:selected').text().trim();


            // === XỬ LÝ VÀ THÊM VÀO PARAMS ===

            // 1. Xử lý các ID đơn giản - chuyển sang số nguyên nếu có giá trị
            if (typeId) params.typeId = parseInt(typeId);
            if (statusId) params.statusId = parseInt(statusId);
            if (categoryId) params.categoryId = parseInt(categoryId);
            if (projectId) params.projectId = parseInt(projectId);

            // 2. Xử lý City (Tỉnh/Thành phố)
            // Ưu tiên gửi cityId nếu có, nếu không có ID thì gửi tên city
            if (cityId) {
                params.cityId = parseInt(cityId);
            } else if (cityName && cityName !== 'Tất cả' && cityName !== 'Chọn tỉnh/thành phố') {
                params.city = cityName;  // Fallback: gửi tên nếu không có ID
            }

            // 3. Xử lý District (Quận/Huyện) - phức tạp hơn vì cần kiểm tra quan hệ với City
            if (districtId) {
                // Nếu có cityId, cần validate district có thuộc city đã chọn không
                if (cityId && typeof City !== 'undefined') {
                    // Tìm dữ liệu city từ City.data (giả định có global object City)
                    const cityData = City.data.find(c => c.id === parseInt(cityId));

                    // Kiểm tra district có thuộc city không
                    if (cityData && cityData.districts.some(d => d.id === parseInt(districtId))) {
                        // District hợp lệ - thuộc city đã chọn
                        params.districtId = parseInt(districtId);
                    } else {
                        // District không thuộc city đã chọn -> gửi tên district thay vì ID
                        if (districtName && districtName !== 'Tất cả' && districtName !== 'Chọn quận/huyện') {
                            params.district = districtName;
                        }
                    }
                } else {
                    // Không có cityId -> chỉ gửi districtId
                    params.districtId = parseInt(districtId);
                }
            } else if (districtName && districtName !== 'Tất cả' && districtName !== 'Chọn quận/huyện') {
                // Không có districtId -> gửi tên district
                params.district = districtName;
            }

            // 4. Xử lý khoảng giá (Price Range)
            // Chỉ gửi nếu giá trị > 0 (tránh gửi giá trị 0 vô nghĩa)
            if (priceFrom && parseFloat(priceFrom) > 0) {
                params.priceFrom = parseFloat(priceFrom);
            }
            if (priceTo && parseFloat(priceTo) > 0) {
                params.priceTo = parseFloat(priceTo);
            }

            // 5. Xử lý khoảng diện tích (Area Range)
            // Chỉ gửi nếu giá trị > 0
            if (areaFrom && parseFloat(areaFrom) > 0) {
                params.areaFrom = parseFloat(areaFrom);
            }
            if (areaTo && parseFloat(areaTo) > 0) {
                params.areaTo = parseFloat(areaTo);
            }

            // 6. Xử lý text fields
            if (createdBy) params.createdBy = createdBy;
            if (keyword) params.keyword = keyword;

            console.log("📤 Params gửi lên API:", params);
            return params;
        },

        /**
         * Áp dụng filter và hiển thị kết quả dưới dạng cards
         */
        applyFilter() {
            const self = this;
            const params = this.getFilterParams();

            // Kiểm tra xem có điều kiện filter nào không
            if (Object.keys(params).length === 0) {
                this.showToast('Vui lòng chọn ít nhất 1 điều kiện để lọc', 'warning');
                return;
            }

            // Hiển thị loading
            $('#propertyCardGrid').html('<div class="col-12 text-center py-5"><div class="spinner-border text-primary" role="status"><span class="visually-hidden">Đang lọc...</span></div></div>');

            // Gọi API filter
            $.ajax({
                url: self.apiUrl,
                type: 'POST',
                data: JSON.stringify(params),
                contentType: 'application/json',
                headers: {
                    'Authorization': `Bearer ${self.token}`
                },
                success: function (response) {
                    console.log("API response (raw):", response);

                    let data = [];

                    if (response && response.code === 1000 && Array.isArray(response.result)) {
                        data = response.result;
                    } else if (Array.isArray(response)) {
                        data = response;
                    } else if (response && response.result && Array.isArray(response.result)) {
                        data = response.result;
                    }

                    console.log("Processed data:", data);

                    if (data.length > 0) {
                        // Lưu data và render
                        self.filteredData = data;
                        self.renderFilteredCards(data);
                        self.showToast(`Tìm thấy ${data.length} bất động sản phù hợp`, 'success');
                    } else {
                        // Không có kết quả
                        $('#propertyCardGrid').html('<div class="col-12 text-center text-muted py-5"><p>Không tìm thấy bất động sản nào phù hợp với điều kiện lọc</p></div>');
                        self.showToast(' Không tìm thấy bất động sản nào', 'info');
                    }

                    // Đóng offcanvas filter sau khi áp dụng
                    const offcanvas = bootstrap.Offcanvas.getInstance(
                        document.getElementById('advancedFilterOffcanvas')
                    );
                    if (offcanvas) {
                        offcanvas.hide();
                    }
                },
                error: function (err) {
                    console.error("Lỗi khi gọi API filter:", err);
                    $('#propertyCardGrid').html('<div class="col-12 text-center text-danger py-5"><p>Không thể lọc dữ liệu. Vui lòng thử lại!</p></div>');
                    self.showToast('Lỗi khi lọc dữ liệu!', 'danger');
                }
            });

            console.log("Filter đã được áp dụng với params:", params);
        },

        /**
         * Render cards từ dữ liệu đã filter (giống hệt PropertiesList.renderCards)
         */
        renderFilteredCards(data) {
            const container = $('#propertyCardGrid');
            container.empty();

            if (!data || data.length === 0) {
                container.html('<div class="col-12 text-center text-muted py-5"><p>Không có dữ liệu bất động sản</p></div>');
                return;
            }

            data.forEach((property) => {
                // Xử lý image URL
                const imgUrl = property.imageUrls && property.imageUrls.length > 0
                    ? property.imageUrls[0]
                    : 'https://via.placeholder.com/280x180?text=No+Image';

                // Xử lý giá - format theo tỷ/triệu
                const price = parseFloat(property.price);
                let priceText = '';
                if (price >= 1000000000) {
                    priceText = `${(price / 1000000000).toFixed(1)} tỷ`;
                } else if (price >= 1000000) {
                    priceText = `${(price / 1000000).toFixed(0)} triệu`;
                } else {
                    priceText = `${price.toLocaleString('vi-VN')}đ`;
                }

                // Xử lý status badge
                let statusClass = 'bg-secondary';
                let statusText = property.statusName || 'N/A';

                if (property.statusName === 'active') {
                    statusClass = 'bg-success';
                    statusText = 'Hoạt động';
                } else if (property.statusName === 'completed') {
                    statusClass = 'bg-primary';
                    statusText = 'Hoàn thành';
                } else if (property.statusName === 'paused') {
                    statusClass = 'bg-warning';
                    statusText = 'Tạm dừng';
                } else if (property.statusName === 'pending') {
                    statusClass = 'bg-info';
                    statusText = 'Đang chờ';
                } else if (property.statusName === 'approved') {
                    statusClass = 'bg-success';
                    statusText = 'Đã duyệt';
                } else if (property.statusName === 'rejected') {
                    statusClass = 'bg-danger';
                    statusText = 'Từ chối';
                }

                // Tạo HTML card
                const card = `
                <div class="col-lg-3 col-md-6 col-sm-12 col-12">
                    <div class="property-card">
                        <!-- Image Section -->
                        <div class="property-image">
                            <img src="${imgUrl}" alt="${property.title}" onerror="this.src='https://via.placeholder.com/400x280?text=No+Image'">
                            <div class="image-overlay"></div>
                            <span class="property-status ${statusClass}">${statusText}</span>
                            <button class="favorite-btn" title="Yêu thích">
                                <i class="bi bi-heart"></i>
                            </button>
                        </div>
            
                        <!-- Content Section -->
                        <div class="property-content">
                            <!-- Title -->
                            <h3 class="property-title">${property.title || 'N/A'}</h3>
            
                            <!-- Location -->
                            <div class="property-location">
                                <i class="bi bi-geo-alt-fill"></i>
                                <span>${property.address || ''}, ${property.district || ''}, ${property.city || ''}</span>
                            </div>
            
                            <!-- Features Grid -->
                            <div class="property-features">
                                <div class="feature-item">
                                    <div class="feature-icon">
                                        <i class="bi bi-rulers"></i>
                                    </div>
                                    <div class="feature-info">
                                        <span class="feature-value">${property.area || 0}</span>
                                        <span class="feature-label">m²</span>
                                    </div>
                                </div>
                                <div class="feature-item">
                                    <div class="feature-icon">
                                        <i class="bi bi-door-open"></i>
                                    </div>
                                    <div class="feature-info">
                                        <span class="feature-value">${property.room || 0}</span>
                                        <span class="feature-label">Phòng ngủ</span>
                                    </div>
                                </div>
                                <div class="feature-item">
                                    <div class="feature-icon">
                                        <i class="bi bi-droplet"></i>
                                    </div>
                                    <div class="feature-info">
                                        <span class="feature-value">${property.bathroom || 0}</span>
                                        <span class="feature-label">Phòng tắm</span>
                                    </div>
                                </div>
                            </div>
            
                            <!-- Price & Actions -->
                            <div class="property-footer">
                                <div class="property-price">
                                    <span class="price-label">Giá công khai</span>
                                    <span class="price-value">${priceText}</span>
                                </div>
                                <div class="property-actions">
                                    <button class="action-btn view-btn" data-id="${property.id}" 
                                            data-bs-toggle="modal" data-bs-target="#viewPropertyModal" 
                                            title="Xem chi tiết">
                                        <i class="bi bi-eye-fill"></i>
                                    </button>
                                    <button class="action-btn edit-btn" data-id="${property.id}"
                                            data-bs-toggle="modal" data-bs-target="#editPropertyModal" 
                                            title="Chỉnh sửa">
                                        <i class="bi bi-pencil-fill"></i>
                                    </button>
                                    <button class="action-btn delete-btn" data-id="${property.id}" 
                                            title="Xóa">
                                        <i class="bi bi-trash-fill"></i>
                                    </button>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
                `
                container.append(card)
            });

            // Bind events cho các nút trong cards
            this.attachEventHandlers();
        },

        /**
         * Bind events cho các nút trong cards (View, Edit, Delete)
         */
        attachEventHandlers() {
            const self = this;

            // Unbind trước để tránh duplicate events
            $('#propertyCardGrid').off('click', '.delete-btn');
            $('#propertyCardGrid').off('click', '.view-btn');
            $('#propertyCardGrid').off('click', '.edit-btn');

            // Delete button
            $('#propertyCardGrid').on('click', '.delete-btn', function () {
                const id = $(this).data('id');
                if (typeof PropertiesList !== 'undefined') {
                    PropertiesList.deleteProperty(id);
                } else {
                    self.deleteProperty(id);
                }
            });

            // View button
            $('#propertyCardGrid').on('click', '.view-btn', function () {
                const id = $(this).data('id');
                if (typeof PropertiesList !== 'undefined') {
                    PropertiesList.viewPropertyDetail(id);
                } else {
                    self.viewPropertyDetail(id);
                }
            });

            // Edit button
            $('#propertyCardGrid').on('click', '.edit-btn', function () {
                const id = $(this).data('id');
                if (typeof PropertiesList !== 'undefined' && PropertiesList.loadPropertyForEdit) {
                    PropertiesList.loadPropertyForEdit(id);
                } else {
                    console.log('Edit property:', id);
                    // TODO: Implement edit functionality
                }
            });
        },

        /**
         * Xóa property (fallback nếu PropertiesList không available)
         */
        deleteProperty(id) {
            if (confirm('Bạn có chắc chắn muốn xóa bất động sản này?')) {
                $.ajax({
                    url: `http://localhost:8080/api/properties/delete/${id}`,
                    method: 'DELETE',
                    headers: {
                        'Authorization': `Bearer ${this.token}`
                    },
                    success: (response) => {
                        this.showToast('Xóa thành công!', 'success');
                        // Re-apply filter để refresh data
                        this.applyFilter();
                    },
                    error: (err) => {
                        console.error("Lỗi khi xóa:", err);
                        this.showToast('Xóa thất bại!', 'danger');
                    }
                });
            }
        },

        /**
         * Xem chi tiết property (fallback nếu PropertiesList không available)
         */
        viewPropertyDetail(id) {
            const property = this.filteredData.find(p => p.id === id);
            if (property && typeof PropertiesList !== 'undefined' && PropertiesList.renderPropertyDetail) {
                PropertiesList.renderPropertyDetail(property);
            } else if (property) {
                console.log('View property:', property);
                // TODO: Implement view detail
            } else {
                this.showToast('Không tìm thấy BDS', 'danger');
            }
        },

        /**
         * Reset tất cả filter về mặc định và load lại dữ liệu ban đầu
         */
        resetFilter() {
            // Reset form về trạng thái ban đầu
            $('#filterForm')[0].reset();

            if (typeof PropertiesList !== 'undefined') {
                PropertiesList.init();
            }

            this.showToast('Đã reset bộ lọc', 'success');
        },

        /**
         * Populate các option cho filter selects từ data có sẵn
         */
        populateFilterOptions() {
            const self = this;

            // Lấy tất cả properties để populate options
            $.ajax({
                url: "http://localhost:8080/api/properties/getAllProperties",
                method: 'GET',
                headers: {
                    'Authorization': `Bearer ${self.token}`
                },
                success: function (response) {
                    const data = Array.isArray(response) ? response :
                        (response.result ? response.result : []);

                    if (data.length > 0) {
                        self.populateOptionsFromData(data);
                    }
                },
                error: function (err) {
                    console.error("Lỗi khi load data cho filter options:", err);
                }
            });
        },

        /**
         * Populate options từ dữ liệu - extract unique values
         */
        populateOptionsFromData(data) {
            // Lấy unique values từ data
            const propertyTypes = [...new Set(data.map(item => item.typeName).filter(Boolean))];
            const statuses = [...new Set(data.map(item => item.statusName).filter(Boolean))];
            const categories = [...new Set(data.map(item => item.categoryName).filter(Boolean))];
            const projects = [...new Set(data.map(item => item.projectName).filter(Boolean))];

            // Populate các select elements
            this.populateSelect('#propertyTypeSelect', propertyTypes);
            this.populateSelect('#statusFilter', statuses);
            this.populateSelect('#propertyCategory', categories);
            this.populateSelect('#projectSelect', projects);
        },

        /**
         * Helper function để populate select element
         * @param {string} selector - jQuery selector
         * @param {Array} options - Array of option values
         */
        populateSelect(selector, options) {
            const $select = $(selector);

            // Giữ lại option "Tất cả" (option đầu tiên)
            $select.find('option:not(:first)').remove();

            // Thêm các option mới (đã sort)
            options.sort().forEach(option => {
                $select.append(`<option value="${option}">${option}</option>`);
            });
        },

        /**
         * Hiển thị toast notification
         * @param {string} message - Nội dung thông báo
         * @param {string} type - Loại thông báo: success, danger, warning, info
         */
        showToast(message, type = 'info') {
            // Tạo container cho toast nếu chưa có
            let toastContainer = $('#toast-container');
            if (toastContainer.length === 0) {
                $('body').append('<div id="toast-container" class="position-fixed top-0 end-0 p-3" style="z-index: 9999"></div>');
                toastContainer = $('#toast-container');
            }

            // Map type sang Bootstrap background class
            const bgClassMap = {
                'success': 'bg-success',
                'danger': 'bg-danger',
                'warning': 'bg-warning',
                'info': 'bg-info'
            };
            const bgClass = bgClassMap[type] || 'bg-info';

            // Tạo HTML cho toast
            const toastHtml = `
                <div class="toast align-items-center text-white ${bgClass} border-0" role="alert" aria-live="assertive" aria-atomic="true">
                    <div class="d-flex">
                        <div class="toast-body d-flex align-items-center">
                            <i class="${getIconClass(bgClass)} me-2 fs-5"></i>
                            <span class="flex-grow-1">${message}</span>
                        </div>
                        <button type="button" class="btn-close btn-close-white me-3 m-auto" data-bs-dismiss="toast" aria-label="Close"></button>
                    </div>
                </div>
            `;

// Hàm hỗ trợ chọn icon theo loại toast
            function getIconClass(bgClass) {
                const iconMap = {
                    'bg-success': 'bi bi-check-circle-fill',
                    'bg-danger': 'bi bi-exclamation-triangle-fill',
                    'bg-warning': 'bi bi-exclamation-circle-fill',
                    'bg-info': 'bi bi-info-circle-fill',
                    'bg-primary': 'bi bi-bell-fill'
                };
                return iconMap[bgClass] || 'bi bi-info-circle-fill';
            }

            const $toast = $(toastHtml);
            toastContainer.append($toast);

            // Khởi tạo và hiển thị toast
            const toast = new bootstrap.Toast($toast[0], {
                autohide: true,
                delay: 3000
            });
            toast.show();

            $toast.on('hidden.bs.toast', function () {
                $(this).remove();
            });
        },
        /**
         *
         * @param {Array} data - dữ liệu đã lọc
         */
        updatePanigation(data){
            const itemsPerPage = 20 // Lấy số bản ghi mỗi trang
            const totalItems = data.length
            const totalPages = Math.ceil(totalItems / itemsPerPage)

            // Cập nhật  hiển thị số lượng kết quả
            $('#totalResults').text(`Tìm thấy ${totalItems} bất động sản`)

            const $pagination = $('#')
        }
    };
    setTimeout(function () {
        PropertyFilter.init();
    }, 400);

    /* const PropertyFilter = {
        apiUrl: "http://localhost:8080/api/properties/filter",
        token: localStorage.getItem('accessToken'),
        isFiltering: false,

        init() {
            this.bindEvents();
            this.populateFilterOptions();
        },

        bindEvents() {
            const self = this;

            // $('#btnFilter').on('click', function(e) {
            //     e.preventDefault();
            //     self.applyFilter();
            // });
            $('#btnFilter').on('click', function(e) {
                e.preventDefault();
                self.applyFilter();
            });
            $('#btnDefault').on('click', function(e) {
                e.preventDefault();
                self.resetFilter();
            });
        },

        getFilterParams() {
            const params = {};

            const typeId = $('#propertyTypeSelect').val();
            const statusId = $('#statusFilter').val();
            const categoryId = $('#propertyCategory').val();
            const projectId = $('#projectSelect').val();
            const cityId = $('#citySelect').val();
            const districtId = $('#districtSelect').val();
            const priceFrom = $('#priceFrom').val();
            const priceTo = $('#priceTo').val();
            const areaFrom = $('#areaFrom').val();
            const areaTo = $('#areaTo').val();
            const createdBy = $('#createdBy').val() ? $('#createdBy').val().trim() : '';
            const keyword = $('#keyword').val().trim();

            const cityName = $('#citySelect option:selected').text().trim();
            const districtName = $('#districtSelect option:selected').text().trim();

            // Chỉ thêm nếu param có giá trị
            if(typeId) params.typeId = parseInt(typeId);
            if (statusId) params.statusId = parseInt(statusId);
            if (categoryId) params.categoryId = parseInt(categoryId);
            if (projectId) params.projectId = parseInt(projectId);

            // Xử lý cityId và cityName
            if (cityId) {
                params.cityId = parseInt(cityId);
            } else if (cityName && cityName !== 'Tất cả' && cityName !== 'Chọn tỉnh/thành phố') {
                params.city = cityName;
            }

            // Xử lý districtId và districtName
            if (districtId) {
                if (cityId) {
                    const cityData = City.data.find(c => c.id === parseInt(cityId));
                    if (cityData && cityData.districts.some(d => d.id === parseInt(districtId))) {
                        params.districtId = parseInt(districtId);
                    } else {
                        if (districtName && districtName !== 'Tất cả' && districtName !== 'Chọn quận/huyện') {
                            params.district = districtName;
                        }
                    }
                } else {
                    params.districtId = parseInt(districtId);
                }
            } else if (districtName && districtName !== 'Tất cả' && districtName !== 'Chọn quận/huyện') {
                params.district = districtName;
            }

            // Xử lý price range
            if (priceFrom && parseFloat(priceFrom) > 0) {
                params.priceFrom = parseFloat(priceFrom);
            }
            if (priceTo && parseFloat(priceTo) > 0) {
                params.priceTo = parseFloat(priceTo);
            }

            // Xử lý area range
            if (areaFrom && parseFloat(areaFrom) > 0) {
                params.areaFrom = parseFloat(areaFrom);
            }
            if (areaTo && parseFloat(areaTo) > 0) {
                params.areaTo = parseFloat(areaTo);
            }

            if (createdBy) params.createdBy = createdBy;
            if (keyword) params.keyword = keyword;

            console.log("Params gửi lên:", params);
            return params;
        },

        applyFilter() {
            const self = this;
            const params = this.getFilterParams();

            if (Object.keys(params).length === 0) {
                this.showToast('Vui lòng chọn ít nhất 1 điều kiện để lọc', 'warning');
                return;
            }

            // Disable các nút và hiển thị loading
            $('#btnFilter').prop('disabled', true).html('<i class="bi bi-hourglass-split me-1"></i>Đang lọc...');
            this.isFiltering = true;

            $.ajax({
                url: self.apiUrl,
                type: 'POST',
                data: JSON.stringify(params),
                contentType: 'application/json',
                headers: {
                    'Authorization': `Bearer ${self.token}`
                },
                success: function(response) {
                    let filteredData = [];

                    if (response && response.code === 1000 && Array.isArray(response.result)) {
                        filteredData = response.result;
                    } else if (Array.isArray(response)) {
                        filteredData = response;
                    }

                    if (filteredData.length > 0) {
                        PropertiesList.allData = filteredData;
                        PropertiesList.currentPage = 1;
                        PropertiesList.renderCards();
                        PropertiesList.updatePagination();
                        self.showToast(`Tìm thấy ${filteredData.length} bất động sản`, 'success');
                    } else {
                        PropertiesList.allData = [];
                        PropertiesList.currentPage = 1;
                        PropertiesList.renderCards();
                        PropertiesList.updatePagination();
                        self.showToast('Không tìm thấy bất động sản nào', 'info');
                    }

                    // Đóng filter offcanvas
                    const offcanvas = bootstrap.Offcanvas.getInstance(
                        document.getElementById('advancedFilterOffcanvas')
                    );
                    if (offcanvas) {
                        offcanvas.hide();
                    }
                },
                error: function(err) {
                    console.error("Lỗi khi gọi API filter:", err);
                    self.showToast('Lỗi khi lọc dữ liệu!', 'danger');
                },
                complete: function() {
                    // Re-enable button
                    $('#btnFilter').prop('disabled', false).html('<i class="bi bi-search me-1"></i>Lọc');
                    self.isFiltering = false;
                }
            });
        },

        resetFilter() {
            $('#filterForm')[0].reset();
            this.isFiltering = false;
            PropertiesList.init();
            this.showToast('Đã reset bộ lọc', 'success');
        },

        populateFilterOptions() {
            const self = this;

            $.ajax({
                url: PropertiesList.apiUrl,
                method: 'GET',
                headers: {
                    'Authorization': `Bearer ${self.token}`
                },
                success: function(response) {
                    const data = Array.isArray(response) ? response :
                        (response.result ? response.result : []);

                    if (data.length > 0) {
                        self.populateOptionsFromData(data);
                    }
                },
                error: function(err) {
                    console.error("Lỗi khi load data cho filter options:", err);
                }
            });
        },

        populateOptionsFromData(data) {
            // Lấy unique values
            const propertyTypes = [...new Set(data.map(item => item.typeName).filter(Boolean))];
            const statuses = [...new Set(data.map(item => item.statusName).filter(Boolean))];
            const categories = [...new Set(data.map(item => item.categoryName).filter(Boolean))];
            const projects = [...new Set(data.map(item => item.projectName).filter(Boolean))];

            // Populate selects
            this.populateSelect('#propertyTypeSelect', propertyTypes);
            this.populateSelect('#statusFilter', statuses);
            this.populateSelect('#propertyCategory', categories);
            this.populateSelect('#projectSelect', projects);
        },

        populateSelect(selector, options) {
            const $select = $(selector);

            // Giữ lại option "Tất cả"
            $select.find('option:not(:first)').remove();

            // Thêm các option mới
            options.sort().forEach(option => {
                $select.append(`<option value="${option}">${option}</option>`);
            });
        },

        showToast(message, type = 'info') {
            let toastContainer = $('#toast-container');
            if (toastContainer.length === 0) {
                $('body').append('<div id="toast-container" class="position-fixed top-0 end-0 p-3" style="z-index: 9999"></div>');
                toastContainer = $('#toast-container');
            }

            const bgClassMap = {
                'success': 'bg-success',
                'danger': 'bg-danger',
                'warning': 'bg-warning',
                'info': 'bg-info'
            };
            const bgClass = bgClassMap[type] || 'bg-info';

            const toastHtml = `
            <div class="toast align-items-center text-white ${bgClass} border-0" role="alert" aria-live="assertive" aria-atomic="true">
                <div class="d-flex">
                    <div class="toast-body">
                        ${message}
                    </div>
                    <button type="button" class="btn-close btn-close-white me-2 m-auto" data-bs-dismiss="toast" aria-label="Close"></button>
                </div>
            </div>
        `;

            const $toast = $(toastHtml);
            toastContainer.append($toast);

            const toast = new bootstrap.Toast($toast[0], {
                autohide: true,
                delay: 3000
            });
            toast.show();
            $toast.on('hidden.bs.toast', function() {
                $(this).remove();
            });
        }
    };

    setTimeout(function() {
        PropertyFilter.init();
    }, 400);
*/
    // =====================================================
    // MODULE: THÊM BẤT ĐỘNG SẢN
    // =====================================================
    const PropertyAdd = {
        apiUrl: 'http://localhost:8080/api/properties/create',
        token: localStorage.getItem('accessToken'),
        uploadedImages: [],
        uploadedImagesTemp: [],
        cityData: [],
        currentUser: [],
        uploadedFiles: [],
        init() {
            this.bindEvents()
            this.setUpImageUpLoad()
            this.loadDropdownData()
            this.getCurrentUser()
        },
        // Lấy người dùng
        getCurrentUser() {
            const self = this
            $.ajax({
                url: 'http://localhost:8080/api/users/getMyInfo',
                method: 'GET',
                headers: {'Authorization': `Bearer ${self.token}`},
                success: (response) => {
                    if (response.code === 1000 && response.result) {
                        self.currentUser = response.result
                        console.log(' Đã lấy thông tin user:', self.currentUser.name, '(ID:', self.currentUser.id + ')')
                    }
                },
                error: (err) => {
                    console.error("Lỗi load user info:", err)
                    self.showToast('Không thể lấy thông tin người dùng', 'danger')
                }
            })
        },

        // =============== bindEvents
        bindEvents() {
            const self = this

            $('#btnAddProperty').on('click', function () {
                self.openAddModal()
            })

            $('#btnSaveProperty').on('click', function (e) {
                e.preventDefault()
                self.saveProperty();
            })

            // Reset form khi đóng modal
            $('#addPropertyModal').on('hidden.bs.modal', function () {
                self.resetForm();
            })

            // City change -> load districts
            $('#add-city').on('change', function () {
                const cityId = $(this).val();
                self.loadDistricts(cityId);
            })
        },

        // =========== Mở modal thêm
        openAddModal() {
            this.resetForm()
            $('#addPropertyModal').modal('show')
        },

        loadDropdownData() {
            this.loadPropertyTypes();
            this.loadPropertyStatuses();
            this.loadPropertyCategories();
            this.loadProjects();
            this.loadCities();
        },

        // Load Loại BĐS
        loadPropertyTypes() {
            $.ajax({
                url: 'http://localhost:8080/api/property-types/getAll',
                method: 'GET',
                headers: {'Authorization': `Bearer ${this.token}`},
                success: (response) => {
                    if (response.code === 1000 && response.result) {
                        const $select = $('#add-property-type');
                        $select.empty().append('<option value="">Chọn loại</option>');
                        response.result.forEach(item => {
                            $select.append(`<option value="${item.id}">${item.name}</option>`);
                        });
                    }
                },
                error: (err) => console.error("Lỗi load loại BĐS:", err)
            });
        },

        // Load Trạng thái
        loadPropertyStatuses() {
            $.ajax({
                url: 'http://localhost:8080/api/property-statuses/getAll',
                method: 'GET',
                headers: {'Authorization': `Bearer ${this.token}`},
                success: (response) => {
                    if (response.code === 1000 && response.result) {
                        const $select = $('#add-status');
                        const translations = {
                            active: "Hoạt động",
                            completed: "Hoàn thành",
                            paused: "Tạm dừng",
                            pending: "Đang chờ",
                            approved: "Đã duyệt",
                            rejected: "Từ chối"
                        };
                        $select.empty().append('<option value="">Chọn trạng thái</option>');
                        response.result.forEach(item => {
                            const label = translations[item.name] || item.name;
                            $select.append(`<option value="${item.id}" class="fw-bold">${label}</option>`);
                        });
                    }
                },
                error: (err) => console.error("Lỗi load trạng thái:", err)
            });
        },

        // Load Danh mục
        loadPropertyCategories() {
            $.ajax({
                url: 'http://localhost:8080/api/property-categories/getAll',
                method: 'GET',
                headers: {'Authorization': `Bearer ${this.token}`},
                success: (response) => {
                    if (response.code === 1000 && response.result) {
                        const $select = $('#add-category');
                        $select.empty().append('<option value="">Chọn danh mục</option>');
                        response.result.forEach(item => {
                            $select.append(`<option value="${item.id}">${item.name}</option>`);
                        });
                    }
                },
                error: (err) => console.error("Lỗi load danh mục:", err)
            });
        },

        // Load Dự án
        loadProjects() {
            $.ajax({
                url: 'http://localhost:8080/api/projects/getAll',
                method: 'GET',
                headers: {'Authorization': `Bearer ${this.token}`},
                success: (response) => {
                    if (response.code === 1000 && response.result) {
                        const $select = $('#add-project');
                        $select.empty().append('<option value="">Chọn dự án</option>');
                        response.result.forEach(item => {
                            $select.append(`<option value="${item.id}">${item.name}</option>`);
                        });
                    }
                },
                error: (err) => console.error("Lỗi load dự án:", err)
            });
        },

        // Load Thành phố
        loadCities() {
            const self = this;
            $.ajax({
                url: 'http://localhost:8080/api/city/getAll',
                method: 'GET',
                headers: {'Authorization': `Bearer ${this.token}`},
                success: (response) => {
                    if (response.code === 1000 && response.result) {
                        self.cityData = response.result;
                        const $select = $('#add-city');
                        $select.empty().append('<option value="">Chọn thành phố</option>');
                        response.result.forEach(item => {
                            $select.append(`<option value="${item.id}">${item.name}</option>`);
                        });
                    }
                },
                error: (err) => console.error("Lỗi load thành phố:", err)
            });
        },

        // Load Quận/Huyện theo City
        loadDistricts(cityId) {
            if (!cityId) {
                $('#add-district').empty().append('<option value="">Chọn quận/huyện</option>').prop('disabled', true);
                return;
            }

            const city = this.cityData.find(c => c.id == cityId);
            if (city && city.districts) {
                const $select = $('#add-district');
                $select.empty().append('<option value="">Chọn quận/huyện</option>');
                city.districts.forEach(item => {
                    $select.append(`<option value="${item.id}">${item.name}</option>`);
                });
                $select.prop('disabled', false);
            }
        },

        // ==================== Upload image ====================
        setUpImageUpLoad() {
            const self = this
            const $fileInput = $('#add-images')
            const $dropZone = $('#imageDropZone')

            // Chọn file
            $fileInput.on('change', function (e) {
                self.handleFilesTemp(e.target.files)
            })

            $dropZone.on('click', function () {
                $fileInput.click()
            })

            $dropZone.on('dragover', function (e) {
                e.preventDefault();
                e.stopPropagation();
                $(this).addClass('border-primary')
            })

            $dropZone.on('dragleave', function (e) {
                e.preventDefault();
                e.stopPropagation();
                $(this).removeClass('border-primary')
            })

            $dropZone.on('drop', function (e) {
                e.preventDefault();
                e.stopPropagation();
                $(this).removeClass('border-primary');
                self.handleFilesTemp(e.originalEvent.dataTransfer.files)
            })

            $('#btnUploadImages').on('click', function (e) {
                e.preventDefault()
                self.uploadSelectImages()
            })
        },

        // Xử lý lưu file tạm
        handleFilesTemp(files) {
            const self = this
            let hasNewFiles = false

            Array.from(files).forEach(file => {
                if (!file.type.startsWith('image/')) {
                    self.showToast(`File ${file.name} không phải ảnh`, 'warning')
                    return
                }
                if (file.size > 5 * 1024 * 1024) {
                    self.showToast(`File ${file.name} quá lớn (> 5MB)`, 'warning')
                    return
                }
                self.uploadedImagesTemp.push(file)
                hasNewFiles = true
            })

            if (hasNewFiles) {
                self.renderAllImages()
            }
        },

        // Render tất cả ảnh (đã upload + chưa upload)
        renderAllImages() {
            const self = this
            const $preview = $('#imagePreview')
            $preview.empty()

            // Nếu không có ảnh nào
            if (self.uploadedImages.length === 0 && self.uploadedImagesTemp.length === 0) {
                $preview.hide()
                $('#imageDropZone').show()
                return
            }

            $preview.show()
            $('#imageDropZone').hide()

            // Hiển thị ảnh đã upload thành công
            if (self.uploadedImages.length > 0) {
                const $uploadedSection = $('<div class="w-100 mb-3"></div>')
                $uploadedSection.append('<h6 class="text-success mb-2"><i class="bi bi-check-circle-fill me-2"></i>Ảnh đã upload thành công</h6>')

                const $uploadedContainer = $('<div class="d-flex flex-wrap gap-2"></div>')

                self.uploadedImages.forEach((url, index) => {
                    const $imgCard = $(`
                    <div class="position-relative" style="width: 100px;">
                        <img src="${url}" class="img-thumbnail" style="width:100px;height:100px;object-fit:cover;">
                        <button type="button" class="btn btn-danger btn-sm position-absolute top-0 end-0" 
                                style="padding:2px 6px;" data-uploaded-index="${index}">
                            <i class="bi bi-x"></i>
                        </button>
                        ${index === 0 ? '<span class="badge bg-primary position-absolute bottom-0 start-0 m-1">Ảnh chính</span>' : ''}
                    </div>
                `)

                    $uploadedContainer.append($imgCard)
                })

                $uploadedSection.append($uploadedContainer)
                $preview.append($uploadedSection)
            }

            // Hiển thị ảnh chưa upload
            if (self.uploadedImagesTemp.length > 0) {
                const $tempSection = $('<div class="w-100 mb-3"></div>')
                $tempSection.append('<h6 class="text-warning mb-2"><i class="bi bi-exclamation-triangle-fill me-2"></i>Ảnh chưa upload - Nhấn "Upload ảnh" để tải lên</h6>')

                const $tempContainer = $('<div class="d-flex flex-wrap gap-2"></div>')

                self.uploadedImagesTemp.forEach((file, index) => {
                    const reader = new FileReader()
                    reader.onload = (e) => {
                        const $imgCard = $(`
                        <div class="position-relative" style="width: 100px;">
                            <img src="${e.target.result}" class="img-thumbnail" 
                                 style="width:100px;height:100px;object-fit:cover;opacity:0.7;">
                            <button type="button" class="btn btn-danger btn-sm position-absolute top-0 end-0" 
                                    style="padding:2px 6px;" data-temp-index="${index}">
                                <i class="bi bi-x"></i>
                            </button>
                            <span class="badge bg-warning position-absolute bottom-0 start-0 m-1">Chưa upload</span>
                        </div>
                    `)

                        $tempContainer.append($imgCard)
                    }
                    reader.readAsDataURL(file)
                })

                $tempSection.append($tempContainer)
                $preview.append($tempSection)
            }

            // Xử lý sự kiện xóa (dùng event delegation)
            $preview.off('click').on('click', 'button[data-uploaded-index]', function () {
                const index = parseInt($(this).data('uploaded-index'))
                if (confirm('Bạn có chắc muốn xóa ảnh này?')) {
                    self.uploadedImages.splice(index, 1)
                    self.renderAllImages()
                }
            })

            $preview.on('click', 'button[data-temp-index]', function () {
                const index = parseInt($(this).data('temp-index'))
                self.uploadedImagesTemp.splice(index, 1)
                self.renderAllImages()
            })
        },

        uploadSelectImages() {
            const self = this;

            if (!self.uploadedImagesTemp || self.uploadedImagesTemp.length === 0) {
                self.showToast('Chưa có ảnh nào để upload', 'warning');
                return;
            }

            const $btn = $('#btnUploadImages');
            $btn.prop('disabled', true).html('<span class="spinner-border spinner-border-sm me-2"></span>Đang upload...');

            let successCount = 0;
            let errorCount = 0;
            const total = self.uploadedImagesTemp.length;

            self.uploadedImagesTemp.forEach((file, index) => {
                const formData = new FormData();
                formData.append('file', file); // CHỈ GỬI FILE

                $.ajax({
                    url: 'http://localhost:8080/api/cloudinary/upload', // API UPLOAD ẢNH
                    method: 'POST',
                    processData: false,
                    contentType: false,
                    headers: {'Authorization': `Bearer ${self.token}`},
                    data: formData,
                    success: function (response) {
                        if (response.code === 200 && response.result?.url) {
                            self.uploadedImages.push(response.result.url);
                            self.uploadedFiles.push(file)
                            successCount++;
                        } else {
                            errorCount++;
                            console.error('Upload lỗi:', response.message);
                        }

                        // Cập nhật UI
                        self.checkUploadComplete(successCount, errorCount, total, $btn);
                    },
                    error: function (err) {
                        errorCount++;
                        console.error('Upload lỗi:', err);
                        self.checkUploadComplete(successCount, errorCount, total, $btn);
                    }
                });
            });

            // Xóa ảnh tạm
            self.uploadedImagesTemp = [];
        },

        checkUploadComplete(success, error, total, $btn) {
            const self = this;
            if (success + error === total) {
                $btn.prop('disabled', false).text('Upload ảnh');
                self.renderAllImages();

                if (error > 0) {
                    self.showToast(`Upload xong: ${success} thành công, ${error} thất bại`, 'warning');
                } else {
                    self.showToast(`Upload thành công ${success} ảnh!`, 'success');
                }
            }
        },

        // ========== VALIDATE FORM ==========
        validateForm() {
            const errors = []

            // Kiểm tra các trường bắt buộc
            if (!$('#add-title').val().trim()) errors.push('Tiêu đề')
            if (!$('#add-property-type').val()) errors.push('Loại BĐS')
            if (!$('#add-status').val()) errors.push('Trạng thái')
            if (!$('#add-category').val()) errors.push('Danh mục')
            if (!$('#add-price').val() || parseFloat($('#add-price').val()) <= 0) errors.push('Giá')
            if (!$('#add-area').val() || parseFloat($('#add-area').val()) <= 0) errors.push('Diện tích')
            if (!$('#add-address').val().trim()) errors.push('Địa chỉ')
            if (!$('#add-city').val()) errors.push('Thành phố')
            if (!$('#add-district').val()) errors.push('Quận/Huyện')

            // Kiểm tra ảnh
            if (this.uploadedImages.length === 0) {
                errors.push('Ảnh (cần ít nhất 1 ảnh đã upload)')
            }

            // Kiểm tra nếu còn ảnh chưa upload
            if (this.uploadedImagesTemp.length > 0) {
                this.showToast('Vui lòng upload hết ảnh trước khi lưu!', 'warning')
                return false
            }

            if (errors.length > 0) {
                this.showToast('Vui lòng nhập: ' + errors.join(', '), 'warning')
                return false
            }

            return true
        },

        // ========== LƯU BẤT ĐỘNG SẢN ========== đã xửa 29/01/2025
        saveProperty() {
            const self = this;
            if (!self.validateForm()) return;
            const formData = new FormData();
            formData.append('title', $('#add-title').val().trim());
            // formData.append('description', $('#add-description').val().trim()); // 31/10/2025
            const description = tinymce.get('add-description')?.getContent() || ''
            formData.append('description', description)
            formData.append('price', parseFloat($('#add-price').val()));
            formData.append('area', parseFloat($('#add-area').val()));
            formData.append('address', $('#add-address').val().trim());
            formData.append('room', parseInt($('#add-room').val()) || 0);
            formData.append('bathroom', parseInt($('#add-bathroom').val()) || 0);
            formData.append('direction', $('#add-direction').val() || '');
            formData.append('floorCount',parseInt($('#add-floor').val())|| 0);

            // form mới thêm // 6/11/2025
            formData.append('balconyDirection', $('#add-balcony-direction').val() || '');
            formData.append('roadWidth',parseFloat($('#add-road-width').val())|| 0.0);
            formData.append('frontWidth',parseFloat($('#add-road-width').val())|| 0.0);

            formData.append('electricPrice',$('#add-electric-price').val() || '');
            formData.append('waterPrice',$('#add-water-price').val() || '');
            formData.append('internetPrice',$('#add-internet-price').val() || '');

            formData.append('furniture',$('#add-furniture').val() || '');
// Các form liên kết;
            formData.append('typeId', $('#add-property-type').val() || '')
            formData.append('statusId', $('#add-status').val() || '')
            formData.append('categoryId', $('#add-category').val() || '')
            formData.append('projectId', $('#add-project').val() || '')
            formData.append('cityId', $('#add-city').val() || '')
            formData.append('districtId', $('#add-district').val() || '')

            // THÔNG TIN LIÊN HỆ MỚI 11/06/2025
            formData.append('contactName', $('#add-contact-name').val() || '')
            formData.append('contactPhone', $('#add-contact-phone').val() || '')
            formData.append('contactEmail', $('#add-contact-email').val() || '')

            // GỬI FILE ẢNH
            self.uploadedFiles.forEach(file => {
                formData.append('images', file);
            });

            $('#btnSaveProperty').prop('disabled', true).html('<span class="spinner-border spinner-border-sm me-2"></span>Đang lưu...');

            $.ajax({
                url: self.apiUrl,
                method: 'POST',
                data: formData,
                processData: false,
                contentType: false,
                headers: {'Authorization': `Bearer ${self.token}`},
                success: function (response) {
                    self.showToast('Thêm thành công!', 'success')
                    $('#addPropertyModal').modal('hide')
                    self.resetForm()
                    if (PropertiesList?.table) PropertiesList.table.ajax.reload()
                },
                error: function (err) {
                    const msg = err.responseJSON?.message || 'Lỗi server';
                    self.showToast(msg, 'danger');
                },
                complete: function () {
                    $('#btnSaveProperty').prop('disabled', false).text('Lưu');
                }
            });
        },


        // ========== RESET FORM ==========
        resetForm() {
            $('#addPropertyForm')[0].reset()
            this.uploadedImages = []
            this.uploadedImagesTemp = []
            $('#imagePreview').hide().empty()
            $('#imageDropZone').show()
            $('#add-district').empty().append('<option value="">Chọn quận/huyện</option>').prop('disabled', true)
            $('#btnUploadImages').prop('disabled', false).text('Upload ảnh')
            $('#btnSaveProperty').prop('disabled', false).text('Lưu')
            tinymce.get('add-description')?.setContent('');
        },

        // ========== SHOW TOAST ==========
        showToast(message, type = 'info') {
            let toastContainer = $('#toast-container')
            if (toastContainer.length === 0) {
                $('body').append('<div id="toast-container" class="position-fixed top-0 end-0 p-3" style="z-index: 9999"></div>')
                toastContainer = $('#toast-container')
            }

            const bgClassMap = {
                'success': 'bg-success',
                'danger': 'bg-danger',
                'warning': 'bg-warning',
                'info': 'bg-info'
            }
            const bgClass = bgClassMap[type] || 'bg-info'

            const toastHtml = `
            <div class="toast align-items-center text-white ${bgClass} border-0" role="alert">
                <div class="d-flex">
                    <div class="toast-body">${message}</div>
                    <button type="button" class="btn-close btn-close-white me-2 m-auto" data-bs-dismiss="toast"></button>
                </div>
            </div>
        `

            const $toast = $(toastHtml)
            toastContainer.append($toast)

            const toast = new bootstrap.Toast($toast[0], {
                autohide: true,
                delay: 3000
            })
            toast.show()

            $toast.on('hidden.bs.toast', function () {
                $(this).remove()
            })
        }
    }
    PropertyAdd.init()

// =====================================================
// MODULE: SỬA BẤT ĐỘNG SẢN - ĐÃ SỬA LỖI
// =====================================================
    const PropertyEdit = {
        apiUrl: 'http://localhost:8080/api/properties/update',
        token: localStorage.getItem('accessToken'),
        currentPropertyId: null,
        uploadedImages: [],
        uploadedImagesTemp: [],
        uploadedFiles: [],
        cityData: [],
        currentUser: [],

        init() {
            this.bindEvents();
            this.setupImageUpload();
            this.loadDropdownData();
            this.getCurrentUser();
        },

        getCurrentUser() {
            const self = this;
            $.ajax({
                url: 'http://localhost:8080/api/users/getMyInfo',
                method: 'GET',
                headers: {'Authorization': `Bearer ${self.token}`},
                success: (response) => {
                    if (response.code === 1000 && response.result) {
                        self.currentUser = response.result;
                        console.log('Đã lấy thông tin user:', self.currentUser.name, '(ID:', self.currentUser.id + ')');
                    }
                },
                error: (err) => {
                    console.error("Lỗi load user info:", err);
                    self.showToast('Không thể lấy thông tin người dùng', 'danger');
                }
            });
        },

        bindEvents() {
            const self = this;

            // Event khi click nút Edit
            $(document).on('click', '.edit-btn', function() {
                const id = $(this).data('id');
                self.loadPropertyForEdit(id);
            });

            $('#btnUpdateProperty').on('click', function(e) {
                e.preventDefault();
                self.updateProperty();
            });

            $('#editPropertyModal').on('hidden.bs.modal', function() {
                self.resetForm();
            });

            $('#edit-city').on('change', function() {
                const cityId = $(this).val();
                self.loadDistricts(cityId);
            });

            $('#btnUploadNewImages').on('click', function(e) {
                e.preventDefault();
                self.uploadSelectedImages();
            });
        },

        loadDropdownData() {
            this.loadPropertyTypes();
            this.loadPropertyStatuses();
            this.loadPropertyCategories();
            this.loadProjects();
            this.loadCities();
        },

        loadPropertyTypes() {
            $.ajax({
                url: 'http://localhost:8080/api/property-types/getAll',
                method: 'GET',
                headers: {'Authorization': `Bearer ${this.token}`},
                success: (response) => {
                    if (response.code === 1000 && response.result) {
                        const $select = $('#edit-property-type');
                        $select.empty().append('<option value="">Chọn loại</option>');
                        response.result.forEach(item => {
                            $select.append(`<option value="${item.id}">${item.name}</option>`);
                        });
                    }
                },
                error: (err) => console.error("Lỗi load loại BĐS:", err)
            });
        },

        loadPropertyStatuses() {
            $.ajax({
                url: 'http://localhost:8080/api/property-statuses/getAll',
                method: 'GET',
                headers: {'Authorization': `Bearer ${this.token}`},
                success: (response) => {
                    if (response.code === 1000 && response.result) {
                        const $select = $('#edit-status');
                        const translations = {
                            active: "Hoạt động",
                            completed: "Hoàn thành",
                            paused: "Tạm dừng",
                            pending: "Đang chờ",
                            approved: "Đã duyệt",
                            rejected: "Từ chối"
                        };
                        $select.empty().append('<option value="">---Chọn trạng thái---</option>');
                        response.result.forEach(item => {
                            const label = translations[item.name] || item.name;
                            $select.append(`<option value="${item.id}" data-name="${item.name}" class="fw-bold">${label}</option>`);
                        });
                    }
                },
                error: (err) => console.error("Lỗi load trạng thái:", err)
            });
        },

        loadPropertyCategories() {
            $.ajax({
                url: 'http://localhost:8080/api/property-categories/getAll',
                method: 'GET',
                headers: {'Authorization': `Bearer ${this.token}`},
                success: (response) => {
                    if (response.code === 1000 && response.result) {
                        const $select = $('#edit-category');
                        $select.empty().append('<option value="">Chọn danh mục</option>');
                        response.result.forEach(item => {
                            $select.append(`<option value="${item.id}">${item.name}</option>`);
                        });
                    }
                },
                error: (err) => console.error("Lỗi load danh mục:", err)
            });
        },

        loadProjects() {
            $.ajax({
                url: 'http://localhost:8080/api/projects/getAll',
                method: 'GET',
                headers: {'Authorization': `Bearer ${this.token}`},
                success: (response) => {
                    if (response.code === 1000 && response.result) {
                        const $select = $('#edit-project');
                        $select.empty().append('<option value="">Chọn dự án</option>');
                        response.result.forEach(item => {
                            $select.append(`<option value="${item.id}">${item.name}</option>`);
                        });
                    }
                },
                error: (err) => console.error("Lỗi load dự án:", err)
            });
        },

        loadCities() {
            const self = this;
            $.ajax({
                url: 'http://localhost:8080/api/city/getAll',
                method: 'GET',
                headers: {'Authorization': `Bearer ${this.token}`},
                success: (response) => {
                    if (response.code === 1000 && response.result) {
                        self.cityData = response.result;
                        const $select = $('#edit-city');
                        $select.empty().append('<option value="">Chọn thành phố</option>');
                        response.result.forEach(item => {
                            $select.append(`<option value="${item.id}">${item.name}</option>`);
                        });
                    }
                },
                error: (err) => console.error("Lỗi load thành phố:", err)
            });
        },

        loadDistricts(cityId) {
            if (!cityId) {
                $('#edit-district').empty().append('<option value="">Chọn quận/huyện</option>').prop('disabled', true);
                return;
            }

            const city = this.cityData.find(c => c.id == cityId);
            if (city && city.districts) {
                const $select = $('#edit-district');
                $select.empty().append('<option value="">Chọn quận/huyện</option>');
                city.districts.forEach(item => {
                    $select.append(`<option value="${item.id}">${item.name}</option>`);
                });
                $select.prop('disabled', false);
            }
        },

        loadPropertyForEdit(id) {
            const self = this;
            self.currentPropertyId = id;
            $('#editPropertyModal').modal('show');
            self.showLoading(true);

            if (typeof PropertiesList !== 'undefined' && PropertiesList.allData) {
                const property = PropertiesList.allData.find(p => p.id == id);
                if (property) {
                    self.fillFormData(property);
                    self.showLoading(false);
                } else {
                    self.showToast('Không tìm thấy dữ liệu BĐS', 'danger');
                    $('#editPropertyModal').modal('hide');
                    self.showLoading(false);
                }
            } else {
                $.ajax({
                    url: `http://localhost:8080/api/properties/get/${id}`,
                    method: 'GET',
                    headers: {'Authorization': `Bearer ${self.token}`},
                    success: (response) => {
                        let property = response.result || response;
                        if (property) {
                            self.fillFormData(property);
                        } else {
                            self.showToast('Không tìm thấy dữ liệu BĐS', 'danger');
                            $('#editPropertyModal').modal('hide');
                        }
                    },
                    error: (err) => {
                        console.error("Lỗi load property:", err);
                        self.showToast('Không thể tải thông tin BĐS', 'danger');
                        $('#editPropertyModal').modal('hide');
                    },
                    complete: () => {
                        self.showLoading(false);
                    }
                });
            }
        },

        fillFormData(property) {
            const self = this;

            // Basic info
            $('#edit-title').val(property.title || '');
            if (tinymce.get('edit-description')) {
                tinymce.get('edit-description').setContent(property.description || '');
            }
            $('#edit-price').val(property.price || '');
            $('#edit-area').val(property.area || '');
            $('#edit-address').val(property.address || '');
            $('#edit-room').val(property.room || 0);
            $('#edit-bathroom').val(property.bathroom || 0);
            $('#edit-direction').val(property.direction || '');

            // FIX: Thêm field floorCount
            $('#edit-floor-count').val(property.floorCount || 0);
            $('#edit-balcony-direction').val(property.balconyDirection || '');
            $('#edit-road-width').val(property.roadWidth || 0.0);
            $('#edit-front-width').val(property.frontWidth || 0.0);

            // FIX: Dùng property.furniture (ENUM), không phải furnitureLabel
            $('#edit-furniture').val(property.furniture || '');

            // Service prices
            $('#edit-electric-price').val(property.electricPrice || '');
            $('#edit-water-price').val(property.waterPrice || '');
            $('#edit-internet-price').val(property.internetPrice || '');

            // Contact info
            $('#edit-contact-name').val(property.contactName || '');
            $('#edit-contact-phone').val(property.contactPhone || '');
            $('#edit-contact-email').val(property.contactEmail || '');

            // Dropdowns
            setTimeout(() => {
                const typeId = $('#edit-property-type option').filter(function () {
                    return $(this).text().trim() === property.typeName
                }).val()
                $('#edit-property-type').val(typeId || property.typeId || '')

                const statusId = $('#edit-status option').filter(function() {
                    return $(this).data('name') === property.statusName;
                }).val();

                $('#edit-status').val(statusId || property.statusId || '');

                const categoryId = $('#edit-category option').filter(function () {
                    return $(this).text().trim() === property.categoryName
                }).val();
                $('#edit-category').val(categoryId || property.categoryId || '')

                const projectId = $('#edit-project option').filter(function () {
                    return $(this).text().trim() === property.projectName
                }).val();
                $('#edit-project').val(projectId || property.projectId || '')

                const cityId = $('#edit-city option').filter(function () {
                    return $(this).text().trim() === property.city
                }).val();
                $('#edit-city').val(cityId || property.cityId || '')

                if (cityId) {
                    self.loadDistricts(cityId);
                    setTimeout(() => {
                        const districtId = $('#edit-district option').filter(function () {
                            return $(this).text().trim() === property.district
                        }).val()
                        $('#edit-district').val(districtId || property.districtId || '')
                    }, 300)
                }
            }, 500)

            // Images
            self.uploadedImages = []
            self.uploadedImagesTemp = []
            self.uploadedFiles = []
            self.renderOldImages(property.imageUrls || [])
        },

        renderOldImages(imageUrls) {
            const $preview = $('#editImagePreview');
            $preview.empty();

            if (!imageUrls || imageUrls.length === 0) {
                $preview.html('<p class="text-muted">Chưa có ảnh</p>');
                return;
            }

            const $section = $('<div class="w-100 mb-3"></div>');
            $section.append('<h6 class="text-info mb-2"><i class="bi bi-images me-2"></i>Ảnh hiện tại (sẽ bị thay thế nếu upload ảnh mới)</h6>');

            const $container = $('<div class="d-flex flex-wrap gap-2"></div>');

            imageUrls.forEach((url, index) => {
                const $imgCard = $(`
            <div class="position-relative" style="width: 100px;">
                <img src="${url}" class="img-thumbnail" style="width:100px;height:100px;object-fit:cover;">
                ${index === 0 ? '<span class="badge bg-primary position-absolute bottom-0 start-0 m-1">Ảnh chính</span>' : ''}
            </div>
        `);
                $container.append($imgCard);
            });

            $section.append($container);
            $preview.append($section);
        },

        setupImageUpload() {
            const self = this;
            const $fileInput = $('#edit-new-images');
            const $dropZone = $('#editImageDropZone');

            $dropZone.on('click', function() {
                $fileInput.click();
            });

            $fileInput.on('change', function(e) {
                self.handleFilesTemp(e.target.files);
            });

            $dropZone.on('dragover', function(e) {
                e.preventDefault();
                e.stopPropagation();
                $(this).addClass('border-primary');
            });

            $dropZone.on('dragleave', function(e) {
                e.preventDefault();
                e.stopPropagation();
                $(this).removeClass('border-primary');
            });

            $dropZone.on('drop', function(e) {
                e.preventDefault();
                e.stopPropagation();
                $(this).removeClass('border-primary');
                self.handleFilesTemp(e.originalEvent.dataTransfer.files);
            });
        },

        handleFilesTemp(files) {
            const self = this;
            let hasNewFiles = false;

            Array.from(files).forEach(file => {
                if (!file.type.startsWith('image/')) {
                    self.showToast(`File ${file.name} không phải ảnh`, 'warning');
                    return;
                }
                if (file.size > 5 * 1024 * 1024) {
                    self.showToast(`File ${file.name} quá lớn (> 5MB)`, 'warning');
                    return;
                }
                self.uploadedImagesTemp.push(file);
                hasNewFiles = true;
            });

            if (hasNewFiles) {
                self.renderNewImages();
            }
        },

        renderNewImages() {
            const self = this;
            const $preview = $('#editImagePreview');

            if (self.uploadedImagesTemp.length === 0 && self.uploadedImages.length === 0) {
                return;
            }

            $preview.find('.new-images-section').remove();

            const $newSection = $('<div class="w-100 mb-3 new-images-section"></div>');

            if (self.uploadedImages.length > 0) {
                $newSection.append('<h6 class="text-success mb-2"><i class="bi bi-check-circle-fill me-2"></i>Ảnh mới đã upload</h6>');

                const $uploadedContainer = $('<div class="d-flex flex-wrap gap-2 mb-3"></div>');

                self.uploadedImages.forEach((url, index) => {
                    const $imgCard = $(`
                <div class="position-relative" style="width: 100px;">
                    <img src="${url}" class="img-thumbnail" style="width:100px;height:100px;object-fit:cover;">
                    <button type="button" class="btn btn-danger btn-sm position-absolute top-0 end-0" 
                            style="padding:2px 6px;" data-uploaded-index="${index}">
                        <i class="bi bi-x"></i>
                    </button>
                    ${index === 0 ? '<span class="badge bg-primary position-absolute bottom-0 start-0 m-1">Ảnh chính</span>' : ''}
                </div>
            `);
                    $uploadedContainer.append($imgCard);
                });

                $newSection.append($uploadedContainer);
            }

            if (self.uploadedImagesTemp.length > 0) {
                $newSection.append('<h6 class="text-warning mb-2"><i class="bi bi-exclamation-triangle-fill me-2"></i>Ảnh chưa upload</h6>');

                const $tempContainer = $('<div class="d-flex flex-wrap gap-2"></div>');

                self.uploadedImagesTemp.forEach((file, index) => {
                    const reader = new FileReader();
                    reader.onload = (e) => {
                        const $imgCard = $(`
                    <div class="position-relative" style="width: 100px;">
                        <img src="${e.target.result}" class="img-thumbnail" 
                             style="width:100px;height:100px;object-fit:cover;opacity:0.7;">
                        <button type="button" class="btn btn-danger btn-sm position-absolute top-0 end-0" 
                                style="padding:2px 6px;" data-temp-index="${index}">
                            <i class="bi bi-x"></i>
                        </button>
                        <span class="badge bg-warning position-absolute bottom-0 start-0 m-1">Chưa upload</span>
                    </div>
                `);
                        $tempContainer.append($imgCard);
                    };
                    reader.readAsDataURL(file);
                });

                $newSection.append($tempContainer);
            }

            $preview.append($newSection);

            $preview.off('click', 'button[data-uploaded-index]').on('click', 'button[data-uploaded-index]', function() {
                const index = parseInt($(this).data('uploaded-index'));
                if (confirm('Bạn có chắc muốn xóa ảnh này?')) {
                    self.uploadedImages.splice(index, 1);
                    self.uploadedFiles.splice(index, 1);
                    self.renderNewImages();
                }
            });

            $preview.off('click', 'button[data-temp-index]').on('click', 'button[data-temp-index]', function() {
                const index = parseInt($(this).data('temp-index'));
                self.uploadedImagesTemp.splice(index, 1);
                self.renderNewImages();
            });
        },

        uploadSelectedImages() {
            const self = this;

            if (!self.uploadedImagesTemp || self.uploadedImagesTemp.length === 0) {
                self.showToast('Chưa có ảnh nào để upload', 'warning');
                return;
            }

            const $btn = $('#btnUploadNewImages');
            $btn.prop('disabled', true).html('<span class="spinner-border spinner-border-sm me-2"></span>Đang upload...');

            let successCount = 0;
            let errorCount = 0;
            const total = self.uploadedImagesTemp.length;

            self.uploadedImagesTemp.forEach((file) => {
                const formData = new FormData();
                formData.append('file', file);

                $.ajax({
                    url: 'http://localhost:8080/api/cloudinary/upload',
                    method: 'POST',
                    processData: false,
                    contentType: false,
                    headers: {'Authorization': `Bearer ${self.token}`},
                    data: formData,
                    success: function(response) {
                        if (response.code === 200 && response.result?.url) {
                            self.uploadedImages.push(response.result.url);
                            self.uploadedFiles.push(file);
                            successCount++;
                        } else {
                            errorCount++;
                            console.error('Upload lỗi:', response.message);
                        }
                        self.checkUploadComplete(successCount, errorCount, total, $btn);
                    },
                    error: function(err) {
                        errorCount++;
                        console.error('Upload lỗi:', err);
                        self.checkUploadComplete(successCount, errorCount, total, $btn);
                    }
                });
            });

            self.uploadedImagesTemp = [];
        },

        checkUploadComplete(success, error, total, $btn) {
            const self = this;
            if (success + error === total) {
                $btn.prop('disabled', false).html('<i class="bi bi-cloud-arrow-up me-1"></i>Upload ảnh mới');
                self.renderNewImages();

                if (error > 0) {
                    self.showToast(`Upload xong: ${success} thành công, ${error} thất bại`, 'warning');
                } else {
                    self.showToast(`Upload thành công ${success} ảnh!`, 'success');
                }
            }
        },

        validateForm() {
            const errors = [];

            if (!$('#edit-title').val().trim()) errors.push('Tiêu đề');
            if (!$('#edit-property-type').val()) errors.push('Loại BĐS');
            if (!$('#edit-status').val()) errors.push('Trạng thái');
            if (!$('#edit-category').val()) errors.push('Danh mục');
            if (!$('#edit-price').val() || parseFloat($('#edit-price').val()) <= 0) errors.push('Giá');
            if (!$('#edit-area').val() || parseFloat($('#edit-area').val()) <= 0) errors.push('Diện tích');
            if (!$('#edit-address').val().trim()) errors.push('Địa chỉ');
            if (!$('#edit-city').val()) errors.push('Thành phố');
            if (!$('#edit-district').val()) errors.push('Quận/Huyện');

            if (this.uploadedImagesTemp.length > 0) {
                this.showToast('Vui lòng upload hết ảnh trước khi cập nhật!', 'warning');
                return false;
            }

            if (errors.length > 0) {
                this.showToast('Vui lòng nhập: ' + errors.join(', '), 'warning');
                return false;
            }

            return true;
        },

        // FIX: Sửa các lỗi trong updateProperty
        updateProperty() {
            const self = this;

            if (!self.validateForm()) return;
            if (!self.currentPropertyId) {
                self.showToast('Không xác định được ID BĐS', 'danger');
                return;
            }

            const formData = new FormData();

            // Basic info
            formData.append('title', $('#edit-title').val().trim());
            const description = tinymce.get('edit-description')?.getContent() || '';
            formData.append('description', description);
            formData.append('price', parseFloat($('#edit-price').val()));
            formData.append('area', parseFloat($('#edit-area').val()));
            formData.append('address', $('#edit-address').val().trim());
            formData.append('room', parseInt($('#edit-room').val()) || 0);
            formData.append('bathroom', parseInt($('#edit-bathroom').val()) || 0);
            formData.append('direction', $('#edit-direction').val() || '');

            // IDs
            formData.append('typeId', $('#edit-property-type').val() || '');
            formData.append('statusId', $('#edit-status').val() || '');
            formData.append('categoryId', $('#edit-category').val() || '');
            formData.append('projectId', $('#edit-project').val() || '');
            formData.append('cityId', $('#edit-city').val() || '');
            formData.append('districtId', $('#edit-district').val() || '');

            // ✅ FIX: Thêm floorCount
            formData.append('floorCount', parseInt($('#edit-floor-count').val()) || 0);

            // Additional fields
            formData.append('balconyDirection', $('#edit-balcony-direction').val() || '');
            formData.append('roadWidth', parseFloat($('#edit-road-width').val()) || 0.0);

            // ✅ FIX: Sửa từ edit-road-width thành edit-front-width
            formData.append('frontWidth', parseFloat($('#edit-front-width').val()) || 0.0);

            formData.append('electricPrice', $('#edit-electric-price').val() || '');
            formData.append('waterPrice', $('#edit-water-price').val() || '');
            formData.append('internetPrice', $('#edit-internet-price').val() || '');

            // ✅ FIX: Sửa từ #add-furniture thành #edit-furniture
            formData.append('furniture', $('#edit-furniture').val() || '');

            // Contact info
            formData.append('contactName', $('#edit-contact-name').val() || '');
            formData.append('contactPhone', $('#edit-contact-phone').val() || '');
            formData.append('contactEmail', $('#edit-contact-email').val() || '');

            // Images
            if (self.uploadedFiles.length > 0) {
                self.uploadedFiles.forEach(file => {
                    formData.append('images', file);
                });
                console.log(`Đang gửi ${self.uploadedFiles.length} ảnh mới`);
            } else {
                console.log('Không có ảnh mới, giữ nguyên ảnh cũ');
            }

            const $btn = $('#btnUpdateProperty');
            $btn.prop('disabled', true).html('<span class="spinner-border spinner-border-sm me-2"></span>Đang cập nhật...');

            $.ajax({
                url: `${self.apiUrl}/${self.currentPropertyId}`,
                method: 'PUT',
                data: formData,
                processData: false,
                contentType: false,
                headers: {'Authorization': `Bearer ${self.token}`},
                success: function(response) {
                    self.showToast('Cập nhật thành công!', 'success');
                    $('#editPropertyModal').modal('hide');
                    self.resetForm();

                    if (typeof PropertiesList !== 'undefined' && PropertiesList.reload) {
                        PropertiesList.reload();
                    }
                },
                error: function(err) {
                    const msg = err.responseJSON?.message || 'Lỗi server';
                    self.showToast(msg, 'danger');
                    console.error('Error:', err);
                },
                complete: function() {
                    $btn.prop('disabled', false).html('<i class="bi bi-save me-1"></i>Cập nhật');
                }
            });
        },

        resetForm() {
            $('#editPropertyForm')[0].reset();
            this.currentPropertyId = null;
            this.uploadedImages = [];
            this.uploadedImagesTemp = [];
            this.uploadedFiles = [];
            $('#editImagePreview').empty();
            $('#edit-district').empty().append('<option value="">Chọn quận/huyện</option>').prop('disabled', true);

            if (tinymce.get('edit-description')) {
                tinymce.get('edit-description').setContent('');
            }
        },

        showLoading(show) {
            if (show) {
                $('#editPropertyModal .modal-body').prepend(`
            <div id="editLoadingOverlay" class="text-center py-5">
                <div class="spinner-border text-primary" role="status">
                    <span class="visually-hidden">Đang tải...</span>
                </div>
                <p class="mt-2">Đang tải dữ liệu...</p>
            </div>
        `);
                $('#editPropertyForm').hide();
            } else {
                $('#editLoadingOverlay').remove();
                $('#editPropertyForm').show();
            }
        },

        showToast(message, type = 'info') {
            let toastContainer = $('#toast-container');
            if (toastContainer.length === 0) {
                $('body').append('<div id="toast-container" class="position-fixed top-0 end-0 p-3" style="z-index: 9999"></div>');
                toastContainer = $('#toast-container');
            }

            const bgClassMap = {
                'success': 'bg-success',
                'danger': 'bg-danger',
                'warning': 'bg-warning',
                'info': 'bg-info'
            };
            const bgClass = bgClassMap[type] || 'bg-info';

            const toastHtml = `
        <div class="toast align-items-center text-white ${bgClass} border-0" role="alert">
            <div class="d-flex">
                <div class="toast-body">${message}</div>
                <button type="button" class="btn-close btn-close-white me-2 m-auto" data-bs-dismiss="toast"></button>
            </div>
        </div>
    `;

            const $toast = $(toastHtml);
            toastContainer.append($toast);

            const toast = new bootstrap.Toast($toast[0], {
                autohide: true,
                delay: 3000
            });
            toast.show();

            $toast.on('hidden.bs.toast', function() {
                $(this).remove();
            });
        }
    };
    PropertyEdit.init();

    // =====================================================
    // MODULE: GIÁ TRỊ ƯỚC TÍNH
    // =====================================================
    const PropertyFormAreaAndPrice = {
        elements: {
            area: $('#add-area'),
            price: $('#add-price'),
            pricePerM2Display: $('#pricePerM2Display')
        },

        init() {
            this.blindEvents()
        },
        blindEvents() {
            const self = this
            this.elements.area.on('input', function () {
                self.updatePricePerM2()
            })
            this.elements.price.on('input', function () {
                self.updatePricePerM2()
            })
        },

        updatePricePerM2() {
            const area = parseFloat(this.elements.area.val())
            const price = parseFloat(this.elements.price.val())
            const display = this.elements.pricePerM2Display

            // chek Điều kiện
            if (area > 0 && price > 0) {
                const perM2 = price / area
                display.text(perM2.toLocaleString('vi-VN') + ' VNĐ/m²')
            } else {
                display.text('-')
            }
        }

    }
    PropertyFormAreaAndPrice.init()

    // =====================================================
    // MODULE: Lấy giá trị input price dễ đọc
    // =====================================================
    const PropertyPrice = {
        elements: {
            price: $('#add-price'),
            preview: $('#price-preview')
        },

        init() {
            this.blindEvents()
        },
        blindEvents() {
            const self = this
            this.elements.price.on('input', function () {
                self.updatePreview($(this).val())
            })
        },
        updatePreview(value) {
            if (!value) {
                this.elements.preview.text('')
                return
            }

            const num = parseInt(value)
            const formatted = new Intl.NumberFormat('vi-VN').format(num)
            let shortForm = ''

            if (num >= 1_000_000_000) shortForm = (num / 1_000_000_000).toFixed(2).replace(/\.00$/, '') + ' tỷ '
            else if (num >= 1_000_000) shortForm = (num / 1_000_000).toFixed(2).replace(/\.00$/, '') + ' triệu '
            else if (num > 1_000) shortForm = (num / 1_000) + ' nghìn'
            else shortForm = num + ' đồng '

            this.elements.preview.text(`${formatted} VNĐ (${shortForm})`)
        }
    }
    PropertyPrice.init()


})