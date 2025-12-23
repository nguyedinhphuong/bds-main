// main.js
class RealEstateApp {
    constructor() {
        // Khởi tạo khi DOM ready
        $(document).ready(() => {
            this.init();
        });
    }

    init() {
        console.log('Initializing Real Estate Application...');

        // Initialize modules
        this.initializeApp();
        this.bindGlobalEvents();
        this.checkFirstVisit();
        this.addProvinceSelector();
    }

    initializeApp() {
        // Initialize tooltips
        this.initTooltips();

        // Initialize modals
        this.initModals();

        // Initialize event listeners
        this.initEventListeners();

        // Check for updates
        this.checkForUpdates();

        // Set initial UI state
        this.setInitialUIState();

        // Welcome message for logged in users
        if (window.authModule && authModule.currentUser) {
            setTimeout(() => {
                Utils.showToast(`Chào mừng trở lại, ${authModule.currentUser.name}!`, 'success');
            }, 1000);
        }
    }

    initTooltips() {
        // Initialize Bootstrap tooltips
        if (typeof bootstrap !== 'undefined' && bootstrap.Tooltip) {
            const tooltipTriggerList = [].slice.call(document.querySelectorAll('[data-bs-toggle="tooltip"]'));
            tooltipTriggerList.map(function (tooltipTriggerEl) {
                return new bootstrap.Tooltip(tooltipTriggerEl, {
                    trigger: 'hover'
                });
            });
        }
    }

    initModals() {
        // Initialize all modals
        $('.modal').on('show.bs.modal', function () {
            $(this).find('.modal-content').addClass('animate__animated animate__fadeIn');
        });

        $('.modal').on('hidden.bs.modal', function () {
            $(this).find('form').trigger('reset');
        });
    }

    initEventListeners() {
        // Global keyboard shortcuts
        $(document).on('keydown', (e) => {
            // Escape key closes modals
            if (e.key === 'Escape') {
                $('.modal.show').modal('hide');
            }

            // Ctrl/Cmd + F focuses search
            if ((e.ctrlKey || e.metaKey) && e.key === 'f') {
                e.preventDefault();
                $('#global-search').focus();
            }

            // Ctrl/Cmd + R refreshes data
            if ((e.ctrlKey || e.metaKey) && e.key === 'r') {
                e.preventDefault();
                if (window.propertyModule) {
                    propertyModule.loadProperties();
                }
            }
        });

        // Handle window resize
        $(window).on('resize', Utils.debounce(() => {
            this.handleResize();
        }, 250));

        // Handle online/offline status
        $(window).on('online', () => {
            Utils.showToast('Đã kết nối lại Internet', 'success');
            if (window.propertyModule) {
                propertyModule.loadProperties();
            }
        });

        $(window).on('offline', () => {
            Utils.showToast('Mất kết nối Internet. Vui lòng kiểm tra kết nối của bạn.', 'warning');
        });
    }

    bindGlobalEvents() {
        // Handle user login
        $(document).on('user:loggedIn', (event, user) => {
            console.log('User logged in:', user.name);
            this.onUserLoggedIn(user);
        });

        // Handle user logout
        $(document).on('user:loggedOut', () => {
            console.log('User logged out');
            this.onUserLoggedOut();
        });

        // Handle property selection
        $(document).on('property:selected', (event, property) => {
            console.log('Property selected:', property.title);
            this.onPropertySelected(property);
        });
    }

    onUserLoggedIn(user) {
        // Update user-specific UI
        $('#welcome-message').text(`Xin chào, ${user.name}!`).fadeIn();

        // Load user-specific data
        if (window.propertyModule && propertyModule.currentView === 'my-properties') {
            propertyModule.loadProperties();
        }

        // Update favorites
        this.loadFavorites();
    }

    onUserLoggedOut() {
        // Clear user-specific UI
        $('#welcome-message').fadeOut();

        // Reset to all properties view
        if (window.propertyModule) {
            propertyModule.switchView('all');
        }
    }

