// auth.module.js
class AuthModule {
    constructor() {
        this.currentUser = null;
        this.userRoles = [];
        this.isInitialized = false;
        this.init();
    }

    async init() {
        await this.restoreSession();
        this.bindEvents();
        this.isInitialized = true;
    }

    /* ================== EVENT ================== */
    bindEvents() {
        $(document).ready(() => {
            $('#btn-login').on('click', () => this.showAuthModal('login'));
            $('#btn-logout').on('click', () => this.logout());

            $('.auth-tab').on('click', (e) => {
                this.switchAuthTab($(e.currentTarget).data('tab'));
            });

            $('#login-form').on('submit', (e) => this.handleLogin(e));
            $('#register-form').on('submit', (e) => this.handleRegister(e));

            $('.toggle-password').on('click', function () {
                const input = $(this).closest('.input-group').find('input');
                const type = input.attr('type') === 'password' ? 'text' : 'password';
                input.attr('type', type);
                $(this).find('i').toggleClass('fa-eye fa-eye-slash');
            });
        });
    }

    /* ================== SESSION ================== */
    async restoreSession() {
        const token = this.getToken();
        const userStr = localStorage.getItem('user');

        if (!token || !userStr) {
            this.clearAuth();
            this.updateUI();
            return;
        }

        try {
            const res = await fetch(`${CONFIG.API_BASE_URL}/auth/valid-token`, {
                method: 'POST',
                headers: {
                    'Content-Type': 'application/json',
                    'Authorization': `Bearer ${token}`
                },
                body: JSON.stringify({ token })
            });

            const data = await res.json();

            if (!data.result || !data.result.valid) {
                this.clearAuth();
                this.updateUI();
                return;
            }

            this.currentUser = JSON.parse(userStr);
            this.userRoles = JSON.parse(localStorage.getItem('userRoles') || '[]');
            this.updateUI();

        } catch (error) {
            console.error('Restore session failed:', error);
            this.clearAuth();
            this.updateUI();
        }
    }

    /* ================== LOGIN ================== */
    async handleLogin(e) {
        e.preventDefault();

        const email = $('#login-email').val().trim();
        const password = $('#login-password').val().trim();

        if (!Utils.validateEmail(email)) {
            return Utils.showToast('Email không hợp lệ', 'warning');
        }

        if (password.length < 6) {
            return Utils.showToast('Mật khẩu tối thiểu 6 ký tự', 'warning');
        }

        const submitBtn = $('#btn-login-submit');
        const originalText = submitBtn.html();

        try {
            submitBtn.prop('disabled', true)
                .html('<span class="spinner-border spinner-border-sm me-2"></span>Đang đăng nhập...');

            const res = await fetch(`${CONFIG.API_BASE_URL}/auth/log-in`, {
                method: 'POST',
                headers: { 'Content-Type': 'application/json' },
                body: JSON.stringify({ email, password })
            });

            const data = await res.json();

            if (!res.ok || !data.result?.token) {
                throw new Error(data.message || 'Đăng nhập thất bại');
            }

            this.storeAuthData(data.result);
            this.currentUser = data.result.user;
            this.userRoles = data.result.roles || [];

            Utils.showToast('Đăng nhập thành công!', 'success');
            $('#authModal').modal('hide');
            this.updateUI();

            setTimeout(() => this.redirectBasedOnRole(), 800);

        } catch (err) {
            console.error(err);
            Utils.showToast(err.message, 'error');
        } finally {
            submitBtn.prop('disabled', false).html(originalText);
        }
    }

