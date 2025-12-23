class Utils {
    static formatPrice(price) {
        if (!price && price !== 0) return 'Thỏa thuận';

        if (price >= 1000000000) {
            const billions = price / 1000000000;
            return billions % 1 === 0 ?
                `${billions} tỷ` :
                `${billions.toFixed(1).replace('.0', '')} tỷ`;
        } else if (price >= 1000000) {
            const millions = price / 1000000;
            return millions % 1 === 0 ?
                `${millions} triệu` :
                `${millions.toFixed(1).replace('.0', '')} triệu`;
        } else {
            return price.toLocaleString('vi-VN') + ' đ';
        }
    }

    static formatPriceShort(price) {
        if (!price && price !== 0) return 'TT';

        if (price >= 1000000000) {
            return (price / 1000000000).toFixed(1).replace('.0', '') + 't';
        } else if (price >= 1000000) {
            return (price / 1000000).toFixed(0) + 'm';
        } else {
            return Math.round(price / 1000) + 'k';
        }
    }

    static formatDate(dateString) {
        if (!dateString) return '';

        const date = new Date(dateString);
        const now = new Date();
        const diffMs = now - date;
        const diffSeconds = Math.floor(diffMs / 1000);
        const diffMinutes = Math.floor(diffSeconds / 60);
        const diffHours = Math.floor(diffMinutes / 60);
        const diffDays = Math.floor(diffHours / 24);

        if (diffSeconds < 60) return 'Vừa xong';
        if (diffMinutes < 60) return `${diffMinutes} phút trước`;
        if (diffHours < 24) return `${diffHours} giờ trước`;
        if (diffDays === 1) return 'Hôm qua';
        if (diffDays < 7) return `${diffDays} ngày trước`;
        if (diffDays < 30) return `${Math.floor(diffDays / 7)} tuần trước`;
        if (diffDays < 365) return `${Math.floor(diffDays / 30)} tháng trước`;
        return `${Math.floor(diffDays / 365)} năm trước`;
    }

    static formatDateTime(dateString) {
        if (!dateString) return '';

        const date = new Date(dateString);
        const now = new Date();
        const diffMs = now - date;
        const diffDays = Math.floor(diffMs / (1000 * 60 * 60 * 24));

        if (diffDays === 0) {
            return date.toLocaleTimeString('vi-VN', {
                hour: '2-digit',
                minute: '2-digit'
            });
        } else if (diffDays === 1) {
            return 'Hôm qua ' + date.toLocaleTimeString('vi-VN', {
                hour: '2-digit',
                minute: '2-digit'
            });
        } else if (diffDays < 7) {
            const days = ['Chủ nhật', 'Thứ hai', 'Thứ ba', 'Thứ tư', 'Thứ năm', 'Thứ sáu', 'Thứ bảy'];
            return days[date.getDay()] + ' ' + date.toLocaleTimeString('vi-VN', {
                hour: '2-digit',
                minute: '2-digit'
            });
        } else {
            return date.toLocaleDateString('vi-VN', {
                day: '2-digit',
                month: '2-digit',
                year: 'numeric'
            });
        }
    }

    static formatNumber(number) {
        if (!number && number !== 0) return '';
        return number.toLocaleString('vi-VN');
    }

    static formatArea(area) {
        if (!area && area !== 0) return '';
        return `${this.formatNumber(area)} m²`;
    }

    static getInitials(name) {
        if (!name) return 'U';

        return name.split(' ')
            .map(word => word[0])
            .join('')
            .toUpperCase()
            .substring(0, 2);
    }

    static stringToColor(str) {
        let hash = 0;
        for (let i = 0; i < str.length; i++) {
            hash = str.charCodeAt(i) + ((hash << 5) - hash);
        }

        const hue = Math.abs(hash % 360);
        return `hsl(${hue}, 70%, 50%)`;
    }

    static darkenColor(color, percent) {
        const match = color.match(/hsl\((\d+),\s*([\d.]+)%,\s*([\d.]+)%\)/);
        if (match) {
            const hue = parseInt(match[1]);
            const saturation = parseFloat(match[2]);
            let lightness = parseFloat(match[3]);

            lightness = Math.max(0, lightness - percent);

            return `hsl(${hue}, ${saturation}%, ${lightness}%)`;
        }

        if (color.startsWith('#')) {
            let r = parseInt(color.substr(1, 2), 16);
            let g = parseInt(color.substr(3, 2), 16);
            let b = parseInt(color.substr(5, 2), 16);

            r = Math.floor(r * (100 - percent) / 100);
            g = Math.floor(g * (100 - percent) / 100);
            b = Math.floor(b * (100 - percent) / 100);

            return `#${r.toString(16).padStart(2, '0')}${g.toString(16).padStart(2, '0')}${b.toString(16).padStart(2, '0')}`;
        }

        return color;
    }

    static showToast(message, type = 'info', duration = 3000) {
        const backgroundColor = {
            success: '#10b981',
            error: '#ef4444',
            warning: '#f59e0b',
            info: '#3b82f6'
        }[type] || '#3b82f6';

        if (typeof Toastify === 'undefined') {
            console.log('Toastify not loaded:', message);
            return;
        }

        const toast = Toastify({
            text: message,
            duration: duration,
            gravity: "top",
            position: "right",
            backgroundColor: backgroundColor,
            stopOnFocus: true,
            escapeMarkup: false
        });

        toast.showToast();
    }

    static showLoading(message = 'Đang xử lý...') {
        if (!$('#loading-overlay').length) {
            $('body').append(`
                <div id="loading-overlay" class="loading-overlay">
                    <div class="loading-content">
                        <div class="spinner-border text-primary" role="status">
                            <span class="visually-hidden">Loading...</span>
                        </div>
                        <p class="mt-3">${message}</p>
                    </div>
                </div>
            `);
        } else {
            $('#loading-overlay').show();
        }
    }

    static hideLoading() {
        const $overlay = $('#loading-overlay');
        if ($overlay.length) {
            $overlay.fadeOut(300, function() {
                $(this).remove();
            });
        }
    }

    static confirm(message, title = 'Xác nhận') {
        return new Promise((resolve) => {
            Swal.fire({
                title: title,
                text: message,
                icon: 'question',
                showCancelButton: true,
                confirmButtonColor: '#3085d6',
                cancelButtonColor: '#d33',
                confirmButtonText: 'Đồng ý',
                cancelButtonText: 'Hủy',
                reverseButtons: true
            }).then((result) => {
                resolve(result.isConfirmed);
            });
        });
    }

    static alert(message, title = 'Thông báo', type = 'info') {
        return Swal.fire({
            title: title,
            text: message,
            icon: type,
            confirmButtonText: 'OK'
        });
    }

    static debounce(func, wait) {
        let timeout;
        return function executedFunction(...args) {
            const later = () => {
                clearTimeout(timeout);
                func(...args);
            };
            clearTimeout(timeout);
            timeout = setTimeout(later, wait);
        };
    }

    static throttle(func, limit) {
        let inThrottle;
        return function() {
            const args = arguments;
            const context = this;
            if (!inThrottle) {
                func.apply(context, args);
                inThrottle = true;
                setTimeout(() => inThrottle = false, limit);
            }
        };
    }

    static validateEmail(email) {
        const re = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
        return re.test(email);
    }

    static validatePhone(phone) {
        const re = /^[0-9]{10,11}$/;
        return re.test(phone);
    }

    static validatePassword(password) {
        return password.length >= 6;
    }

    static getQueryParam(name) {
        const urlParams = new URLSearchParams(window.location.search);
        return urlParams.get(name);
    }

    static setQueryParam(name, value) {
        const url = new URL(window.location);
        url.searchParams.set(name, value);
        window.history.pushState({}, '', url);
    }

    static removeQueryParam(name) {
        const url = new URL(window.location);
        url.searchParams.delete(name);
        window.history.pushState({}, '', url);
    }

    static scrollTo(element, offset = 0) {
        const elementPosition = element.getBoundingClientRect().top;
        const offsetPosition = elementPosition + window.pageYOffset - offset;

        window.scrollTo({
            top: offsetPosition,
            behavior: 'smooth'
        });
    }

    static generateId() {
        return 'id_' + Math.random().toString(36).substr(2, 9);
    }

    static getRandomColor() {
        const colors = [
            '#3b82f6', '#10b981', '#f59e0b', '#ef4444', '#8b5cf6',
            '#ec4899', '#14b8a6', '#f97316', '#6366f1', '#84cc16'
        ];
        return colors[Math.floor(Math.random() * colors.length)];
    }

    static sleep(ms) {
        return new Promise(resolve => setTimeout(resolve, ms));
    }

    static isMobile() {
        return /Android|webOS|iPhone|iPad|iPod|BlackBerry|IEMobile|Opera Mini/i.test(navigator.userAgent);
    }

    static getDeviceType() {
        const ua = navigator.userAgent;
        if (/(tablet|ipad|playbook|silk)|(android(?!.*mobi))/i.test(ua)) {
            return 'tablet';
        }
        if (/Mobile|Android|iP(hone|od)|IEMobile|BlackBerry|Kindle|Silk-Accelerated|(hpw|web)OS|Opera M(obi|ini)/.test(ua)) {
            return 'mobile';
        }
        return 'desktop';
    }
    static async geocodeAddress(address, district, city) {
        try {
            // Chuẩn hóa tên thành phố/tỉnh
            const normalizedCity = this.normalizeCityName(city);

            // Kiểm tra nếu thành phố có trong danh sách
            if (!CONFIG.PROVINCES_CITIES[normalizedCity]) {
                console.warn(`City not found in config: ${city}, normalized: ${normalizedCity}`);
                // Fallback to Hà Nội
                return await this.geocodeInProvince(address, district, 'hà nội');
            }

            return await this.geocodeInProvince(address, district, normalizedCity);

        } catch (error) {
            console.error('Geocoding error:', error);
            return await this.fallbackGeocode(address, district, city);
        }
    }

    static normalizeCityName(city) {
        if (!city) return 'hà nội';

        let normalized = city.toLowerCase().trim();

        // Xử lý tên đặc biệt
        const specialCases = {
            'tp.hcm': 'hồ chí minh',
            'tp hcm': 'hồ chí minh',
            'tphcm': 'hồ chí minh',
            'hcm': 'hồ chí minh',
            'sài gòn': 'hồ chí minh',
            'saigon': 'hồ chí minh',
            'hn': 'hà nội',
            'hà nôi': 'hà nội',
            'hànoi': 'hà nội',
            'đn': 'đà nẵng',
            'hải dương': 'hải dương',
            'hưng yên': 'hưng yên',
            'hải phòng': 'hải phòng',
            'quảng ninh': 'quảng ninh',
            'bắc giang': 'bắc giang',
            'bắc ninh': 'bắc ninh',
            'vĩnh phúc': 'vĩnh phúc',
            'phú thọ': 'phú thọ',
            'thái nguyên': 'thái nguyên',
            'lào cai': 'lào cai',
            'yên bái': 'yên bái',
            'sơn la': 'sơn la',
            'điện biên': 'điện biên',
            'hoà bình': 'hoà bình',
            'hà nam': 'hà nam',
            'nam định': 'nam định',
            'thái bình': 'thái bình',
            'ninh bình': 'ninh bình',
            'thanh hóa': 'thanh hóa',
            'nghệ an': 'nghệ an',
            'hà tĩnh': 'hà tĩnh',
            'quảng bình': 'quảng bình',
            'quảng trị': 'quảng trị',
            'thừa thiên huế': 'thừa thiên huế',
            'đà nẵng': 'đà nẵng',
            'quảng nam': 'quảng nam',
            'quảng ngãi': 'quảng ngãi',
            'bình định': 'bình định',
            'phú yên': 'phú yên',
            'khánh hòa': 'khánh hòa',
            'ninh thuận': 'ninh thuận',
            'bình thuận': 'bình thuận',
            'kon tum': 'kon tum',
            'gia lai': 'gia lai',
            'đắk lắk': 'đắk lắk',
            'đắk nông': 'đắk nông',
            'lâm đồng': 'lâm đồng',
            'bình phước': 'bình phước',
            'tây ninh': 'tây ninh',
            'bình dương': 'bình dương',
            'đồng nai': 'đồng nai',
            'bà rịa - vũng tàu': 'bà rịa - vũng tàu',
            'hồ chí minh': 'hồ chí minh',
            'long an': 'long an',
            'tiền giang': 'tiền giang',
            'bến tre': 'bến tre',
            'trà vinh': 'trà vinh',
            'vĩnh long': 'vĩnh long',
            'đồng tháp': 'đồng tháp',
            'an giang': 'an giang',
            'kiên giang': 'kiên giang',
            'cần thơ': 'cần thơ',
            'hậu giang': 'hậu giang',
            'sóc trăng': 'sóc trăng',
            'bạc liêu': 'bạc liêu',
            'cà mau': 'cà mau'
        };

        if (specialCases[normalized]) {
            return specialCases[normalized];
        }

        // Loại bỏ dấu và ký tự đặc biệt
        normalized = normalized
            .normalize('NFD')
            .replace(/[\u0300-\u036f]/g, '')
            .replace(/đ/g, 'd')
            .replace(/[^a-z0-9\s]/g, '')
            .trim();

        // Tìm trong danh sách tỉnh thành
        for (const province in CONFIG.PROVINCES_CITIES) {
            const provinceName = province
                .normalize('NFD')
                .replace(/[\u0300-\u036f]/g, '')
                .replace(/đ/g, 'd');

            if (provinceName.includes(normalized) || normalized.includes(provinceName)) {
                return province;
            }
        }

        return 'hà nội'; // Fallback
    }

    static async geocodeInProvince(address, district, provinceKey) {
        const province = CONFIG.PROVINCES_CITIES[provinceKey];

        if (!province) {
            return await this.fallbackGeocode(address, district, provinceKey);
        }

        // Ưu tiên 1: Nếu có địa chỉ chi tiết, sử dụng API
        if (address && district) {
            const query = `${address}, ${district}, ${provinceKey}, Việt Nam`;
            const apiResult = await this.callGeocodingAPI(query);
            if (apiResult) return apiResult;
        }

        // Ưu tiên 2: Nếu có quận/huyện trong config
        if (district && province.districts) {
            const normalizedDistrict = this.normalizeDistrictName(district);

            for (const distKey in province.districts) {
                if (this.districtMatches(distKey, normalizedDistrict)) {
                    const coords = province.districts[distKey];
                    // Thêm randomness nhỏ
                    const lat = coords[0] + (Math.random() - 0.5) * 0.01;
                    const lng = coords[1] + (Math.random() - 0.5) * 0.01;

                    return {
                        lat: lat,
                        lng: lng,
                        display_name: `${district}, ${provinceKey}`,
                        address_type: 'district_config',
                        province: provinceKey,
                        district: distKey
                    };
                }
            }
        }

        // Ưu tiên 3: Sử dụng tọa độ trung tâm tỉnh
        const center = province.center;
        const lat = center[0] + (Math.random() - 0.5) * 0.05;
        const lng = center[1] + (Math.random() - 0.5) * 0.05;

        return {
            lat: lat,
            lng: lng,
            display_name: provinceKey,
            address_type: 'province_center',
            province: provinceKey
        };
    }

    static normalizeDistrictName(district) {
        if (!district) return '';

        let normalized = district.toLowerCase().trim();

        // Loại bỏ dấu và ký tự đặc biệt
        normalized = normalized
            .normalize('NFD')
            .replace(/[\u0300-\u036f]/g, '')
            .replace(/đ/g, 'd')
            .replace(/[^a-z0-9\s]/g, '')
            .trim();

        return normalized;
    }

    static districtMatches(configDistrict, inputDistrict) {
        const configNormalized = configDistrict
            .normalize('NFD')
            .replace(/[\u0300-\u036f]/g, '')
            .replace(/đ/g, 'd')
            .replace(/[^a-z0-9\s]/g, '');

        return configNormalized.includes(inputDistrict) ||
            inputDistrict.includes(configNormalized) ||
            this.levenshteinDistance(configNormalized, inputDistrict) <= 3;
    }

    static levenshteinDistance(a, b) {
        const matrix = [];

        for (let i = 0; i <= b.length; i++) {
            matrix[i] = [i];
        }

        for (let j = 0; j <= a.length; j++) {
            matrix[0][j] = j;
        }

        for (let i = 1; i <= b.length; i++) {
            for (let j = 1; j <= a.length; j++) {
                if (b.charAt(i - 1) === a.charAt(j - 1)) {
                    matrix[i][j] = matrix[i - 1][j - 1];
                } else {
                    matrix[i][j] = Math.min(
                        matrix[i - 1][j - 1] + 1,
                        matrix[i][j - 1] + 1,
                        matrix[i - 1][j] + 1
                    );
                }
            }
        }

        return matrix[b.length][a.length];
    }

    static async callGeocodingAPI(query) {
        try {
            const url = new URL(CONFIG.GEOCODING_API_URL);
            url.searchParams.append('q', query);
            url.searchParams.append('format', 'json');
            url.searchParams.append('limit', '1');
            url.searchParams.append('countrycodes', 'vn');
            url.searchParams.append('accept-language', 'vi');

            const response = await fetch(url.toString(), {
                headers: {
                    'User-Agent': CONFIG.GEOCODING_USER_AGENT
                }
            });

            if (!response.ok) {
                throw new Error(`Geocoding API error: ${response.status}`);
            }

            const data = await response.json();

            if (data && data.length > 0) {
                return {
                    lat: parseFloat(data[0].lat),
                    lng: parseFloat(data[0].lon),
                    display_name: data[0].display_name,
                    address_type: 'api_exact'
                };
            }

            return null;

        } catch (error) {
            console.error('Geocoding API call error:', error);
            return null;
        }
    }

    static async fallbackGeocode(address, district, city) {
        // Chuẩn hóa tên thành phố
        const normalizedCity = this.normalizeCityName(city);
        const province = CONFIG.PROVINCES_CITIES[normalizedCity];

        if (province) {
            // Sử dụng tọa độ trung tâm tỉnh
            const center = province.center;
            const lat = center[0] + (Math.random() - 0.5) * 0.1;
            const lng = center[1] + (Math.random() - 0.5) * 0.1;

            return {
                lat: lat,
                lng: lng,
                display_name: normalizedCity,
                address_type: 'province_fallback',
                province: normalizedCity
            };
        }

        // Fallback cuối cùng: trung tâm Việt Nam
        return {
            lat: CONFIG.MAP_DEFAULT_CENTER[0] + (Math.random() - 0.5) * 0.5,
            lng: CONFIG.MAP_DEFAULT_CENTER[1] + (Math.random() - 0.5) * 0.5,
            display_name: 'Việt Nam',
            address_type: 'country_fallback'
        };
    }

    static async getCoordinatesForProperty(property) {
        // Kiểm tra nếu đã có tọa độ
        if (property.lat && property.lng) {
            return {
                lat: property.lat,
                lng: property.lng,
                source: 'database'
            };
        }

        // Lấy thông tin địa chỉ
        const address = property.address || '';
        const district = property.district || '';
        const city = property.city || '';
        const province = property.province || city; // Nếu có province thì dùng province

        // Ưu tiên sử dụng province nếu có
        const location = province || city || 'Hà Nội';

        try {
            const result = await this.geocodeAddress(address, district, location);

            if (result) {
                return {
                    lat: result.lat,
                    lng: result.lng,
                    source: result.address_type,
                    province: result.province,
                    district: result.district,
                    display_name: result.display_name
                };
            }

        } catch (error) {
            console.error('Error getting coordinates:', error);
        }

        // Fallback
        return this.getRandomCoordinatesInLocation(location, district);
    }

    static getRandomCoordinatesInLocation(location, district) {
        const normalizedLocation = this.normalizeCityName(location);
        const province = CONFIG.PROVINCES_CITIES[normalizedLocation];

        if (!province) {
            // Random trong Việt Nam
            const lat = CONFIG.MAP_DEFAULT_CENTER[0] + (Math.random() - 0.5) * 3;
            const lng = CONFIG.MAP_DEFAULT_CENTER[1] + (Math.random() - 0.5) * 3;
            return {
                lat: lat,
                lng: lng,
                source: 'vietnam_random'
            };
        }

        // Nếu có district và district có trong config
        if (district && province.districts) {
            const normalizedDistrict = this.normalizeDistrictName(district);

            for (const distKey in province.districts) {
                if (this.districtMatches(distKey, normalizedDistrict)) {
                    const coords = province.districts[distKey];
                    const lat = coords[0] + (Math.random() - 0.5) * 0.02;
                    const lng = coords[1] + (Math.random() - 0.5) * 0.02;

                    return {
                        lat: lat,
                        lng: lng,
                        source: 'district_random',
                        province: normalizedLocation,
                        district: distKey
                    };
                }
            }
        }

        // Sử dụng tọa độ trung tâm tỉnh
        const center = province.center;
        const lat = center[0] + (Math.random() - 0.5) * 0.1;
        const lng = center[1] + (Math.random() - 0.5) * 0.1;

        return {
            lat: lat,
            lng: lng,
            source: 'province_random',
            province: normalizedLocation
        };
    }

    // Hàm lấy danh sách tỉnh thành cho dropdown
    static getProvincesList() {
        const provinces = [];

        for (const provinceKey in CONFIG.PROVINCES_CITIES) {
            // Chuyển đổi từ "hà nội" thành "Hà Nội"
            const displayName = provinceKey.split(' ')
                .map(word => word.charAt(0).toUpperCase() + word.slice(1))
                .join(' ');

            provinces.push({
                id: provinceKey,
                name: displayName,
                center: CONFIG.PROVINCES_CITIES[provinceKey].center
            });
        }

        // Sắp xếp theo tên
        provinces.sort((a, b) => a.name.localeCompare(b.name, 'vi'));

        return provinces;
    }

    // Hàm lấy danh sách quận/huyện theo tỉnh
    static getDistrictsByProvince(provinceKey) {
        const normalizedProvince = this.normalizeCityName(provinceKey);
        const province = CONFIG.PROVINCES_CITIES[normalizedProvince];

        if (!province || !province.districts) {
            return [];
        }

        const districts = [];

        for (const districtKey in province.districts) {
            // Chuyển đổi từ "hoàn kiếm" thành "Hoàn Kiếm"
            const displayName = districtKey.split(' ')
                .map(word => word.charAt(0).toUpperCase() + word.slice(1))
                .join(' ');

            districts.push({
                id: districtKey,
                name: displayName,
                coordinates: province.districts[districtKey]
            });
        }

        // Sắp xếp theo tên
        districts.sort((a, b) => a.name.localeCompare(b.name, 'vi'));

        return districts;
    }

    // Hàm tìm tỉnh thành theo tọa độ
    static findProvinceByCoordinates(lat, lng) {
        let closestProvince = null;
        let minDistance = Infinity;

        for (const provinceKey in CONFIG.PROVINCES_CITIES) {
            const province = CONFIG.PROVINCES_CITIES[provinceKey];
            const distance = this.calculateDistance(
                lat, lng,
                province.center[0], province.center[1]
            );

            if (distance < minDistance) {
                minDistance = distance;
                closestProvince = provinceKey;
            }
        }

        return closestProvince;
    }

    static calculateDistance(lat1, lng1, lat2, lng2) {
        const R = 6371; // Bán kính Trái Đất (km)
        const dLat = this.toRad(lat2 - lat1);
        const dLng = this.toRad(lng2 - lng1);
        const a = Math.sin(dLat/2) * Math.sin(dLat/2) +
            Math.cos(this.toRad(lat1)) * Math.cos(this.toRad(lat2)) *
            Math.sin(dLng/2) * Math.sin(dLng/2);
        const c = 2 * Math.atan2(Math.sqrt(a), Math.sqrt(1-a));
        return R * c;
    }

    static toRad(degrees) {
        return degrees * Math.PI / 180;
    }

    // Hàm định dạng địa chỉ đầy đủ
    static formatFullAddress(property) {
        const parts = [];

        if (property.address) {
            parts.push(property.address.trim());
        }

        if (property.ward) {
            parts.push(property.ward.trim());
        }

        if (property.district) {
            parts.push(property.district.trim());
        }

        if (property.city) {
            parts.push(property.city.trim());
        }

        if (property.province && property.province !== property.city) {
            parts.push(property.province.trim());
        }

        if (parts.length === 0) {
            return 'Địa chỉ đang cập nhật';
        }

        return parts.join(', ');
    }
}

window.Utils = Utils;