    onPropertySelected(property) {
        // Update URL with property ID
        Utils.setQueryParam('property', property.id);

        // Show property details in a panel or modal
        this.showPropertyQuickView(property);
    }

    showPropertyQuickView(property) {
        // Create quick view panel
        const quickView = `
            <div class="quick-view-panel" style="position: absolute; bottom: 20px; left: 20px; right: 20px; background: white; border-radius: 10px; box-shadow: 0 4px 12px rgba(0,0,0,0.15); z-index: 1000; max-width: 400px;">
                <div class="quick-view-header" style="padding: 15px; border-bottom: 1px solid #eee; display: flex; justify-content: space-between; align-items: center;">
                    <h5 style="margin: 0; font-size: 16px;">${property.title}</h5>
                    <button class="btn-close-quick-view" style="background: none; border: none; font-size: 18px; cursor: pointer; color: #666;">
                        <i class="fas fa-times"></i>
                    </button>
                </div>
                <div class="quick-view-body" style="padding: 15px;">
                    <img src="${property.imageUrls?.[0] || CONFIG.DEFAULT_IMAGE}" 
                         alt="${property.title}"
                         style="width: 100%; height: 150px; object-fit: cover; border-radius: 8px; margin-bottom: 10px;">
                    <div class="quick-view-details">
                        <div class="quick-view-price" style="color: #e53e3e; font-weight: bold; font-size: 18px; margin-bottom: 5px;">${Utils.formatPrice(property.price)}</div>
                        <div class="quick-view-location" style="font-size: 14px; color: #666; margin-bottom: 10px;">
                            <i class="fas fa-map-marker-alt"></i>
                            ${propertyModule.formatAddress(property)}
                        </div>
                        <div class="quick-view-features" style="display: flex; gap: 15px; font-size: 13px; color: #666;">
                            ${property.bedroom ? `<span><i class="fas fa-bed"></i> ${property.bedroom} PN</span>` : ''}
                            ${property.area ? `<span><i class="fas fa-ruler-combined"></i> ${property.area} m²</span>` : ''}
                        </div>
                    </div>
                </div>
                <div class="quick-view-footer" style="padding: 15px; border-top: 1px solid #eee; display: flex; gap: 10px;">
                    <button class="btn btn-primary btn-sm btn-contact-quick-view" 
                            onclick="propertyModule.showContactModal(${property.id})"
                            style="flex: 1;">
                        <i class="fas fa-phone-alt me-2"></i>Liên hệ
                    </button>
                    <button class="btn btn-outline-primary btn-sm" 
                            onclick="propertyModule.showPropertyDetail(${property.id})"
                            style="flex: 1;">
                        <i class="fas fa-info-circle me-2"></i>Chi tiết
                    </button>
                </div>
            </div>
        `;

        // Add to DOM
        $('.map-container').append(quickView);

        // Bind close event
        $('.btn-close-quick-view').on('click', () => {
            $('.quick-view-panel').remove();
            Utils.removeQueryParam('property');
        });
    }

    loadFavorites() {
        if (!authModule.isAuthenticated()) return;

        const favorites = JSON.parse(localStorage.getItem('favorites') || '[]');

        if (favorites.length > 0) {
            // Update favorite count in navbar
            $('#favorite-count').text(favorites.length).show();
        }
    }

    handleResize() {
        // Handle responsive behavior
        const width = window.innerWidth;

        if (width < 768) {
            // Mobile view
            $('.sidebar').addClass('mobile-view');
            $('.map-container').addClass('mobile-view');
        } else {
            // Desktop view
            $('.sidebar').removeClass('mobile-view');
            $('.map-container').removeClass('mobile-view');
        }

        // Update map size
        if (window.mapModule && mapModule.map) {
            mapModule.map.invalidateSize();
        }
    }

