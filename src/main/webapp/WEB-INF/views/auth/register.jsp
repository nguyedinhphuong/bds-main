<%--
  Created by IntelliJ IDEA.
  User: DINH PHUONG
  Date: 10/15/2025
  Time: 2:19 PM
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">

<head>
    <%@include file="../admin/layout/head.jsp" %>

    <!-- =======================================================
    * Template Name: NiceAdmin
    * Template URL: https://bootstrapmade.com/nice-admin-bootstrap-admin-html-template/
    * Updated: Apr 20 2024 with Bootstrap v5.3.3
    * Author: BootstrapMade.com
    * License: https://bootstrapmade.com/license/
    ======================================================== -->
</head>

<body>

<main>
    <div class="container">
        <section class="section register min-vh-100 d-flex flex-column align-items-center justify-content-center py-4">
            <div class="container">
                <div class="row justify-content-center">
                    <div class="col-lg-4 col-md-6 d-flex flex-column align-items-center justify-content-center">



                        <div class="card mb-3">
                            <div class="card-body">
                                <div class="pt-4 pb-2">
                                    <h5 class="card-title text-center pb-0 fs-4">Đăng ký tài khoản</h5>
                                </div>

                                <form id="registerForm" class="row g-3 needs-validation" novalidate>
                                    <div class="col-12">
                                        <label for="name" class="form-label">Họ và tên</label>
                                        <input type="text" name="name" class="form-control" id="name" required>
                                        <div class="invalid-feedback">Vui lòng nhập họ và tên của bạn!</div>
                                    </div>

                                    <div class="col-12">
                                        <label for="email" class="form-label">Email</label>
                                        <div class="input-group has-validation">
                                            <span class="input-group-text">@</span>
                                            <input type="email" name="email" class="form-control" id="email" required>
                                            <div class="invalid-feedback">Vui lòng nhập email hợp lệ!</div>
                                        </div>
                                    </div>

                                    <div class="col-12">
                                        <label for="phone" class="form-label">Điện thoại</label>
                                        <input type="tel" name="phone" class="form-control" id="phone" required
                                               pattern="[0-9]{10}">
                                        <div class="invalid-feedback">Vui lòng nhập số điện thoại hợp lệ (10 số)!</div>
                                    </div>

                                    <div class="col-12">
                                        <label for="password" class="form-label">Mật khẩu</label>
                                        <input type="password" name="password" class="form-control" id="password"
                                               required minlength="3">
                                        <div class="invalid-feedback">Mật khẩu phải có ít nhất 3 ký tự!</div>
                                    </div>

                                    <div class="col-12">
                                        <div class="form-check">
                                            <input class="form-check-input" name="terms" type="checkbox" value=""
                                                   id="acceptTerms" required>
                                            <label class="form-check-label" for="acceptTerms">
                                                Tôi đồng ý với <a href="#">điều khoản sử dụng</a>
                                            </label>
                                            <div class="invalid-feedback">Bạn phải đồng ý với điều khoản sử dụng.</div>
                                        </div>
                                    </div>

                                    <div class="col-12">
                                        <button class="btn btn-primary w-100" type="submit" id="btnRegister">
                                            Tạo tài khoản
                                        </button>
                                    </div>

                                    <div class="col-12">
                                        <p class="small mb-0">Đã có tài khoản? <a href="/auth/login">Đăng nhập</a></p>
                                    </div>
                                </form>

                            </div>
                        </div>


                    </div>
                </div>
            </div>
        </section>
    </div>
</main>

<a href="#" class="back-to-top d-flex align-items-center justify-content-center">
    <i class="bi bi-arrow-up-short"></i>
</a>

<a href="#" class="back-to-top d-flex align-items-center justify-content-center"><i
        class="bi bi-arrow-up-short"></i></a>

<%@ include file="../admin/layout/script.jsp" %>

</body>
<script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
<script>
    $(document).ready(function () {

        $('#registerForm').on('submit', function (e) {
            e.preventDefault();

            if (!this.checkValidity()) {
                e.stopPropagation()
                $(this).addClass('was-validated')
                return;
            }

            const registerData = {

                name: $('#name').val().trim(),
                email: $('#email').val().trim(),
                phone: $('#phone').val().trim(),
                password: $('#password').val().trim(),
                role: 'CUSTOMER'
            }

            $('#btnRegister').prop('disabled', true).html('<span class="spinner-border spinner-border-sm me-2"></span>Đang xử lý')

            console.log("Register data:", registerData);
            $.ajax({
                url: '/api/users/register',
                type: 'POST',
                contentType: 'application/json',
                data: JSON.stringify(registerData),
                success: function (response) {
                    if (response.code === 1000) {
                        Swal.fire({
                            icon: 'success',
                            title: 'Đăng ký tài khoản thành công',
                            text: response.message || ' Bạn sẽ được chuyển đến trang đăng nhập',
                            timer: 2000,
                            showConfirmButton: false,
                        }).then(() => {
                            window.location.href = "/auth/login"
                        })
                    } else {
                        Swal.fire({
                            icon: 'error',
                            title: 'Lỗi!',
                            text: response.message || 'Đăng ký thất bại. Vui lòng thử lại!'
                        });
                        $('#btnRegister').prop('disabled', false).html('Tạo tài khoản');
                    }
                    console.log("Register success response:", response);
                },
                error: function (xhr) {
                    let errorMessage = 'Đăng ký thất bại. Vui lòng thử lại!';

                    if (xhr.responseJSON) {
                        if (xhr.responseJSON.message) {
                            errorMessage = xhr.responseJSON.message;
                        }
                        // Xử lý các mã lỗi cụ thể
                        if (xhr.responseJSON.code === 1002) {
                            errorMessage = 'Tên đăng nhập hoặc email đã tồn tại!';
                        } else if (xhr.responseJSON.code === 1003) {
                            errorMessage = 'Thông tin không hợp lệ. Vui lòng kiểm tra lại!';
                        }
                    } else if (xhr.status === 400) {
                        errorMessage = 'Thông tin không hợp lệ. Vui lòng kiểm tra lại!';
                    } else if (xhr.status === 409) {
                        errorMessage = 'Email hoặc tên đăng nhập đã tồn tại!';
                    }

                    Swal.fire({
                        icon: 'error',
                        title: 'Lỗi!',
                        text: errorMessage
                    });

                    // Enable lại nút submit
                    $('#btnRegister').prop('disabled', false).html('Tạo tài khoản');
                }
            })
        })
        $('#email').on('blur', function () {
            const email = $(this).val()
            const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/
            if (email && !emailRegex.test(email)) {
                $(this).addClass('is-invalid')
            } else {
                $(this).removeClass('is-invalid')
            }
        })
        $('#phone').on('input',function(){
            this.value = this.value.replace(/[^0-9]]/g,'')
        })
    })

</script>
</html>