<%--
  Created by IntelliJ IDEA.
  User: DINH PHUONG
  Date: 10/15/2025
  Time: 11:03 AM
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!-- ======= Header ======= -->
<header id="header" class="header fixed-top d-flex align-items-center">
  <div class="d-flex align-items-center justify-content-between">
    <a href="/superadmin/index" class="logo d-flex align-items-center">
      <img src="assets/img/logo.png" alt="" />
      <span class="d-none d-lg-block">NiceAdmin</span>
    </a>
    <i class="bi bi-list toggle-sidebar-btn"></i>
  </div>
  <!-- End Logo -->

  <div class="search-bar">
    <form
            class="search-form d-flex align-items-center"
            method="POST"
            action="#"
    >
      <input
              type="text"
              name="query"
              placeholder="Search"
              title="Enter search keyword"
      />
      <button type="submit" title="Search">
        <i class="bi bi-search"></i>
      </button>
    </form>
  </div>
  <!-- End Search Bar -->

  <nav class="header-nav ms-auto">
    <ul class="d-flex align-items-center">
      <li class="nav-item d-block d-lg-none">
        <a class="nav-link nav-icon search-bar-toggle" href="#">
          <i class="bi bi-search"></i>
        </a>
      </li>
      <!-- End Search Icon-->

      <li class="nav-item dropdown">
        <a class="nav-link nav-icon" href="#" data-bs-toggle="dropdown">
          <i class="bi bi-bell"></i>
          <span class="badge bg-primary badge-number">4</span> </a
        ><!-- End Notification Icon -->

        <ul
                class="dropdown-menu dropdown-menu-end dropdown-menu-arrow notifications"
        >
          <li class="dropdown-header">
            You have 4 new notifications
            <a href="#"
            ><span class="badge rounded-pill bg-primary p-2 ms-2"
            >View all</span
            ></a
            >
          </li>
          <li>
            <hr class="dropdown-divider" />
          </li>

          <li class="notification-item">
            <i class="bi bi-exclamation-circle text-warning"></i>
            <div>
              <h4>Lorem Ipsum</h4>
              <p>Quae dolorem earum veritatis oditseno</p>
              <p>30 min. ago</p>
            </div>
          </li>

          <li>
            <hr class="dropdown-divider" />
          </li>

          <li class="notification-item">
            <i class="bi bi-x-circle text-danger"></i>
            <div>
              <h4>Atque rerum nesciunt</h4>
              <p>Quae dolorem earum veritatis oditseno</p>
              <p>1 hr. ago</p>
            </div>
          </li>

          <li>
            <hr class="dropdown-divider" />
          </li>

          <li class="notification-item">
            <i class="bi bi-check-circle text-success"></i>
            <div>
              <h4>Sit rerum fuga</h4>
              <p>Quae dolorem earum veritatis oditseno</p>
              <p>2 hrs. ago</p>
            </div>
          </li>

          <li>
            <hr class="dropdown-divider" />
          </li>

          <li class="notification-item">
            <i class="bi bi-info-circle text-primary"></i>
            <div>
              <h4>Dicta reprehenderit</h4>
              <p>Quae dolorem earum veritatis oditseno</p>
              <p>4 hrs. ago</p>
            </div>
          </li>

          <li>
            <hr class="dropdown-divider" />
          </li>
          <li class="dropdown-footer">
            <a href="#">Show all notifications</a>
          </li>
        </ul>
        <!-- End Notification Dropdown Items -->
      </li>
      <!-- End Notification Nav -->

      <li class="nav-item dropdown">
        <a class="nav-link nav-icon" href="#" data-bs-toggle="dropdown">
          <i class="bi bi-chat-left-text"></i>
          <span class="badge bg-success badge-number">3</span> </a
        ><!-- End Messages Icon -->

        <ul
                class="dropdown-menu dropdown-menu-end dropdown-menu-arrow messages"
        >
          <li class="dropdown-header">
            You have 3 new messages
            <a href="#"
            ><span class="badge rounded-pill bg-primary p-2 ms-2"
            >View all</span
            ></a
            >
          </li>
          <li>
            <hr class="dropdown-divider" />
          </li>

          <li class="message-item">
            <a href="#">
              <img
                      src="assets/img/messages-1.jpg"
                      alt=""
                      class="rounded-circle"
              />
              <div>
                <h4>Maria Hudson</h4>
                <p>
                  Velit asperiores et ducimus soluta repudiandae labore
                  officia est ut...
                </p>
                <p>4 hrs. ago</p>
              </div>
            </a>
          </li>
          <li>
            <hr class="dropdown-divider" />
          </li>

          <li class="message-item">
            <a href="#">
              <img
                      src="assets/img/messages-2.jpg"
                      alt=""
                      class="rounded-circle"
              />
              <div>
                <h4>Anna Nelson</h4>
                <p>
                  Velit asperiores et ducimus soluta repudiandae labore
                  officia est ut...
                </p>
                <p>6 hrs. ago</p>
              </div>
            </a>
          </li>
          <li>
            <hr class="dropdown-divider" />
          </li>

          <li class="message-item">
            <a href="#">
              <img
                      src="assets/img/messages-3.jpg"
                      alt=""
                      class="rounded-circle"
              />
              <div>
                <h4>David Muldon</h4>
                <p>
                  Velit asperiores et ducimus soluta repudiandae labore
                  officia est ut...
                </p>
                <p>8 hrs. ago</p>
              </div>
            </a>
          </li>
          <li>
            <hr class="dropdown-divider" />
          </li>

          <li class="dropdown-footer">
            <a href="#">Show all messages</a>
          </li>
        </ul>
        <!-- End Messages Dropdown Items -->
      </li>
      <!-- End Messages Nav -->

      <li class="nav-item dropdown pe-3">
        <a
                class="nav-link nav-profile d-flex align-items-center pe-0"
                href="#"
                data-bs-toggle="dropdown"
        >
          <img
                  src="assets/img/profile-img.jpg"
                  alt="Profile"
                  class="rounded-circle"
          />
          <span class="d-none d-md-block dropdown-toggle ps-2"
          >K. Anderson</span
          > </a
        ><!-- End Profile Iamge Icon -->

        <ul
                class="dropdown-menu dropdown-menu-end dropdown-menu-arrow profile"
        >
          <li class="dropdown-header">
            <h6>Kevin Anderson</h6>
            <span>Web Designer</span>
          </li>
          <li>
            <hr class="dropdown-divider" />
          </li>

          <li>
            <a
                    class="dropdown-item d-flex align-items-center"
                    href="/superadmin/users-profile"
            >
              <i class="bi bi-person"></i>
              <span>Thông tin tài khoản</span>
            </a>
          </li>
          <li>
            <hr class="dropdown-divider" />
          </li>

          <li>
            <a
                    class="dropdown-item d-flex align-items-center"
                    href="users-profile.html"
            >
              <i class="bi bi-gear"></i>
              <span>Account Settings</span>
            </a>
          </li>
          <li>
            <hr class="dropdown-divider" />
          </li>

          <li>
            <a
                    class="dropdown-item d-flex align-items-center"
                    href="pages-faq.html"
            >
              <i class="bi bi-question-circle"></i>
              <span>Need Help?</span>
            </a>
          </li>
          <li>
            <hr class="dropdown-divider" />
          </li>

          <li>
            <button type='submit' class="dropdown-item d-flex align-items-center btn-logout">
              <i class="bi bi-box-arrow-right"></i>
              <span>Đăng xuất</span>
            </button>
          </li>
        </ul>
        <!-- End Profile Dropdown Items -->
      </li>
      <!-- End Profile Nav -->
    </ul>
  </nav>
  <!-- End Icons Navigation -->
