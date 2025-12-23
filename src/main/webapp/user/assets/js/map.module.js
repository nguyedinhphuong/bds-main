// map.module.js
class MapModule {
    constructor() {
        this.map = null;
        this.markerCluster = null;
        this.currentMarkers = [];
        this.userMarker = null;

        // Khởi tạo khi DOM ready
        $(document).ready(() => {
            this.init();
        });
    }

    init() {
        this.initializeMap();
        this.bindEvents();
    }

    initializeMap() {
        try {
            // Kiểm tra Leaflet đã được load chưa
            if (typeof L === 'undefined') {
                console.error('Leaflet library not loaded');
                return;
            }

            this.map = L.map('map', {
                zoomControl: false,
                preferCanvas: true,
                maxZoom: CONFIG.MAP_MAX_ZOOM,
                minZoom: CONFIG.MAP_MIN_ZOOM
            }).setView(CONFIG.MAP_DEFAULT_CENTER, CONFIG.MAP_DEFAULT_ZOOM);

            // Add tile layer
            L.tileLayer('https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png', {
                attribution: '© OpenStreetMap contributors',
                maxZoom: CONFIG.MAP_MAX_ZOOM
            }).addTo(this.map);

            // Add zoom control
            L.control.zoom({ position: 'topleft' }).addTo(this.map);

            // Initialize marker cluster
            if (typeof L.markerClusterGroup === 'function') {
                this.markerCluster = L.markerClusterGroup({
                    spiderfyOnMaxZoom: true,
                    showCoverageOnHover: false,
                    zoomToBoundsOnClick: true,
                    maxClusterRadius: 80,
                    disableClusteringAtZoom: 16
                });

                this.map.addLayer(this.markerCluster);
            } else {
                console.warn('MarkerCluster not available, using simple markers');
            }

        } catch (error) {
            console.error('Error initializing map:', error);
        }
    }

    bindEvents() {
        $(document).ready(() => {
            // Geolocation
            $('#btn-geolocation').on('click', () => this.geolocate());

            // Fullscreen
            $('#btn-fullscreen').on('click', () => this.toggleFullscreen());

            // Zoom controls
            $('#btn-zoom-in').on('click', () => this.map && this.map.zoomIn());
            $('#btn-zoom-out').on('click', () => this.map && this.map.zoomOut());

            // Refresh map
            $('#btn-refresh-map').on('click', () => this.refreshMap());

            // Handle fullscreen change
            document.addEventListener('fullscreenchange', () => {
                const btn = $('#btn-fullscreen i');
                if (btn.hasClass('fa-expand')) {
                    btn.removeClass('fa-expand').addClass('fa-compress');
                } else {
                    btn.removeClass('fa-compress').addClass('fa-expand');
                }
            });
        });
    }

    updateMarkers(properties) {
        if (!this.map) {
            console.error('Map not initialized');
            return;
        }

        // Clear existing markers
        this.clearMarkers();

        if (!properties || properties.length === 0) {
            console.log('No properties to display on map');
            return;
        }

        // Add markers for each property
        properties.forEach(property => {
            this.addPropertyMarker(property);
        });

        // Fit bounds to show all markers
        if (this.markerCluster && this.markerCluster.getLayers().length > 0) {
            try {
                this.map.fitBounds(this.markerCluster.getBounds(), {
                    padding: [50, 50],
                    maxZoom: 15
                });
            } catch (error) {
                console.warn('Could not fit bounds:', error);
            }
        }
    }

    addPropertyMarker(property) {
        if (!this.map) return;

        // Get coordinates
        let lat = property.lat;
        let lng = property.lng;

        // Fallback to random location if coordinates are invalid
        if (!lat || !lng || isNaN(lat) || isNaN(lng)) {
            const randomOffset = (Math.random() - 0.5) * 0.1;
            lat = CONFIG.MAP_DEFAULT_CENTER[0] + randomOffset;
            lng = CONFIG.MAP_DEFAULT_CENTER[1] + randomOffset;
        }

        // Determine marker type
        const isPremium = property.price >= CONFIG.PREMIUM_THRESHOLD;
        const markerType = isPremium ? 'premium' : 'regular';

        // Create custom icon
        const icon = this.createMarkerIcon(property, markerType);

        // Create marker
        const marker = L.marker([lat, lng], { icon: icon });

        // Create popup content
        const popupContent = this.createPopupContent(property);

        // Bind popup
        marker.bindPopup(popupContent, {
            maxWidth: 300,
            minWidth: 250,
            className: 'property-popup'
        });

        // Add click event
        marker.on('click', () => {
            this.handleMarkerClick(property);
        });

        // Add to cluster or map
        if (this.markerCluster) {
            this.markerCluster.addLayer(marker);
        } else {
            marker.addTo(this.map);
        }

        this.currentMarkers.push(marker);
    }