    checkFirstVisit() {
        const firstVisit = !localStorage.getItem('hasVisited');

        if (firstVisit) {
            localStorage.setItem('hasVisited', 'true');

            // Show welcome tour
            setTimeout(() => {
                this.showWelcomeTour();
            }, 1000);
        }
    }

    showWelcomeTour() {
        // Simple welcome message
        if (typeof Swal !== 'undefined') {
            Swal.fire({
                title: 'Chào mừng đến với RealEstate Pro!',
                html: `
                    <div style="text-align: left;">
                        <p><strong>Hướng dẫn sử dụng:</strong></p>
                        <ul style="padding-left: 20px;">
                            <li>🎯 <strong>Tìm kiếm</strong>: Sử dụng thanh tìm kiếm để tìm BĐS theo từ khóa</li>
                            <li>🔍 <strong>Bộ lọc</strong>: Sử dụng các bộ lọc để tìm kiếm chính xác hơn</li>
                            <li>📍 <strong>Bản đồ</strong>: Nhấp vào các marker để xem thông tin chi tiết</li>
                            <li>❤️ <strong>Yêu thích</strong>: Nhấn trái tim để lưu BĐS yêu thích</li>
                        </ul>
                        <p>Bắt đầu khám phá ngay!</p>
                    </div>
                `,
                icon: 'info',
                confirmButtonText: 'Bắt đầu',
                width: 600,
                padding: '3em'
            });
        }
    }

    checkForUpdates() {
        // Check for app updates
        const currentVersion = '1.0.0';
        const storedVersion = localStorage.getItem('appVersion');

        if (storedVersion !== currentVersion) {
            localStorage.setItem('appVersion', currentVersion);

            // Show update notification if version changed
            if (storedVersion) {
                Utils.showToast('Ứng dụng đã được cập nhật phiên bản mới!', 'info');
            }
        }
    }

    setInitialUIState() {
        // Set theme preference
        const theme = localStorage.getItem('theme') || 'light';
        $('body').attr('data-theme', theme);

        // Set language
        const language = localStorage.getItem('language') || 'vi';
        $('html').attr('lang', language);

        // Apply URL parameters
        this.applyUrlParameters();
    }

    applyUrlParameters() {
        // Apply property ID from URL
        const propertyId = Utils.getQueryParam('property');
        if (propertyId && window.propertyModule) {
            propertyModule.showPropertyDetail(parseInt(propertyId));
        }
    }

    initializeApp() {
        console.log('Initializing Real Estate Application...');

        // Initialize modules
        this.initializeApp();
        this.bindGlobalEvents();
        this.checkFirstVisit();

        // Add coordinate management tools
        this.addCoordinateTools();
    }

    addCoordinateTools() {
        // Add coordinate debug panel for development
        if (window.location.hostname === 'localhost' || window.location.hostname === '127.0.0.1') {
            this.addCoordinateDebugPanel();
        }

        // Add address search tool
        this.addAddressSearchTool();
    }

    addCoordinateDebugPanel() {
        const debugPanel = `
            <div class="coordinate-debug" id="coordinate-debug" style="display: none;">
                <h6><i class="fas fa-bug me-2"></i>Coordinate Debug</h6>
                <div id="debug-content"></div>
                <button class="btn btn-sm btn-outline-secondary mt-2 w-100" onclick="$('#coordinate-debug').toggle()">
                    <i class="fas fa-eye-slash me-1"></i>Toggle
                </button>
            </div>
        `;

        $('.map-container').append(debugPanel);

        // Listen for property selection to show debug info
        $(document).on('property:selected', (event, property) => {
            this.showCoordinateDebugInfo(property);
        });
    }

