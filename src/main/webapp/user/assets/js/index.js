$(document).ready(function () {
  // ========================================================
  // GLOBAL CONFIGURATION
  // ========================================================
  const CONFIG = {
    API_BASE_URL: 'http://localhost:8080/api',
    DEFAULT_IMAGE: 'https://via.placeholder.com/800x600?text=No+Image',
    MAX_IMAGE_SIZE: 5 * 1024 * 1024, // 5MB
    ITEMS_PER_PAGE: 20,
    MAP_DEFAULT_CENTER: [21.0285, 105.8542], // Hà Nội
    MAP_DEFAULT_ZOOM: 12
  };

  // ========================================================
  // API SERVICE MODULE
  // ========================================================
  const ApiService = {
    getHeaders() {
      const headers = {
        'Content-Type': 'application/json'
      };
      const token = localStorage.getItem('accessToken');
      if (token) {
        headers['Authorization'] = `Bearer ${token}`;
      }
      return headers;
    },

    async handleResponse(response) {
      if (!response.ok) {
        const error = await response.text();
        throw new Error(error || `HTTP error! status: ${response.status}`);
      }
      return response.json();
    },

    async get(url) {
      const response = await fetch(`${CONFIG.API_BASE_URL}${url}`, {
        headers: this.getHeaders()
      });
      return this.handleResponse(response);
    },

    async post(url, data) {
      const response = await fetch(`${CONFIG.API_BASE_URL}${url}`, {
        method: 'POST',
        headers: this.getHeaders(),
        body: JSON.stringify(data)
      });
      return this.handleResponse(response);
    },

    async put(url, data) {
      const response = await fetch(`${CONFIG.API_BASE_URL}${url}`, {
        method: 'PUT',
        headers: this.getHeaders(),
        body: JSON.stringify(data)
      });
      return this.handleResponse(response);
    },

    async delete(url) {
      const response = await fetch(`${CONFIG.API_BASE_URL}${url}`, {
        method: 'DELETE',
        headers: this.getHeaders()
      });
      return this.handleResponse(response);
    },

    async uploadFiles(url, formData) {
      const token = localStorage.getItem('accessToken');
      const headers = {};
      if (token) {
        headers['Authorization'] = `Bearer ${token}`;
      }

      const response = await fetch(`${CONFIG.API_BASE_URL}${url}`, {
        method: 'POST',
        headers: headers,
        body: formData
      });
      return this.handleResponse(response);
    }
  };

  // ========================================================
// AUTHENTICATION MODULE (Đã cập nhật)
// ========================================================
  const AuthModule = {
    currentUser: null,
    userRoles: [],

    init() {
      this.checkAuth();
      this.bindEvents();
    },

    bindEvents() {
      $('#btn-login').on('click', () => this.showAuthModal('login'));
      $('#btn-logout').on('click', () => this.logout());
      $('.auth-tab-btn').on('click', function() {
        const tab = $(this).data('tab');
        AuthModule.switchAuthTab(tab);
      });
      $('#login-form').on('submit', (e) => this.handleLogin(e));
      $('#register-form').on('submit', (e) => this.handleRegister(e));
    },

    checkAuth() {
      const accessToken = localStorage.getItem('accessToken');
      const userStr = localStorage.getItem('user');
      const rolesStr = localStorage.getItem('userRoles');

      if (accessToken && userStr) {
        try {
          this.currentUser = JSON.parse(userStr);
          this.userRoles = rolesStr ? JSON.parse(rolesStr) : [];
          this.updateUI();
          return true;
        } catch (e) {
          console.error('Error parsing user data:', e);
          this.logout();
        }
      }
      return false;
    },

    updateUI() {
      if (this.currentUser) {
        $('#auth-buttons').hide();
        $('#user-menu').show();
        $('#user-name').text(this.currentUser.name);
        $('#user-initials').text(this.getInitials(this.currentUser.name));

        const roleText = this.userRoles.includes('ADMIN') ? 'Quản trị viên' :
            this.userRoles.includes('CUSTOMER') ? 'Người dùng' : 'Khách';
        $('#user-role').text(roleText);

        $('#nav-my-container').show();

        if (this.userRoles.includes('ADMIN') || this.userRoles.includes('SUPERADMIN')) {
          $('#nav-admin-container').show();
        } else {
          $('#nav-admin-container').hide();
        }

        const avatar = $('#user-avatar');
        avatar.css('background', `linear-gradient(135deg, ${this.stringToColor(this.currentUser.name)} 0%, ${this.stringToColor(this.currentUser.email)} 100%)`);
      } else {
        $('#auth-buttons').show();
        $('#user-menu').hide();
        $('#nav-my-container').hide();
        $('#nav-admin-container').hide();
      }
    },

    showAuthModal(tab) {
      this.switchAuthTab(tab);
      $('#authModal').modal('show');
    },

    switchAuthTab(tab) {
      $('.auth-tab-btn').removeClass('active');
      $(`.auth-tab-btn[data-tab="${tab}"]`).addClass('active');

      if (tab === 'login') {
        $('#login-form').show();
        $('#register-form').hide();
      } else {
        $('#login-form').hide();
        $('#register-form').show();
      }
    },

    async handleLogin(e) {
      e.preventDefault();

      const email = $('#login-email').val().trim();
      const password = $('#login-password').val().trim();

      if (!email || !password) {
        Utils.showToast('Vui lòng nhập email và mật khẩu!', 'warning');
        return;
      }

      const loginData = {
        email: email,
        password: password
      };

      try {
        // Hiển thị loading
        $('#login-submit-btn').prop('disabled', true)
            .html('<span class="spinner-border spinner-border-sm me-2"></span>Đang đăng nhập...');

        // Gọi API đăng nhập
        const response = await fetch(`${CONFIG.API_BASE_URL}/auth/log-in`, {
          method: 'POST',
          headers: {
            'Content-Type': 'application/json'
          },
          body: JSON.stringify(loginData)
        });

        const apiResponse = await response.json();

        if (apiResponse.result && apiResponse.result.token) {
          const result = apiResponse.result;
          const accessToken = result.token;
          const userRoles = result.roles || [];

          // Lưu thông tin vào localStorage
          localStorage.setItem('accessToken', accessToken);
          localStorage.setItem('userRoles', JSON.stringify(userRoles));
          localStorage.setItem('user', JSON.stringify(result.user));
          localStorage.setItem('userId', result.userId);

          // Cập nhật thông tin user
          this.currentUser = result.user;
          this.userRoles = userRoles;

          // Hiển thị thông báo thành công
          Utils.showToast('Đăng nhập thành công!', 'success');

          // Đóng modal
          $('#authModal').modal('hide');

          // Cập nhật giao diện
          this.updateUI();

          // Chuyển hướng theo role sau 1.5 giây
          setTimeout(() => {
            if (userRoles.includes('ADMIN')) {
              window.location.href = '/admin/index';
            } else if (userRoles.includes('CUSTOMER')) {
              window.location.href = '/customer/index';
            } else if (userRoles.includes('SUPERADMIN')) {
              window.location.href = '/superadmin/index';
            } else {
              window.location.href = '/default/dashboard';
            }
          }, 1500);
        } else {
          throw new Error(apiResponse.message || 'Đăng nhập thất bại');
        }
      } catch (error) {
        console.error('Login error:', error);

        let errorMessage = 'Tài khoản, mật khẩu không chính xác hoặc tài khoản đã bị khóa!';
        if (error.message) {
          errorMessage = error.message;
        }

        Utils.showToast('Đăng nhập thất bại: ' + errorMessage, 'error');
      } finally {
        // Reset nút submit
        $('#login-submit-btn').prop('disabled', false).html('Đăng nhập');
      }
    },

    async handleRegister(e) {
      e.preventDefault();

      // Lấy dữ liệu từ form
      const name = $('#register-name').val().trim();
      const email = $('#register-email').val().trim();
      const phone = $('#register-phone').val().trim();
      const password = $('#register-password').val().trim();
      const confirmPassword = $('#register-confirm-password').val().trim();

      // Kiểm tra validation
      if (!this.validateRegisterForm(name, email, phone, password, confirmPassword)) {
        return;
      }

      const registerData = {
        name: name,
        email: email,
        phone: phone,
        password: password,
        role: 'CUSTOMER'
      };

      try {
        // Hiển thị loading
        $('#register-submit-btn').prop('disabled', true)
            .html('<span class="spinner-border spinner-border-sm me-2"></span>Đang xử lý...');

        // Gọi API đăng ký
        const response = await fetch(`${CONFIG.API_BASE_URL}/users/register`, {
          method: 'POST',
          headers: {
            'Content-Type': 'application/json'
          },
          body: JSON.stringify(registerData)
        });

        const apiResponse = await response.json();

        if (apiResponse.code === 1000) {
          // Hiển thị thông báo thành công bằng SweetAlert2
          Swal.fire({
            icon: 'success',
            title: 'Đăng ký tài khoản thành công',
            text: apiResponse.message || 'Bạn sẽ được chuyển đến trang đăng nhập',
            timer: 2000,
            showConfirmButton: false,
          }).then(() => {
            // Chuyển sang tab đăng nhập
            this.switchAuthTab('login');
            // Reset form đăng ký
            $('#register-form')[0].reset();
          });
        } else {
          throw new Error(apiResponse.message || 'Đăng ký thất bại');
        }
      } catch (error) {
        console.error('Register error:', error);

        let errorMessage = 'Đăng ký thất bại. Vui lòng thử lại!';

        // Xử lý các mã lỗi cụ thể
        if (error.message.includes('1002')) {
          errorMessage = 'Tên đăng nhập hoặc email đã tồn tại!';
        } else if (error.message.includes('1003')) {
          errorMessage = 'Thông tin không hợp lệ. Vui lòng kiểm tra lại!';
        } else if (error.message) {
          errorMessage = error.message;
        }

        Swal.fire({
          icon: 'error',
          title: 'Lỗi!',
          text: errorMessage
        });
      } finally {
        // Reset nút submit
        $('#register-submit-btn').prop('disabled', false).html('Tạo tài khoản');
      }
    },

    validateRegisterForm(name, email, phone, password, confirmPassword) {
      // Kiểm tra các trường bắt buộc
      if (!name) {
        Utils.showToast('Vui lòng nhập họ và tên!', 'warning');
        return false;
      }

      if (!email) {
        Utils.showToast('Vui lòng nhập email!', 'warning');
        return false;
      }

      const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
      if (!emailRegex.test(email)) {
        Utils.showToast('Email không hợp lệ!', 'warning');
        return false;
      }

      if (!phone) {
        Utils.showToast('Vui lòng nhập số điện thoại!', 'warning');
        return false;
      }

      const phoneRegex = /^[0-9]{10}$/;
      if (!phoneRegex.test(phone)) {
        Utils.showToast('Số điện thoại phải có 10 chữ số!', 'warning');
        return false;
      }

      if (!password) {
        Utils.showToast('Vui lòng nhập mật khẩu!', 'warning');
        return false;
      }

      if (password.length < 3) {
        Utils.showToast('Mật khẩu phải có ít nhất 3 ký tự!', 'warning');
        return false;
      }

      if (password !== confirmPassword) {
        Utils.showToast('Mật khẩu xác nhận không khớp!', 'warning');
        return false;
      }

      if (!$('#acceptTerms').is(':checked')) {
        Utils.showToast('Vui lòng đồng ý với điều khoản sử dụng!', 'warning');
        return false;
      }

      return true;
    },

    logout() {
      // Xóa thông tin đăng nhập
      localStorage.removeItem('accessToken');
      localStorage.removeItem('user');
      localStorage.removeItem('userId');
      localStorage.removeItem('userRoles');

      // Reset thông tin user
      this.currentUser = null;
      this.userRoles = [];

      // Cập nhật giao diện
      this.updateUI();

      // Hiển thị thông báo
      Utils.showToast('Đã đăng xuất', 'success');

      // Chuyển về trang chủ hoặc trang tất cả bất động sản
      setTimeout(() => {
        window.location.href = '/';
      }, 1000);
    },

    getInitials(name) {
      if (!name) return 'U';
      return name.split(' ')
          .map(word => word[0])
          .join('')
          .toUpperCase()
          .substring(0, 2);
    },

    stringToColor(str) {
      let hash = 0;
      for (let i = 0; i < str.length; i++) {
        hash = str.charCodeAt(i) + ((hash << 5) - hash);
      }

      const colors = [
        '#2563eb', '#3b82f6', '#1d4ed8',
        '#f97316', '#fb923c', '#ea580c',
        '#10b981', '#34d399', '#059669',
        '#8b5cf6', '#a78bfa', '#7c3aed',
        '#ec4899', '#f472b6', '#db2777'
      ];

      return colors[Math.abs(hash) % colors.length];
    }
  };

  // ========================================================
  // PROPERTY MODULE
  // ========================================================
  const PropertyModule = {
    allProperties: [],
    filteredProperties: [],
    currentView: 'all',
    propertyTypes: [],
    currentPage: 1,
    itemsPerPage: CONFIG.ITEMS_PER_PAGE,

    init() {
      this.bindEvents();
      this.loadPropertyTypes();
      this.loadProperties();
    },

    bindEvents() {
      // Navigation
      $('#nav-all').on('click', (e) => {
        e.preventDefault();
        this.switchView('all');
      });

      $('#nav-my-properties').on('click', (e) => {
        e.preventDefault();
        this.switchView('my-properties');
      });

      $('#home-link').on('click', (e) => {
        e.preventDefault();
        this.switchView('all');
      });

      // Filter events
      $(document).on('click', '.filter-option', function() {
        const filterType = $(this).data('filter');
        const value = $(this).val();

        if (value === 'all') {
          $(this).siblings().removeClass('active');
        } else {
          $(this).siblings('[value="all"]').removeClass('active');
        }

        $(this).toggleClass('active');
        PropertyModule.applyFilters();
      });

      $('#priceRange, #district-search').on('change', () => this.applyFilters());
      $('#district-search').on('input', () => this.applyFilters());
      $('.btn-apply-filters').on('click', () => this.applyFilters());
      $('.btn-clear-filters').on('click', () => this.clearFilters());

      // Property card events
      $(document).on('click', '.property-card', function() {
        const id = $(this).data('id');
        const lat = $(this).data('lat');
        const lng = $(this).data('lng');

        if (lat && lng) {
          MapModule.map.setView([lat, lng], 15);
        }
      });

      $(document).on('click', '.btn-contact', function(e) {
        e.stopPropagation();
        const id = $(this).closest('.property-card').data('id');
        PropertyModule.showContactModal(id);
      });

      // Contact modal
      $('#btn-send-message').on('click', () => this.sendContactMessage());

      // Map controls
      $('#btn-geolocation').on('click', () => MapModule.geolocate());
      $('#btn-fullscreen').on('click', () => MapModule.toggleFullscreen());
      $('#btn-refresh-data').on('click', () => this.reloadCurrentView());
    },

    switchView(view) {
      this.currentView = view;
      $('.nav-link').removeClass('active');

      if (view === 'all') {
        $('#nav-all').addClass('active');
        $('#page-title').text('Bất động sản tại Hà Nội');
        this.loadProperties();
      } else if (view === 'my-properties') {
        $('#nav-my-properties').addClass('active');
        this.loadUserProperties();
      }
    },

    async loadProperties() {
      try {
        Utils.showLoading();

        const response = await ApiService.get('/properties/getAllProperties');

        this.allProperties = response.result || response || [];
        this.filteredProperties = [...this.allProperties];

        this.updateStatistics(this.allProperties);
        this.renderProperties();
        MapModule.updateMarkers(this.filteredProperties);
      } catch (error) {
        console.error('Load properties error:', error);
        Utils.showToast('Lỗi tải dữ liệu bất động sản', 'error');
      } finally {
        Utils.hideLoading();
      }
    },

    async loadUserProperties() {
      if (!AuthModule.currentUser) {
        Utils.showToast('Vui lòng đăng nhập để xem tin đăng của bạn', 'warning');
        $('#btn-login').click();
        return;
      }

      try {
        Utils.showLoading();

        const response = await ApiService.get('/properties/user/my-properties');

        if (response.code === 1000) {
          this.allProperties = response.result || [];
          this.filteredProperties = [...this.allProperties];
          this.currentView = 'my-properties';

          $('#page-title').text('Tin đăng của tôi');
          this.updateStatistics(this.allProperties);
          this.renderProperties();
          MapModule.updateMarkers(this.filteredProperties);
        }
      } catch (error) {
        console.error('Load user properties error:', error);
        Utils.showToast('Lỗi tải tin đăng của bạn', 'error');
      } finally {
        Utils.hideLoading();
      }
    },

    async loadPropertyTypes() {
      try {
        const response = await ApiService.get('/property-types/getAll');

        if (response.code === 1000) {
          this.propertyTypes = response.result || [];
          this.renderPropertyTypeFilters();
        }
      } catch (error) {
        console.error('Load property types error:', error);
        // Fallback types
        this.propertyTypes = [
          { id: 1, name: "Chung cư" },
          { id: 2, name: "Nhà riêng" },
          { id: 3, name: "Biệt thự" },
          { id: 4, name: "Đất nền" }
        ];
        this.renderPropertyTypeFilters();
      }
    },

    renderPropertyTypeFilters() {
      let optionsHtml = '<button class="filter-option active" data-filter="type" value="all">Tất cả</button>';

      this.propertyTypes.forEach(type => {
        optionsHtml += `<button class="filter-option" data-filter="type" value="${type.id}">${type.name}</button>`;
      });

      $('#property-type-options').html(optionsHtml);
    },

    renderProperties() {
      if (this.filteredProperties.length === 0) {
        $('#propertyList').html(`
                    <div class="text-center py-5">
                        <i class="fas fa-search fa-3x text-muted mb-3"></i>
                        <h5 class="text-muted">Không tìm thấy bất động sản nào</h5>
                        <p class="text-muted">Thử thay đổi bộ lọc tìm kiếm</p>
                    </div>
                `);
        return;
      }

      const listHtml = this.filteredProperties.map(prop => {
        const isPending = prop.approvalStatus && prop.approvalStatus.name === 'pending';
        const isActive = prop.approvalStatus && prop.approvalStatus.name === 'active';
        const isRejected = prop.approvalStatus && prop.approvalStatus.name === 'rejected';
        const isPaused = prop.approvalStatus && prop.approvalStatus.name === 'paused';
        const isOwnedByCurrentUser = AuthModule.currentUser && prop.user && prop.user.id === AuthModule.currentUser.id;

        const formattedPrice = Utils.formatPrice(prop.price);
        const postedDate = Utils.formatDate(prop.createdDate);
        const typeName = prop.type ? prop.type.name : 'Không xác định';
        const imageUrl = prop.imageUrls && prop.imageUrls.length > 0 ? prop.imageUrls[0] : CONFIG.DEFAULT_IMAGE;

        return `
                    <div class="property-card" data-id="${prop.id}" data-lat="${prop.lat || 21.0285}" data-lng="${prop.lng || 105.8542}">
                        <div class="property-image-container">
                            <img src="${imageUrl}" class="property-image" alt="${prop.title}" loading="lazy">
                            <div class="property-badges">
                                ${isPending ? '<span class="badge badge-pending">CHỜ DUYỆT</span>' : ''}
                                ${isActive ? '<span class="badge badge-active">ĐANG HIỂN THỊ</span>' : ''}
                                ${isRejected ? '<span class="badge badge-rejected">TỪ CHỐI</span>' : ''}
                                ${isPaused ? '<span class="badge badge-warning">TẠM DỪNG</span>' : ''}
                                <span class="badge badge-type">${typeName}</span>
                            </div>
                            <div class="property-price">${formattedPrice}</div>
                        </div>
                        <div class="property-content">
                            <h3 class="property-title">${prop.title}</h3>
                            <div class="property-location">
                                <i class="fas fa-map-marker-alt"></i>
                                ${prop.district ? prop.district + ', ' : ''}${prop.city || 'Hà Nội'}
                            </div>
                            <div class="property-features">
                                ${prop.room ? '<span><i class="fas fa-bed"></i> ' + prop.room + ' PN</span>' : ''}
                                ${prop.bathroom ? '<span><i class="fas fa-bath"></i> ' + prop.bathroom + ' WC</span>' : ''}
                                <span><i class="fas fa-expand-arrows-alt"></i> ${prop.area || 0}m²</span>
                                ${prop.floorCount ? '<span><i class="fas fa-building"></i> ' + prop.floorCount + ' tầng</span>' : ''}
                            </div>
                            <div class="property-footer">
                                <span class="property-posted">Đăng ${postedDate}</span>
                                ${isOwnedByCurrentUser && this.currentView === 'my-properties' ?
            `<div class="property-actions">
                                        <button class="btn btn-sm btn-outline-primary btn-edit-property" data-id="${prop.id}">
                                            <i class="fas fa-edit"></i>
                                        </button>
                                        <button class="btn btn-sm btn-outline-danger btn-delete-property" data-id="${prop.id}">
                                            <i class="fas fa-trash"></i>
                                        </button>
                                    </div>` :
            `<button class="btn-contact">
                                        <i class="fas fa-phone-alt"></i> Liên hệ
                                    </button>`
        }
                            </div>
                        </div>
                    </div>
                `;
      }).join('');

      $('#propertyList').html(listHtml);
      $('#resultCount').text(this.filteredProperties.length);
      $('#totalCount').text(this.allProperties.length);

      // Bind edit/delete events
      $('.btn-edit-property').on('click', function(e) {
        e.stopPropagation();
        const id = $(this).data('id');
        PropertyModule.editProperty(id);
      });

      $('.btn-delete-property').on('click', function(e) {
        e.stopPropagation();
        const id = $(this).data('id');
        PropertyModule.deleteProperty(id);
      });
    },

    updateStatistics(properties) {
      const total = properties.length;
      const active = properties.filter(p => p.approvalStatus && p.approvalStatus.name === 'active').length;
      const pending = properties.filter(p => p.approvalStatus && p.approvalStatus.name === 'pending').length;

      $('#total-properties').text(total);
      $('#active-properties').text(active);
      $('#pending-properties').text(pending);
    },

    applyFilters() {
      const type = $('.filter-option.active[data-filter="type"]').val();
      const priceRange = $('#priceRange').val();
      const districtSearch = $('#district-search').val().toLowerCase();

      this.filteredProperties = this.allProperties.filter(prop => {
        // Filter by type
        if (type !== 'all' && prop.type && prop.type.id != type) {
          return false;
        }

        // Filter by price range
        if (priceRange !== 'all' && prop.price) {
          const price = prop.price;
          if (priceRange === '0-2' && price >= 2000000000) return false;
          if (priceRange === '2-5' && (price < 2000000000 || price >= 5000000000)) return false;
          if (priceRange === '5-10' && (price < 5000000000 || price >= 10000000000)) return false;
          if (priceRange === '10-20' && (price < 10000000000 || price >= 20000000000)) return false;
          if (priceRange === '20+' && price < 20000000000) return false;
        }

        // Filter by district
        if (districtSearch && prop.district) {
          if (!prop.district.toLowerCase().includes(districtSearch)) {
            return false;
          }
        }

        return true;
      });

      this.renderProperties();
      MapModule.updateMarkers(this.filteredProperties);
    },

    clearFilters() {
      $('.filter-option').removeClass('active');
      $('.filter-option[value="all"]').addClass('active');
      $('#priceRange').val('all');
      $('#district-search').val('');

      this.filteredProperties = [...this.allProperties];
      this.renderProperties();
      MapModule.updateMarkers(this.filteredProperties);
      Utils.showToast('Đã xóa tất cả bộ lọc', 'success');
    },

    showContactModal(propertyId) {
      if (!AuthModule.currentUser) {
        Utils.showToast('Vui lòng đăng nhập để liên hệ', 'warning');
        $('#btn-login').click();
        return;
      }

      const property = this.allProperties.find(p => p.id === propertyId);
      if (!property) return;

      $('#contact-property-title').text(property.title);
      $('#contact-name').text(property.contactName || property.user?.name || 'Chưa có thông tin');
      $('#contact-phone').text(property.contactPhone || property.user?.phone || 'Chưa có thông tin');
      $('#contact-email').text(property.contactEmail || property.user?.email || 'Chưa có thông tin');
      $('#contact-message').val(`Xin chào, tôi quan tâm đến bất động sản "${property.title}"`);

      $('#contactModal').modal('show');
    },

    sendContactMessage() {
      const message = $('#contact-message').val().trim();
      if (!message) {
        Utils.showToast('Vui lòng nhập tin nhắn', 'warning');
        return;
      }

      // TODO: Implement send message API
      setTimeout(() => {
        $('#contactModal').modal('hide');
        Utils.showToast('Đã gửi tin nhắn thành công! Chúng tôi sẽ liên hệ lại sớm.', 'success');
      }, 1000);
    },

    async deleteProperty(propertyId) {
      if (!confirm('Bạn có chắc chắn muốn xóa bất động sản này?')) return;

      try {
        await ApiService.delete(`/properties/user/my-properties/${propertyId}`);
        Utils.showToast('Đã xóa bất động sản thành công', 'success');
        this.reloadCurrentView();
      } catch (error) {
        console.error('Delete property error:', error);
        Utils.showToast('Lỗi xóa bất động sản', 'error');
      }
    },

    editProperty(propertyId) {
      // TODO: Implement edit property modal
      Utils.showToast('Chức năng đang phát triển', 'info');
    },

    reloadCurrentView() {
      if (this.currentView === 'all') {
        this.loadProperties();
      } else if (this.currentView === 'my-properties') {
        this.loadUserProperties();
      }
    }
  };

  // ========================================================
  // MAP MODULE
  // ========================================================
  const MapModule = {
    map: null,
    markerCluster: null,

    init() {
      this.initMap();
    },

    initMap() {
      this.map = L.map('map', {
        zoomControl: false
      }).setView(CONFIG.MAP_DEFAULT_CENTER, CONFIG.MAP_DEFAULT_ZOOM);

      L.tileLayer('https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png', {
        attribution: '© OpenStreetMap contributors',
        maxZoom: 19
      }).addTo(this.map);

      L.control.zoom({ position: 'topleft' }).addTo(this.map);

      this.markerCluster = L.markerClusterGroup({
        spiderfyOnMaxZoom: true,
        showCoverageOnHover: false,
        zoomToBoundsOnClick: true,
        maxClusterRadius: 80
      });

      this.map.addLayer(this.markerCluster);
    },

    updateMarkers(properties) {
      this.markerCluster.clearLayers();

      properties.forEach(prop => {
        const lat = prop.lat || (21.0285 + (Math.random() - 0.5) * 0.1);
        const lng = prop.lng || (105.8542 + (Math.random() - 0.5) * 0.1);

        const isActive = prop.approvalStatus && prop.approvalStatus.name === 'active';
        const isPending = prop.approvalStatus && prop.approvalStatus.name === 'pending';

        let markerColor = '#2563eb';
        if (isPending) markerColor = '#f59e0b';
        if (!isActive && !isPending) markerColor = '#94a3b8';

        const customIcon = L.divIcon({
          html: `<div class="custom-marker" style="background-color: ${markerColor}">
                             <span>${Utils.formatPriceShort(prop.price)}</span>
                           </div>`,
          iconSize: [80, 40],
          iconAnchor: [40, 40],
          className: 'custom-marker-container'
        });

        const marker = L.marker([lat, lng], { icon: customIcon });

        const imageUrl = prop.imageUrls && prop.imageUrls.length > 0 ? prop.imageUrls[0] : CONFIG.DEFAULT_IMAGE;

        marker.bindPopup(`
                    <div style="min-width: 250px;">
                        <img src="${imageUrl}" style="width:100%;height:150px;object-fit:cover;border-radius:8px;margin-bottom:10px;">
                        <div style="font-weight:700;margin-bottom:5px;color:#1e293b;">${prop.title}</div>
                        <div style="color:#64748b;font-size:0.9rem;margin-bottom:8px;">
                            <i class="fas fa-map-marker-alt"></i> ${prop.district ? prop.district + ', ' : ''}${prop.city || 'Hà Nội'}
                        </div>
                        <div style="color:#f97316;font-weight:800;font-size:1.1rem;">${Utils.formatPrice(prop.price)}</div>
                        <div style="display:flex;gap:15px;margin-top:10px;font-size:0.9rem;">
                            ${prop.room ? '<span><i class="fas fa-bed"></i> ' + prop.room + ' PN</span>' : ''}
                            ${prop.area ? '<span><i class="fas fa-expand-arrows-alt"></i> ' + prop.area + 'm²</span>' : ''}
                        </div>
                        <button onclick="PropertyModule.showContactModal(${prop.id})"
                                style="background:#f97316;color:white;border:none;padding:8px 15px;border-radius:6px;margin-top:10px;cursor:pointer;width:100%;">
                            <i class="fas fa-phone-alt"></i> Liên hệ ngay
                        </button>
                    </div>
                `);

        marker.on('click', function() {
          MapModule.map.setView([lat, lng], 15);

          const card = $(`.property-card[data-id="${prop.id}"]`);
          if (card.length) {
            $('.sidebar').animate({
              scrollTop: card.offset().top - $('.sidebar').offset().top + $('.sidebar').scrollTop() - 20
            }, 500);

            card.addClass('highlight');
            setTimeout(() => card.removeClass('highlight'), 1500);
          }
        });

        this.markerCluster.addLayer(marker);
      });
    },

    geolocate() {
      if (navigator.geolocation) {
        navigator.geolocation.getCurrentPosition((position) => {
          const lat = position.coords.latitude;
          const lng = position.coords.longitude;
          this.map.setView([lat, lng], 14);
          Utils.showToast('Đã định vị vị trí của bạn', 'success');
        });
      } else {
        Utils.showToast('Trình duyệt không hỗ trợ định vị', 'error');
      }
    },

    toggleFullscreen() {
      const mapContainer = $('.map-container')[0];

      if (!document.fullscreenElement) {
        if (mapContainer.requestFullscreen) {
          mapContainer.requestFullscreen();
        }
        $('#btn-fullscreen').html('<i class="fas fa-compress"></i>');
      } else {
        if (document.exitFullscreen) {
          document.exitFullscreen();
        }
        $('#btn-fullscreen').html('<i class="fas fa-expand"></i>');
      }
    }
  };

  // ========================================================
  // UTILITY MODULE
  // ========================================================
  const Utils = {
    formatPrice(price) {
      if (!price) return 'Thỏa thuận';

      if (price >= 1000000000) {
        return (price / 1000000000).toFixed(1).replace('.0', '') + ' tỷ';
      } else if (price >= 1000000) {
        return (price / 1000000).toFixed(0) + ' triệu';
      } else {
        return price.toLocaleString() + ' đ';
      }
    },

    formatPriceShort(price) {
      if (!price) return 'TT';

      if (price >= 1000000000) {
        return (price / 1000000000).toFixed(1).replace('.0', '') + 't';
      } else if (price >= 1000000) {
        return (price / 1000000).toFixed(0) + 'm';
      } else {
        return price.toLocaleString();
      }
    },

    formatDate(dateString) {
      if (!dateString) return 'không rõ';

      const date = new Date(dateString);
      const now = new Date();
      const diffMs = now - date;
      const diffDays = Math.floor(diffMs / (1000 * 60 * 60 * 24));

      if (diffDays === 0) return 'hôm nay';
      if (diffDays === 1) return 'hôm qua';
      if (diffDays < 7) return `${diffDays} ngày trước`;
      if (diffDays < 30) return `${Math.floor(diffDays / 7)} tuần trước`;
      if (diffDays < 365) return `${Math.floor(diffDays / 30)} tháng trước`;
      return `${Math.floor(diffDays / 365)} năm trước`;
    },

    showToast(message, type = 'info') {
      const toast = Toastify({
        text: message,
        duration: 3000,
        gravity: "top",
        position: "right",
        backgroundColor: type === 'success' ? '#10b981' :
            type === 'error' ? '#ef4444' :
                type === 'warning' ? '#f59e0b' : '#3b82f6',
        stopOnFocus: true
      });

      toast.showToast();
    },

    showLoading() {
      $('#propertyList').html(`
                <div class="spinner-container">
                    <div class="spinner"></div>
                </div>
            `);
    },

    hideLoading() {
      // Loading will be hidden when renderProperties is called
    }
  };

  // ========================================================
  // INITIALIZE ALL MODULES
  // ========================================================
  AuthModule.init();
  PropertyModule.init();
  MapModule.init();

  // Handle fullscreen change
  document.addEventListener('fullscreenchange', function() {
    if (!document.fullscreenElement) {
      $('#btn-fullscreen').html('<i class="fas fa-expand"></i>');
    }
  });

  // Welcome message
  setTimeout(() => {
    if (AuthModule.currentUser) {
      Utils.showToast(`Chào mừng trở lại, ${AuthModule.currentUser.name}!`, 'success');
    }
  }, 1500);
});