</header>
<!-- End Header -->

<!-- ======= Sidebar ======= -->
<!-- ======= Sidebar ======= -->
<aside id="sidebar" class="sidebar">
  <ul class="sidebar-nav" id="sidebar-nav">

    <!-- Trang chủ -->
    <li class="nav-item">
      <a class="nav-link" href="/superadmin/index">
        <i class="bi bi-house-door"></i> <span>Trang chủ</span>
      </a>
    </li>

    <!-- Quản lý hệ thống -->
    <li class="nav-item">
      <a
              class="nav-link collapsed"
              data-bs-target="#system-manage-nav"
              data-bs-toggle="collapse"
              href="#"
      >
        <i class="bi bi-collection"></i><span>Quản lý</span>
        <i class="bi bi-chevron-down ms-auto"></i>
      </a>

      <ul
              id="system-manage-nav"
              class="nav-content collapse"
              data-bs-parent="#sidebar-nav"
      >

        <li>
          <a href="/superadmin/tables-data-users">
            <i class="bi bi-person"></i>
            <span>Quản lý người dùng</span>
          </a>
        </li>

        <li>
          <a href="/superadmin/tables-data-admins">
            <i class="bi bi-shield-lock"></i>
            <span>Quản lý tài khoản admin</span>
          </a>
        </li>

        <li>
          <a href="/superadmin/properties">
            <i class="bi bi-building"></i>
            <span>Quản lý bất động sản</span>
          </a>
        </li>

        <li>
          <a href="/superadmin/projects">
            <i class="bi bi-diagram-3"></i>
            <span>Quản lý dự án BĐS</span>
          </a>
        </li>

      </ul>
    </li>

    <!-- Lịch sử hoạt động -->
    <li class="nav-item">
      <a class="nav-link collapsed" href="/superadmin/activity-log">
        <i class="bi bi-clock-history"></i>
        <span>Lịch sử hoạt động</span>
      </a>
    </li>
    <li class="nav-item">
      <a class="nav-link collapsed" href="/superadmin/bin">
        <i class="bi bi-trash"></i>
        <span>Thùng rác</span>
      </a>
    </li>

    <li class="nav-item">
      <a class="nav-link collapsed" href="/superadmin/accept">
        <i class="bi bi-check-circle"></i>
        <span>Phê duyệt</span>
      </a>
    </li>
  </ul>
</aside>
<!-- End Sidebar-->

<!-- End Sidebar-->
<script src="${pageContext.request.contextPath}/superadmin/assets/vendor/jquery/jquery-3.7.1.min.js"></script>
<%@ include file="/WEB-INF/views/superadmin/layout/head.jsp" %>
<script>

  $(document).ready(function () {

    $('.btn-logout').click(function () {

      const check = window.confirm("Bạn có muốn chắc chắn đăng xuất tài khoản không ")
      if(!check) return

      var token = localStorage.getItem('accessToken')

      if(!token){
        alert('Đăng xuất thất bại, Vui lòng đăng nhập')
        return
      }
      $.ajax({
        url:'http://localhost:8080/api/auth/log-out',
        type: 'POST',
        contentType: 'application/json',
        headers: {
          'Authorization': 'Bearer ' + token
        },
        data: JSON.stringify({
          token: token
        }),
        success: function (data) {
          alert('Đăng xuất thành công')
          localStorage.removeItem('accessToken')
          localStorage.removeItem('userRoles')
          window.location.href = 'http://localhost:8080/auth/login'
        },

        error: function (error){
          alert('Lỗi khi đăng xuất ', error)
        }
      })

    })
  })
</script>