    showCoordinateDebugInfo(property) {
        const content = `
            <div class="coordinate-debug-item">
                <span class="coordinate-debug-label">ID:</span>
                <span class="coordinate-debug-value">${property.id}</span>
            </div>
            <div class="coordinate-debug-item">
                <span class="coordinate-debug-label">Lat/Lng:</span>
                <span class="coordinate-debug-value">${property.lat?.toFixed(6)}, ${property.lng?.toFixed(6)}</span>
            </div>
            <div class="coordinate-debug-item">
                <span class="coordinate-debug-label">Source:</span>
                <span class="coordinate-debug-value">${property.coordinateSource || 'unknown'}</span>
            </div>
            <div class="coordinate-debug-item">
                <span class="coordinate-debug-label">Address:</span>
                <span class="coordinate-debug-value">${Utils.formatFullAddress(property)}</span>
            </div>
            <div class="coordinate-debug-item">
                <span class="coordinate-debug-label">District:</span>
                <span class="coordinate-debug-value">${property.district || 'N/A'}</span>
            </div>
        `;

        $('#debug-content').html(content);
        $('#coordinate-debug').show();
    }

    addAddressSearchTool() {
        const searchTool = `
            <div class="address-search-tool" id="address-search-tool" style="display: none;">
                <div class="mb-2">
                    <strong><i class="fas fa-search-location me-2"></i>Tìm kiếm địa chỉ</strong>
                    <button class="btn-close float-end" onclick="$('#address-search-tool').hide()"></button>
                </div>
                <div class="address-input-group">
                    <input type="text" id="search-address" placeholder="Số nhà, đường..." class="form-control form-control-sm">
                </div>
                <div class="address-input-group">
                    <input type="text" id="search-district" placeholder="Quận/Huyện" class="form-control form-control-sm">
                    <input type="text" id="search-city" placeholder="Thành phố" value="Hà Nội" class="form-control form-control-sm">
                </div>
                <button class="btn btn-primary btn-sm w-100" id="btn-geocode-search">
                    <i class="fas fa-map-marker-alt me-1"></i>Tìm trên bản đồ
                </button>
            </div>
        `;

        $('.map-container').append(searchTool);

        // Add button to show search tool
        $('.map-controls').prepend(`
            <button class="map-control-btn" id="btn-address-search" title="Tìm kiếm địa chỉ">
                <i class="fas fa-search-location"></i>
            </button>
        `);

        $('#btn-address-search').on('click', () => {
            $('#address-search-tool').toggle();
        });

        $('#btn-geocode-search').on('click', async () => {
            const address = $('#search-address').val().trim();
            const district = $('#search-district').val().trim();
            const city = $('#search-city').val().trim() || 'Hà Nội';

            if (!district && !address) {
                Utils.showToast('Vui lòng nhập ít nhất quận hoặc địa chỉ', 'warning');
                return;
            }

            if (window.mapModule) {
                const title = address || district || city;
                await mapModule.geocodeAndAddMarker(address, district, city, title);
                $('#address-search-tool').hide();
            }
        });
    }