    createMarkerIcon(property, type) {
        const isPremium = type === 'premium';
        const price = Utils.formatPriceShort(property.price);
        const status = property.status || property.approvalStatus?.name;

        // Determine color based on type and status
        let color = isPremium ? CONFIG.PREMIUM_COLOR : CONFIG.PRIMARY_COLOR;

        if (status === 'pending' || status === 'PENDING') {
            color = CONFIG.WARNING_COLOR;
        } else if (status === 'sold' || status === 'SOLD' || status === 'rented' || status === 'RENTED') {
            color = CONFIG.SECONDARY_COLOR;
        } else if (status === 'rejected' || status === 'REJECTED') {
            color = CONFIG.ERROR_COLOR;
        }

        // Create custom HTML for marker
        const html = `
            <div class="custom-marker ${type}" 
                 style="background-color: ${color}; border: 2px solid white; border-radius: 50%; width: 40px; height: 40px; display: flex; align-items: center; justify-content: center; color: white; font-weight: bold; box-shadow: 0 2px 4px rgba(0,0,0,0.3);">
                <div style="font-size: 10px;">${price}</div>
            </div>
        `;

        return L.divIcon({
            html: html,
            iconSize: [40, 40],
            iconAnchor: [20, 40],
            popupAnchor: [0, -40],
            className: 'custom-marker-container'
        });
    }

