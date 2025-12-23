$(document).ready(function () {
    // đăng nhập
    $('.btn-login').click(function (event) {
        event.preventDefault();

        const email = $('#email').val();
        const password = $('#password').val();
        const loginEndpoint = '/api/auth/log-in';

        const loginData = {
            email: email,
            password: password
        };

        $.ajax({
            url: loginEndpoint,
            type: 'POST',
            contentType: 'application/json',
            data: JSON.stringify(loginData),

            success: function(apiResponse) {
                if (apiResponse.result && apiResponse.result.token) {
                    const accessToken = apiResponse.result.token;
                    const userRoles = apiResponse.result.roles || [];
                    localStorage.setItem('accessToken', accessToken);

                    alert('Đăng nhập thành công!');
                    if (userRoles.includes('ADMIN')) {
                        window.location.href = '/admin/index';
                    } else if (userRoles.includes('CUSTOMER')) {
                        window.location.href = '/customer/index';
                    }
                    else if (userRoles.includes('SUPERADMIN')) {
                        window.location.href = '/superadmin/index';
                    }
                    else {
                        window.location.href = '/default/dashboard';
                    }
                } else {
                    alert('Phản hồi không hợp lệ từ máy chủ.');
                }
            },

            error: function(jqXHR, textStatus, errorThrown) {
                console.error('Lỗi đăng nhập:', jqXHR.responseJSON || textStatus);

                let errorMessage = 'Đã xảy ra lỗi không xác định.';
                if (jqXHR.responseJSON && jqXHR.responseJSON.message) {
                    errorMessage = jqXHR.responseJSON.message;
                } else if (errorThrown) {
                    errorMessage = errorThrown;
                }
                alert('Đăng nhập thất bại. ' + errorMessage);
            }
        });
    });
});