    async batchUpdateCoordinates() {
        if (!window.propertyModule) return;

        const confirmed = await Utils.confirm(
            'Bạn có chắc muốn cập nhật tọa độ cho tất cả bất động sản? Quá trình này có thể mất vài phút.',
            'Cập nhật tọa độ hàng loạt'
        );

        if (!confirmed) return;

        try {
            Utils.showLoading('Đang cập nhật tọa độ...');

            // Lấy tất cả properties
            const properties = propertyModule.allProperties;

            // Batch geocode
            const results = await Utils.batchGeocodeProperties(properties);

            // Update properties with new coordinates
            results.forEach(result => {
                const property = properties.find(p => p.id === result.id);
                if (property) {
                    property.lat = result.lat;
                    property.lng = result.lng;
                    property.coordinateSource = result.source;
                }
            });

            // Update cache
            const cache = {};
            results.forEach(result => {
                cache[result.id] = {
                    lat: result.lat,
                    lng: result.lng,
                    source: result.source,
                    address: result.formatted_address,
                    timestamp: new Date().toISOString()
                };
            });
            localStorage.setItem('propertyCoordinates', JSON.stringify(cache));

            // Update UI
            propertyModule.processProperties();
            propertyModule.renderProperties();

            if (window.mapModule) {
                mapModule.updateMarkers(propertyModule.filteredProperties);
            }

            Utils.hideLoading();
            Utils.showToast(`Đã cập nhật tọa độ cho ${results.length} bất động sản`, 'success');

        } catch (error) {
            console.error('Batch update coordinates error:', error);
            Utils.hideLoading();
            Utils.showToast('Lỗi cập nhật tọa độ hàng loạt', 'error');
        }
    }
    addProvinceSelector() {
        const selector = `
            <div class="province-selector" id="province-selector" style="display: none;">
                <div class="mb-2">
                    <strong><i class="fas fa-map me-2"></i>Chọn tỉnh thành</strong>
                    <button class="btn-close float-end" onclick="$('#province-selector').hide()"></button>
                </div>
                <div class="search-box mb-2">
                    <input type="text" id="province-search" placeholder="Tìm tỉnh thành..." 
                           class="form-control form-control-sm">
                </div>
                <div class="province-list" id="province-list" 
                     style="max-height: 300px; overflow-y: auto;">
                    <!-- Provinces will be loaded here -->
                </div>
            </div>
        `;

        $('.map-container').append(selector);

        $('.map-controls').prepend(`
            <button class="map-control-btn" id="btn-province-selector" title="Chọn tỉnh thành">
                <i class="fas fa-map-marked-alt"></i>
            </button>
        `);

        $('#btn-province-selector').on('click', () => {
            $('#province-selector').toggle();
            this.loadProvinceList();
        });

        // Tìm kiếm tỉnh thành
        $('#province-search').on('input', Utils.debounce(() => {
            this.filterProvinceList();
        }, 300));
    }

    loadProvinceList() {
        const provinces = Utils.getProvincesList();
        const listHtml = provinces.map(province => `
            <div class="province-item" data-province="${province.id}" 
                 style="padding: 8px; border-bottom: 1px solid #eee; cursor: pointer;"
                 onclick="realEstateApp.selectProvince('${province.id}')">
                <div class="d-flex justify-content-between align-items-center">
                    <span>${province.name}</span>
                    <small class="text-muted">${this.getPropertyCountByProvince(province.id)} BĐS</small>
                </div>
            </div>
        `).join('');

        $('#province-list').html(listHtml);
    }

    filterProvinceList() {
        const searchTerm = $('#province-search').val().toLowerCase().trim();

        $('.province-item').each(function() {
            const provinceName = $(this).text().toLowerCase();
            const matches = provinceName.includes(searchTerm);
            $(this).toggle(matches);
        });
    }

    getPropertyCountByProvince(provinceId) {
        if (!window.propertyModule) return 0;

        return propertyModule.allProperties.filter(property => {
            const propertyProvince = property.province || property.city || '';
            return Utils.normalizeCityName(propertyProvince) === provinceId;
        }).length;
    }

    selectProvince(provinceId) {
        if (window.propertyModule) {
            propertyModule.handleProvinceChange(provinceId);
            $('#province-selector').hide();
        }
    }

    // Thêm CSS cho province selector
    addProvinceSelectorStyles() {
        const styles = `
            <style>
                .province-selector {
                    position: absolute;
                    top: 80px;
                    left: 20px;
                    z-index: 1000;
                    background: white;
                    padding: 15px;
                    border-radius: 10px;
                    box-shadow: 0 4px 12px rgba(0,0,0,0.15);
                    min-width: 300px;
                    max-width: 400px;
                }
                
                .province-item:hover {
                    background-color: #f8f9fa;
                }
                
                .province-item.active {
                    background-color: #e3f2fd;
                    border-left: 3px solid #2196f3;
                }
            </style>
        `;

        $('head').append(styles);
    }
}

// Khởi tạo ứng dụng
$(document).ready(function() {
    window.realEstateApp = new RealEstateApp();
    console.log('RealEstate Pro Application initialized successfully');
});