    createPopupContent(property) {
        const imageUrl = property.imageUrls?.[0] || CONFIG.DEFAULT_IMAGE;
        const formattedPrice = Utils.formatPrice(property.price);
        const address = this.formatAddress(property);
        const typeName = property.type?.name || 'Không xác định';
        const formattedDate = Utils.formatDate(property.createdDate);

        return `
            <div class="property-popup-content" style="min-width: 250px;">
                <div class="popup-image" style="width: 100%; height: 150px; overflow: hidden; border-radius: 8px 8px 0 0;">
                    <img src="${imageUrl}" 
                         alt="${property.title}" 
                         style="width: 100%; height: 100%; object-fit: cover;"
                         onerror="this.src='${CONFIG.DEFAULT_IMAGE}'">
                </div>
                <div class="popup-body" style="padding: 10px;">
                    <h6 class="popup-title" style="margin: 0 0 5px 0; font-size: 14px; font-weight: bold;">${property.title}</h6>
                    <div class="popup-price" style="color: #e53e3e; font-weight: bold; font-size: 16px; margin-bottom: 5px;">${formattedPrice}</div>
                    <div class="popup-location" style="font-size: 12px; color: #666; margin-bottom: 8px;">
                        <i class="fas fa-map-marker-alt" style="margin-right: 5px;"></i>
                        ${address}
                    </div>
                    <div class="popup-details" style="display: flex; gap: 10px; font-size: 12px; color: #666; margin-bottom: 8px;">
                        <span class="badge bg-primary" style="font-size: 10px; padding: 3px 6px;">${typeName}</span>
                        ${property.area ? `<span><i class="fas fa-ruler-combined"></i> ${property.area}m²</span>` : ''}
                        ${property.bedroom ? `<span><i class="fas fa-bed"></i> ${property.bedroom} PN</span>` : ''}
                    </div>
                    <div class="popup-footer" style="display: flex; justify-content: space-between; align-items: center; font-size: 11px;">
                        <small class="text-muted">
                            <i class="far fa-clock"></i> ${formattedDate}
                        </small>
                        <button class="btn btn-sm btn-primary btn-contact-popup" 
                                onclick="if(window.propertyModule) window.propertyModule.showContactModal(${property.id})"
                                style="padding: 3px 8px; font-size: 11px;">
                            <i class="fas fa-phone-alt"></i> Liên hệ
                        </button>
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

        return parts.length > 0 ? parts.join(', ') : 'Chưa có địa chỉ';
    }

    handleMarkerClick(property) {
        if (!this.map) return;

        // Center map on marker
        this.map.setView([property.lat, property.lng], 15);

        // Highlight corresponding property card
        const card = $(`.property-card[data-id="${property.id}"], .premium-card[data-id="${property.id}"]`);
        if (card.length) {
            // Scroll to card
            $('.sidebar').animate({
                scrollTop: card.offset().top - $('.sidebar').offset().top + $('.sidebar').scrollTop() - 100
            }, 500);

            // Add highlight effect
            card.addClass('highlight');
            setTimeout(() => card.removeClass('highlight'), 2000);
        }

        // Trigger custom event
        $(document).trigger('property:selected', [property]);
    }

    geolocate() {
        if (!navigator.geolocation) {
            Utils.showToast('Trình duyệt không hỗ trợ định vị', 'error');
            return;
        }

        // Show loading
        const btn = $('#btn-geolocation');
        const originalIcon = btn.html();
        btn.prop('disabled', true).html('<i class="fas fa-spinner fa-spin"></i>');

        navigator.geolocation.getCurrentPosition(
            (position) => {
                const lat = position.coords.latitude;
                const lng = position.coords.longitude;

                // Remove previous user marker
                if (this.userMarker && this.map) {
                    this.map.removeLayer(this.userMarker);
                }

                // Add user marker
                if (this.map) {
                    this.userMarker = L.marker([lat, lng], {
                        icon: L.divIcon({
                            html: '<div class="user-marker" style="background-color: #10b981; border: 2px solid white; border-radius: 50%; width: 30px; height: 30px; display: flex; align-items: center; justify-content: center; color: white;"><i class="fas fa-user"></i></div>',
                            iconSize: [30, 30],
                            className: 'user-marker-container'
                        })
                    }).addTo(this.map);

                    // Center map on user location
                    this.map.setView([lat, lng], 14);
                }

                // Show success message
                Utils.showToast('Đã định vị vị trí của bạn', 'success');

                // Restore button
                btn.prop('disabled', false).html(originalIcon);
            },
            (error) => {
                console.error('Geolocation error:', error);

                let errorMessage = 'Không thể lấy vị trí';
                switch (error.code) {
                    case error.PERMISSION_DENIED:
                        errorMessage = 'Bạn đã từ chối quyền truy cập vị trí';
                        break;
                    case error.POSITION_UNAVAILABLE:
                        errorMessage = 'Thông tin vị trí không khả dụng';
                        break;
                    case error.TIMEOUT:
                        errorMessage = 'Yêu cầu vị trí đã hết thời gian';
                        break;
                }

                Utils.showToast(errorMessage, 'error');

                // Restore button
                btn.prop('disabled', false).html(originalIcon);
            },
            {
                enableHighAccuracy: true,
                timeout: 10000,
                maximumAge: 0
            }
        );
    }

    toggleFullscreen() {
        const mapContainer = $('.map-container')[0];

        if (!document.fullscreenElement) {
            // Enter fullscreen
            if (mapContainer.requestFullscreen) {
                mapContainer.requestFullscreen();
            } else if (mapContainer.webkitRequestFullscreen) {
                mapContainer.webkitRequestFullscreen();
            } else if (mapContainer.msRequestFullscreen) {
                mapContainer.msRequestFullscreen();
            }
        } else {
            // Exit fullscreen
            if (document.exitFullscreen) {
                document.exitFullscreen();
            } else if (document.webkitExitFullscreen) {
                document.webkitExitFullscreen();
            } else if (document.msExitFullscreen) {
                document.msExitFullscreen();
            }
        }
    }

    refreshMap() {
        if (!this.map) return;

        // Clear all markers
        this.clearMarkers();

        // Re-center map
        this.map.setView(CONFIG.MAP_DEFAULT_CENTER, CONFIG.MAP_DEFAULT_ZOOM);

        // Show message
        Utils.showToast('Đã làm mới bản đồ', 'info');

        // Reload properties if available
        if (window.propertyModule) {
            window.propertyModule.loadProperties();
        }
    }

    clearMarkers() {
        if (this.markerCluster) {
            this.markerCluster.clearLayers();
        } else if (this.map) {
            this.currentMarkers.forEach(marker => {
                this.map.removeLayer(marker);
            });
        }

        this.currentMarkers = [];

        if (this.userMarker && this.map) {
            this.map.removeLayer(this.userMarker);
            this.userMarker = null;
        }
    }
    createMarkerIcon(property, type) {
        const isPremium = type === 'premium';
        const price = Utils.formatPriceShort(property.price);
        const status = property.status || property.approvalStatus?.name;

        // Determine color based on type and status
        let color = isPremium ? CONFIG.PREMIUM_COLOR : CONFIG.PRIMARY_COLOR;

        if (status === 'pending' || status === 'PENDING') {
            color = CONFIG.WARNING_COLOR;
        } else if (status === 'sold' || status === 'SOLD' || status === 'rented' || status === 'RENTED') {
            color = CONFIG.SECONDARY_COLOR;
        } else if (status === 'rejected' || status === 'REJECTED') {
            color = CONFIG.ERROR_COLOR;
        }

        // Add indicator for coordinate source
        let sourceIndicator = '';
        if (property.coordinateSource) {
            const sourceColors = {
                'database': '#10b981',
                'cache': '#3b82f6',
                'district': '#8b5cf6',
                'district_fallback': '#ec4899',
                'random_hanoi': '#f59e0b',
                'error_fallback': '#ef4444'
            };

            const sourceColor = sourceColors[property.coordinateSource] || '#6b7280';
            sourceIndicator = `
                <div class="source-indicator" 
                     style="position: absolute; top: -2px; right: -2px; width: 8px; height: 8px; 
                            background-color: ${sourceColor}; border-radius: 50%; border: 1px solid white;">
                </div>
            `;
        }

        // Create custom HTML for marker
        const html = `
            <div class="custom-marker ${type}" 
                 style="position: relative; background-color: ${color}; border: 2px solid white; 
                        border-radius: 50%; width: 40px; height: 40px; display: flex; 
                        align-items: center; justify-content: center; color: white; 
                        font-weight: bold; box-shadow: 0 2px 4px rgba(0,0,0,0.3);">
                <div style="font-size: 10px;">${price}</div>
                ${sourceIndicator}
            </div>
        `;

        return L.divIcon({
            html: html,
            iconSize: [40, 40],
            iconAnchor: [20, 40],
            popupAnchor: [0, -40],
            className: 'custom-marker-container'
        });
    }

    createPopupContent(property) {
        const imageUrl = property.imageUrls?.[0] || CONFIG.DEFAULT_IMAGE;
        const formattedPrice = Utils.formatPrice(property.price);
        const address = Utils.formatFullAddress(property);
        const typeName = property.type?.name || 'Không xác định';
        const formattedDate = Utils.formatDate(property.createdDate);

        // Hiển thị nguồn tọa độ
        let coordinateInfo = '';
        if (property.coordinateSource) {
            const sourceLabels = {
                'database': 'Tọa độ chính xác',
                'cache': 'Tọa độ đã lưu',
                'district': 'Tọa độ từ quận',
                'district_fallback': 'Tọa độ gần đúng (quận)',
                'random_hanoi': 'Tọa độ gần đúng (Hà Nội)',
                'error_fallback': 'Tọa độ ước tính'
            };

            const sourceLabel = sourceLabels[property.coordinateSource] || 'Tọa độ ước tính';
            coordinateInfo = `
                <div class="coordinate-source" style="font-size: 10px; color: #666; margin-top: 5px;">
                    <i class="fas fa-map-pin"></i> ${sourceLabel}
                </div>
            `;
        }

        return `
            <div class="property-popup-content" style="min-width: 280px;">
                <div class="popup-header" style="padding: 10px; background: #f8f9fa; border-bottom: 1px solid #dee2e6;">
                    <h6 class="popup-title" style="margin: 0; font-size: 14px; font-weight: bold;">${property.title}</h6>
                </div>
                <div class="popup-image" style="width: 100%; height: 150px; overflow: hidden;">
                    <img src="${imageUrl}" 
                         alt="${property.title}" 
                         style="width: 100%; height: 100%; object-fit: cover;"
                         onerror="this.src='${CONFIG.DEFAULT_IMAGE}'">
                </div>
                <div class="popup-body" style="padding: 10px;">
                    <div class="popup-price" style="color: #e53e3e; font-weight: bold; font-size: 16px; margin-bottom: 5px;">
                        ${formattedPrice}
                    </div>
                    <div class="popup-location" style="font-size: 12px; color: #666; margin-bottom: 8px;">
                        <i class="fas fa-map-marker-alt" style="margin-right: 5px; color: #4299e1;"></i>
                        ${address}
                    </div>
                    <div class="popup-details" style="display: flex; flex-wrap: wrap; gap: 8px; font-size: 12px; color: #666; margin-bottom: 8px;">
                        <span class="badge bg-primary" style="font-size: 10px; padding: 3px 6px;">${typeName}</span>
                        ${property.area ? `<span><i class="fas fa-ruler-combined"></i> ${property.area}m²</span>` : ''}
                        ${property.bedroom ? `<span><i class="fas fa-bed"></i> ${property.bedroom} PN</span>` : ''}
                        ${property.bathroom ? `<span><i class="fas fa-bath"></i> ${property.bathroom} WC</span>` : ''}
                    </div>
                    ${coordinateInfo}
                </div>
                <div class="popup-footer" style="padding: 10px; border-top: 1px solid #dee2e6; display: flex; justify-content: space-between; align-items: center;">
                    <div style="font-size: 11px; color: #6c757d;">
                        <i class="far fa-clock"></i> ${formattedDate}
                    </div>
                    <div class="popup-actions" style="display: flex; gap: 5px;">
                        <button class="btn btn-sm btn-outline-primary" 
                                onclick="propertyModule.showPropertyDetail(${property.id})"
                                style="padding: 3px 8px; font-size: 11px;">
                            <i class="fas fa-info-circle"></i>
                        </button>
                        <button class="btn btn-sm btn-primary" 
                                onclick="propertyModule.showContactModal(${property.id})"
                                style="padding: 3px 8px; font-size: 11px;">
                            <i class="fas fa-phone-alt"></i> Liên hệ
                        </button>
                    </div>
                </div>
            </div>
        `;
    }

    async handleMarkerClick(property) {
        if (!this.map) return;

        // Center map on marker
        this.map.setView([property.lat, property.lng], 15);

        // Show accuracy circle if coordinates are estimated
        if (property.coordinateSource &&
            (property.coordinateSource.includes('fallback') ||
                property.coordinateSource.includes('random') ||
                property.coordinateSource.includes('district'))) {

            // Remove previous accuracy circle
            if (this.accuracyCircle) {
                this.map.removeLayer(this.accuracyCircle);
            }

            // Add accuracy circle (500m radius)
            this.accuracyCircle = L.circle([property.lat, property.lng], {
                radius: 500,
                color: '#4299e1',
                fillColor: '#4299e1',
                fillOpacity: 0.1,
                weight: 1
            }).addTo(this.map);

            // Remove circle after 5 seconds
            setTimeout(() => {
                if (this.accuracyCircle) {
                    this.map.removeLayer(this.accuracyCircle);
                    this.accuracyCircle = null;
                }
            }, 5000);
        }

        // Highlight corresponding property card
        const card = $(`.property-card[data-id="${property.id}"], .premium-card[data-id="${property.id}"]`);
        if (card.length) {
            // Scroll to card
            $('.sidebar').animate({
                scrollTop: card.offset().top - $('.sidebar').offset().top + $('.sidebar').scrollTop() - 100
            }, 500);

            // Add highlight effect
            card.addClass('highlight');
            setTimeout(() => card.removeClass('highlight'), 3000);
        }

        // Trigger custom event
        $(document).trigger('property:selected', [property]);
    }

    async geocodeAndAddMarker(address, district, city, title = 'Vị trí mới') {
        try {
            Utils.showToast('Đang lấy tọa độ từ địa chỉ...', 'info');

            const coords = await Utils.geocodeAddress(address, district, city);

            if (coords) {
                // Add marker
                const marker = this.addCustomMarker(coords.lat, coords.lng, {
                    title: title,
                    color: '#10b981',
                    icon: 'fa-map-marker',
                    popup: `<strong>${title}</strong><br>${coords.display_name}`
                });

                // Center map
                this.map.setView([coords.lat, coords.lng], 15);

                Utils.showToast(`Đã xác định vị trí: ${coords.display_name}`, 'success');

                return marker;
            } else {
                Utils.showToast('Không thể xác định vị trí từ địa chỉ này', 'warning');
            }

        } catch (error) {
            console.error('Geocode and add marker error:', error);
            Utils.showToast('Lỗi khi lấy tọa độ', 'error');
        }

        return null;
    }
}

// Khởi tạo khi DOM ready
$(document).ready(function() {
    window.mapModule = new MapModule();
});