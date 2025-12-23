<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <%@include file="../admin/layout/head.jsp"%>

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
                  <h5 class="card-title text-center pb-0 fs-4">Đăng nhập tài khoản </h5>
                </div>
                <form class="row g-3 needs-validation" novalidate>
                  <div class="col-12">
                    <label for="email" class="form-label">Email</label>
                    <div class="input-group has-validation">
                      <span class="input-group-text" id="inputGroupPrepend">@</span>
                      <input type="email" name="email" class="form-control" id="email" required>
                      <div class="invalid-feedback">Vui lòng nhập email của bạn</div>
                    </div>
                  </div>
                  <div class="col-12">
                    <label for="password" class="form-label">Mật khẩu</label>
                    <input type="password" name="password" class="form-control" id="password" required>
                    <div class="invalid-feedback">Vui lòng nhập mật khẩu của bạn</div>
                  </div>
                  <div class="col-12">
                    <div class="form-check">
                      <input class="form-check-input" type="checkbox" name="remember" value="true" id="rememberMe">
                      <label class="form-check-label" for="rememberMe">Nhớ mật khẩu</label>
                    </div>
                  </div>
                  <div class="col-12">
                    <button class="btn btn-primary w-100 btn-login" type="submit">Đăng nhập</button>
                  </div>
                  <div class="col-12">
                    <p class="small mb-0">Don't have account? <a href="/auth/register">Tạo tài khoản</a></p>
                  </div>
                </form>
              </div>
            </div>
            <div class="credits">
              Designed by <a href="https://bootstrapmade.com/">BootstrapMade</a>
            </div>
          </div>
        </div>
      </div>
    </section>
  </div>

  <div class="toast-container position-fixed top-0 end-0 p-3" style="z-index: 1055;">
    <div id="toastMessage" class="toast align-items-center text-white" role="alert" aria-live="assertive" aria-atomic="true" data-bs-autohide="true" data-bs-delay="3000">
      <div class="d-flex">
        <div class="toast-body p-3"></div>
        <button type="button" class="btn-close btn-close-white me-2 m-auto" data-bs-dismiss="toast" aria-label="Close"></button>
      </div>
    </div>
  </div>
</main>
<a href="#" class="back-to-top d-flex align-items-center justify-content-center"><i class="bi bi-arrow-up-short"></i></a>
<%@include file="../admin/layout/script.jsp"%>
</body>
<script>
  $(document).ready(function () {

    function showToast(message, type='info'){
      const toast = $('#toastMessage')
      const toastBody = toast.find('.toast-body')

      toast.removeClass('bg-success bg-danger bg-warning bg-info')

      switch(type){
        case 'success':
          toast.addClass('bg-success')
          break;
        case 'error':
          toast.addClass('bg-danger');
          break;
        case 'warning':
          toast.addClass('bg-warning');
          break;
        default:
          toast.addClass('bg-info');
      }

      toastBody.text(message);
      toast.toast({ delay: 3000 });
      toast.toast('show');
    }

    $('.btn-login').click(function (event) {
      event.preventDefault();

      const email = $('#email').val().trim();
      const password = $('#password').val().trim();
      const loginEndpoint = '/api/auth/log-in';

      if (!email || !password) {
        showToast('Vui lòng nhập email và mật khẩu!', 'warning');
        return;
      }

      const loginData = {
        email: email,
        password: password
      };

      $.ajax({
        url: loginEndpoint,
        type: 'POST',
        contentType: 'application/json',
        data: JSON.stringify(loginData),
        success: function (apiResponse) {
          const result = apiResponse.result

          if (apiResponse.result && apiResponse.result.token) {
            const accessToken = result.token;
            const userRoles = apiResponse.result.roles || [];


            localStorage.setItem('accessToken', apiResponse.result.token);
            localStorage.setItem('userRoles', JSON.stringify(userRoles));
            localStorage.setItem('user', JSON.stringify(result.user));
            localStorage.setItem('userId', result.userId);
            showToast('Đăng nhập thành công!', 'success');

           setTimeout(() =>{
             if (userRoles.includes('ADMIN')) {
               window.location.href = '/admin/index';
             } else if (userRoles.includes('CUSTOMER')) {
               window.location.href = '/customer/index';
             } else if (userRoles.includes('SUPERADMIN')) {
               window.location.href = '/superadmin/index';
             } else {
               window.location.href = '/default/dashboard';
             }
           }, 1500)
          } else {
            showToast('Phản hồi không hợp lệ từ máy chủ.', 'error');
          }
        },
        error: function (jqXHR) {
          console.error('Lỗi đăng nhập:', jqXHR.responseJSON);
          const errorMessage = jqXHR.responseJSON?.message ||
                  'Tài khoản, mật khẩu không chính xác hoặc tài khoản đã bị khóa!';
          showToast('Đăng nhập thất bại: ' + errorMessage, 'error');
        }
      });
    });
  });
</script>

</html>