    /* ================== REGISTER ================== */
    async handleRegister(e) {
        e.preventDefault();

        const formData = {
            name: $('#register-name').val().trim(),
            email: $('#register-email').val().trim(),
            phone: $('#register-phone').val().trim(),
            password: $('#register-password').val().trim(),
            confirmPassword: $('#register-confirm-password').val().trim()
        };

        const validation = this.validateRegisterForm(formData);
        if (!validation.isValid) {
            return Utils.showToast(validation.message, 'warning');
        }

        const submitBtn = $('#btn-register-submit');
        const originalText = submitBtn.html();

        try {
            submitBtn.prop('disabled', true)
                .html('<span class="spinner-border spinner-border-sm me-2"></span>Đang xử lý...');

            const res = await fetch(`${CONFIG.API_BASE_URL}/users/register`, {
                method: 'POST',
                headers: { 'Content-Type': 'application/json' },
                body: JSON.stringify({
                    name: formData.name,
                    email: formData.email,
                    phone: formData.phone,
                    password: formData.password,
                    role: 'CUSTOMER'
                })
            });

            const data = await res.json();

            if (data.code !== 1000) {
                throw new Error(data.message || 'Đăng ký thất bại');
            }

            Utils.showToast('Đăng ký thành công! Vui lòng đăng nhập', 'success');
            this.switchAuthTab('login');
            $('#register-form')[0].reset();

        } catch (err) {
            console.error(err);
            Utils.showToast(err.message, 'error');
        } finally {
            submitBtn.prop('disabled', false).html(originalText);
        }
    }

    /* ================== LOGOUT ================== */
    logout() {
        Swal.fire({
            title: 'Đăng xuất?',
            icon: 'question',
            showCancelButton: true,
            confirmButtonText: 'Đăng xuất'
        }).then((result) => {
            if (result.isConfirmed) {
                this.clearAuth();
                this.updateUI();
                window.location.href = '/customer/index';
            }
        });
    }

    /* ================== UI ================== */
    updateUI() {
        if (this.currentUser) {
            $('#auth-buttons').hide();
            $('#user-menu').show();
            $('#user-name').text(this.currentUser.name || 'Người dùng');
            this.updateNavigation();
        } else {
            $('#auth-buttons').show();
            $('#user-menu').hide();
            this.resetNavigation();
        }
    }

    updateNavigation() {
        $('#nav-my-container').show();
        $('#nav-admin-container').toggle(
            this.userRoles.includes('ADMIN') || this.userRoles.includes('SUPERADMIN')
        );
    }

    resetNavigation() {
        $('#nav-my-container, #nav-admin-container').hide();
    }

    /* ================== HELPER ================== */
    storeAuthData(auth) {
        localStorage.setItem('accessToken', auth.token);
        localStorage.setItem('user', JSON.stringify(auth.user));
        localStorage.setItem('userRoles', JSON.stringify(auth.roles || []));
        localStorage.setItem('loginTime', new Date().toISOString());
    }

    clearAuth() {
        localStorage.clear();
        this.currentUser = null;
        this.userRoles = [];
    }

    getToken() {
        return localStorage.getItem('accessToken');
    }

    showAuthModal(tab) {
        this.switchAuthTab(tab);
        $('#authModal').modal('show');
    }

    switchAuthTab(tab) {
        $('.auth-tab').removeClass('active');
        $(`.auth-tab[data-tab="${tab}"]`).addClass('active');
        $('.auth-form').removeClass('active');
        $(`#${tab}-form`).addClass('active');
    }

    redirectBasedOnRole() {
        if (this.userRoles.includes('SUPERADMIN')) location.href = '/superadmin/dashboard';
        else if (this.userRoles.includes('ADMIN')) location.href = '/admin/dashboard';
        else if (this.userRoles.includes('CUSTOMER')) location.href = '/customer/index';
        else location.href = '/';
    }

    validateRegisterForm(data) {
        if (!data.name || !data.email || !data.phone || !data.password || !data.confirmPassword)
            return { isValid: false, message: 'Vui lòng điền đầy đủ thông tin' };

        if (!Utils.validateEmail(data.email))
            return { isValid: false, message: 'Email không hợp lệ' };

        if (!Utils.validatePhone(data.phone))
            return { isValid: false, message: 'Số điện thoại không hợp lệ' };

        if (data.password.length < 6)
            return { isValid: false, message: 'Mật khẩu tối thiểu 6 ký tự' };

        if (data.password !== data.confirmPassword)
            return { isValid: false, message: 'Mật khẩu xác nhận không khớp' };

        return { isValid: true };
    }
}

window.authModule = new AuthModule();
