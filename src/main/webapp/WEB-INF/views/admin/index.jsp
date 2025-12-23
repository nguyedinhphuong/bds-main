<%@ page contentType="text/html;charset=UTF-8" language="java" %>


<!DOCTYPE html>
<html lang="en">
<head>
    <title>Dashboard - NiceAdmin Bootstrap Template</title>
    <%@ include file ="layout/head.jsp"%>
    <!-- =======================================================
  * Template Name: NiceAdmin
  * Template URL: https://bootstrapmade.com/nice-admin-bootstrap-admin-html-template/
  * Updated: Apr 20 2024 with Bootstrap v5.3.3
  * Author: BootstrapMade.com
  * License: https://bootstrapmade.com/license/
  ======================================================== -->
</head>

<body>

<%@ include file="layout/header.jsp" %>

<main id="main" class="main">
    <div class="pagetitle">
        <h1>Trang chủ</h1>
        <nav>
            <ol class="breadcrumb">
                <li class="breadcrumb-item"><a href="admin/index">Trang chủ</a></li>
                <li class="breadcrumb-item active">Bảng điều khiển</li>
            </ol>
        </nav>
    </div>
    <!-- End Page Title -->

    <section class="section dashboard">
        <div class="row">
            <!-- Left side columns -->
            <div class="col-lg-8">
                <div class="row">
                    <!-- Tổng số người dùng -->
                    <div class="col-xxl-4 col-md-6">
                        <div class="card info-card users-card">
                            <div class="filter">
                                <a class="icon" href="#" data-bs-toggle="dropdown"
                                ><i class="bi bi-three-dots"></i
                                ></a>
                                <ul
                                        class="dropdown-menu dropdown-menu-end dropdown-menu-arrow"
                                >
                                    <li class="dropdown-header text-start"><h6>Lọc</h6></li>
                                    <li><a class="dropdown-item" href="#">Hôm nay</a></li>
                                    <li><a class="dropdown-item" href="#">Tháng này</a></li>
                                    <li><a class="dropdown-item" href="#">Năm nay</a></li>
                                </ul>
                            </div>

                            <div class="card-body">
                                <h5 class="card-title">
                                    Người dùng <span>| Hôm nay</span>
                                </h5>
                                <div class="d-flex align-items-center">
                                    <div
                                            class="card-icon rounded-circle d-flex align-items-center justify-content-center"
                                            style="
                          width: 60px;
                          height: 60px;
                          background: radial-gradient(
                            circle at center,
                            rgba(13, 110, 253, 0.25),
                            rgba(13, 110, 253, 0.05)
                          );
                          color: #0d6efd;
                        "
                                    >
                                        <i class="bi bi-person"></i>
                                    </div>
                                    <div class="ps-3">
                                        <h6>145</h6>
                                        <span class="text-success small pt-1 fw-bold">12%</span>
                                        <span class="text-muted small pt-2 ps-1">tăng</span>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                    <!-- End Users Card -->

                    <!-- Tổng số bất động sản -->
                    <div class="col-xxl-4 col-md-6">
                        <div class="card info-card properties-card">
                            <div class="filter">
                                <a class="icon" href="#" data-bs-toggle="dropdown"
                                ><i class="bi bi-three-dots"></i
                                ></a>
                                <ul
                                        class="dropdown-menu dropdown-menu-end dropdown-menu-arrow"
                                >
                                    <li class="dropdown-header text-start"><h6>Lọc</h6></li>
                                    <li><a class="dropdown-item" href="#">Hôm nay</a></li>
                                    <li><a class="dropdown-item" href="#">Tháng này</a></li>
                                    <li><a class="dropdown-item" href="#">Năm nay</a></li>
                                </ul>
                            </div>

                            <div class="card-body">
                                <h5 class="card-title">
                                    Bất động sản <span>| Tháng này</span>
                                </h5>
                                <div class="d-flex align-items-center">
                                    <div
                                            class="card-icon rounded-circle d-flex align-items-center justify-content-center"
                                            style="
                          width: 60px;
                          height: 60px;
                          background: radial-gradient(
                            circle at center,
                            rgba(13, 110, 253, 0.25),
                            rgba(13, 110, 253, 0.05)
                          );
                          color: #aecf1c;
                        "
                                    >
                                        <i class="bi bi-house-door"></i>
                                    </div>
                                    <div class="ps-3">
                                        <h6>320</h6>
                                        <span class="text-success small pt-1 fw-bold">8%</span>
                                        <span class="text-muted small pt-2 ps-1">tăng</span>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                    <!-- End Properties Card -->

                    <!-- Tổng số giao dịch -->
                    <div class="col-xxl-4 col-md-6">
                        <div class="card info-card transactions-card">
                            <div class="filter">
                                <a class="icon" href="#" data-bs-toggle="dropdown"
                                ><i class="bi bi-three-dots"></i
                                ></a>
                                <ul
                                        class="dropdown-menu dropdown-menu-end dropdown-menu-arrow"
                                >
                                    <li class="dropdown-header text-start"><h6>Lọc</h6></li>
                                    <li><a class="dropdown-item" href="#">Hôm nay</a></li>
                                    <li><a class="dropdown-item" href="#">Tháng này</a></li>
                                    <li><a class="dropdown-item" href="#">Năm nay</a></li>
                                </ul>
                            </div>

                            <div class="card-body">
                                <h5 class="card-title">Giao dịch <span>| Năm nay</span></h5>
                                <div class="d-flex align-items-center">
                                    <div
                                            class="card-icon rounded-circle d-flex align-items-center justify-content-center"
                                            style="
                          width: 60px;
                          height: 60px;
                          background: radial-gradient(
                            circle at center,
                            rgba(13, 110, 253, 0.25),
                            rgba(13, 110, 253, 0.05)
                          );
                          color: #0d6efd;
                        "
                                    >
                                        <i class="bi bi-receipt"></i>
                                    </div>
                                    <div class="ps-3">
                                        <h6>1,244</h6>
                                        <span class="text-danger small pt-1 fw-bold">5%</span>
                                        <span class="text-muted small pt-2 ps-1">giảm</span>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                    <!-- End Transactions Card -->

                    <!-- Tổng số dự án -->
                    <div class="col-xxl-4 col-md-6">
                        <div class="card info-card projects-card">
                            <div class="filter">
                                <a class="icon" href="#" data-bs-toggle="dropdown"
                                ><i class="bi bi-three-dots"></i
                                ></a>
                                <ul
                                        class="dropdown-menu dropdown-menu-end dropdown-menu-arrow"
                                >
                                    <li class="dropdown-header text-start"><h6>Lọc</h6></li>
                                    <li><a class="dropdown-item" href="#">Hôm nay</a></li>
                                    <li><a class="dropdown-item" href="#">Tháng này</a></li>
                                    <li><a class="dropdown-item" href="#">Năm nay</a></li>
                                </ul>
                            </div>

                            <div class="card-body">
                                <h5 class="card-title">Dự án <span>| Năm nay</span></h5>
                                <div class="d-flex align-items-center">
                                    <div
                                            class="card-icon rounded-circle d-flex align-items-center justify-content-center"
                                            style="
                          width: 60px;
                          height: 60px;
                          background: radial-gradient(
                            circle at center,
                            rgba(13, 110, 253, 0.25),
                            rgba(13, 110, 253, 0.05)
                          );
                          color: #0d6efd;
                        "
                                    >
                                        <i class="bi bi-building"></i>
                                    </div>
                                    <div class="ps-3">
                                        <h6>58</h6>
                                        <span class="text-success small pt-1 fw-bold">10%</span>
                                        <span class="text-muted small pt-2 ps-1">tăng</span>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                    <!-- End Projects Card -->

                    <!-- Đánh giá (Review) -->
                    <div class="col-xxl-4 col-md-6">
                        <div class="card info-card reviews-card">
                            <div class="filter">
                                <a class="icon" href="#" data-bs-toggle="dropdown"
                                ><i class="bi bi-three-dots"></i
                                ></a>
                                <ul
                                        class="dropdown-menu dropdown-menu-end dropdown-menu-arrow"
                                >
                                    <li class="dropdown-header text-start"><h6>Lọc</h6></li>
                                    <li><a class="dropdown-item" href="#">Hôm nay</a></li>
                                    <li><a class="dropdown-item" href="#">Tháng này</a></li>
                                    <li><a class="dropdown-item" href="#">Năm nay</a></li>
                                </ul>
                            </div>

                            <div class="card-body">
                                <h5 class="card-title">
                                    Đánh giá <span>| Tháng này</span>
                                </h5>
                                <div class="d-flex align-items-center">
                                    <div
                                            class="card-icon rounded-circle d-flex align-items-center justify-content-center"
                                            style="
                          width: 60px;
                          height: 60px;
                          background: radial-gradient(
                            circle at center,
                            rgba(13, 110, 253, 0.25),
                            rgba(13, 110, 253, 0.05)
                          );
                          color: #0d6efd;
                        "
                                    >
                                        <i class="bi bi-star"></i>
                                    </div>
                                    <div class="ps-3">
                                        <h6>230</h6>
                                        <span class="text-success small pt-1 fw-bold">15%</span>
                                        <span class="text-muted small pt-2 ps-1">tăng</span>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                    <!-- End Reviews Card -->

                    <!-- Doanh thu (Revenue) -->
                    <div class="col-xxl-4 col-md-6">
                        <div class="card info-card revenue-card">
                            <div class="filter">
                                <a class="icon" href="#" data-bs-toggle="dropdown"
                                ><i class="bi bi-three-dots"></i
                                ></a>
                                <ul
                                        class="dropdown-menu dropdown-menu-end dropdown-menu-arrow"
                                >
                                    <li class="dropdown-header text-start"><h6>Lọc</h6></li>
                                    <li><a class="dropdown-item" href="#">Hôm nay</a></li>
                                    <li><a class="dropdown-item" href="#">Tháng này</a></li>
                                    <li><a class="dropdown-item" href="#">Năm nay</a></li>
                                </ul>
                            </div>

                            <div class="card-body">
                                <h5 class="card-title">Doanh thu <span>| Năm nay</span></h5>
                                <div class="d-flex align-items-center">
                                    <div
                                            class="card-icon rounded-circle d-flex align-items-center justify-content-center"
                                    >
                                        <i class="bi bi-currency-dollar"></i>
                                    </div>
                                    <div class="ps-3">
                                        <h6>$125,400</h6>
                                        <span class="text-success small pt-1 fw-bold">18%</span>
                                        <span class="text-muted small pt-2 ps-1">tăng</span>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                    <!-- End Revenue Card -->

                    <!-- ========================================================= -->
                    <!-- Reports -->
                    <div class="col-12">
                        <div class="card shadow-lg border-0 rounded-3">
                            <div class="card-body">
                                <div
                                        class="d-flex justify-content-between align-items-center mb-3"
                                >
                                    <h5 class="card-title fw-bold mb-0">
                                        Biểu đồ giao dịch
                                        <small class="text-muted">(ít nhất 12 tháng)</small>
                                    </h5>

                                </div>

                                <div id="transactionChart"></div>

                                <div class="row mt-4 text-center">
                                    <div class="col-md-4">
                                        <h6>Tổng tiền</h6>
                                        <h4 class="text-success fw-bold">450B VNĐ</h4>
                                    </div>
                                    <div class="col-md-4">
                                        <h6>Trung bình / tháng</h6>
                                        <h4 class="text-primary fw-bold">37.5B VNĐ</h4>
                                    </div>
                                    <div class="col-md-4">
                                        <h6>Tăng</h6>
                                        <h4 class="text-success fw-bold">+18%</h4>
                                    </div>
                                </div>
                            </div>
                        </div>
                        <script>
                            document.addEventListener("DOMContentLoaded", () => {
                                new ApexCharts(
                                    document.querySelector("#transactionChart"),
                                    {
                                        series: [
                                            {
                                                name: "Transaction Value (Billion VND)",
                                                data: [
                                                    15, 22, 30, 25, 35, 40, 42, 50, 45, 52, 55, 60,
                                                ],
                                            },
                                        ],
                                        chart: {
                                            type: "area",
                                            height: 350,
                                            toolbar: {show: false},
                                        },
                                        colors: ["#4e73df"],
                                        fill: {
                                            type: "gradient",
                                            gradient: {
                                                shadeIntensity: 1,
                                                opacityFrom: 0.3,
                                                opacityTo: 0.4,
                                                stops: [0, 90, 100],
                                            },
                                        },
                                        dataLabels: {enabled: false},
                                        stroke: {curve: "smooth", width: 2},
                                        xaxis: {
                                            categories: [
                                                "Nov '24",
                                                "Dec '24",
                                                "Jan '25",
                                                "Feb '25",
                                                "Mar '25",
                                                "Apr '25",
                                                "May '25",
                                                "Jun '25",
                                                "Jul '25",
                                                "Aug '25",
                                                "Sep '25",
                                                "Oct '25",
                                            ],
                                        },
                                        tooltip: {y: {formatter: (val) => val + "B VNĐ"}},
                                    }
                                ).render();
                            });
                        </script>
                    </div>
                    <!-- End Reports -->


                    <!-- Top Bat Dong san-->
                    <div class="col-12">
                        <div class="card top-bds overflow-auto">
                            <div class="filter">
                                <a class="icon" href="#" data-bs-toggle="dropdown"
                                ><i class="bi bi-three-dots"></i
                                ></a>
                                <ul
                                        class="dropdown-menu dropdown-menu-end dropdown-menu-arrow"
                                >
                                    <li class="dropdown-header text-start">
                                        <h6>Filter</h6>
                                    </li>

                                    <li><a class="dropdown-item" href="#">Ngày</a></li>
                                    <li><a class="dropdown-item" href="#">Tháng</a></li>
                                    <li><a class="dropdown-item" href="#">Năm</a></li>
                                </ul>
                            </div>

                            <div class="card-body pb-0">
                                <h5 class="card-title">Top Bất động sản<span>| Hôm nay</span></h5>

                                <table class="table table-borderless">
                                    <thead>
                                    <tr>
                                        <th scope="col">Mã bất động sản</th>
                                        <th scope="col">Ảnh</th>
                                        <th scope="col">Loại bất động sản</th>
                                        <th scope="col">Giá</th>
                                        <th scope="col">Lượt yêu thích</th>
                                    </tr>
                                    </thead>
                                    <tbody>
                                    <tr>
                                        <td>#1123</td>
                                        <th scope="row">
                                            <a href="#"
                                            ><img src="assets/img/product-1.jpg" alt=""
                                            /></a>
                                        </th>
                                        <td>
                                            <a href="#" class="text-primary fw-bold"
                                            >Ut inventore ipsa voluptas nulla</a
                                            >
                                        </td>
                                        <td class="fw-bold">$64000</td>
                                        <td class="fw-bold">124</td>
                                    </tr>


                                    </tbody>
                                </table>
                            </div>
                        </div>
                    </div>
                    <!-- End Top Selling -->
                </div>
            </div>
            <!-- End Left side columns -->

            <!-- Right side columns -->
            <div class="col-lg-4">
                <!-- Hoạt động gần đây-->
                <div class="card">
                    <div class="filter">
                        <a class="icon" href="#" data-bs-toggle="dropdown"
                        ><i class="bi bi-three-dots"></i
                        ></a>
                        <ul class="dropdown-menu dropdown-menu-end dropdown-menu-arrow">
                            <li class="dropdown-header text-start">
                                <h6>Lọc</h6>
                            </li>

                            <li><a class="dropdown-item" href="#">Theo ngày</a></li>
                            <li><a class="dropdown-item" href="#">Theo tháng</a></li>
                            <li><a class="dropdown-item" href="#">This Year</a></li>
                        </ul>
                    </div>

                    <div class="card-body">
                        <h5 class="card-title">Hoạt động gần đây <span>| Today</span></h5>

                        <div class="activity">
                            <div class="activity-item d-flex">
                                <div class="activite-label">32 min</div>
                                <i
                                        class="bi bi-circle-fill activity-badge text-success align-self-start"
                                ></i>
                                <div class="activity-content">
                                    Quia quae rerum
                                    <a href="#" class="fw-bold text-dark"
                                    >explicabo officiis</a
                                    >
                                    beatae
                                </div>
                            </div>
                            <!-- End activity item-->

                            <div class="activity-item d-flex">
                                <div class="activite-label">56 min</div>
                                <i
                                        class="bi bi-circle-fill activity-badge text-danger align-self-start"
                                ></i>
                                <div class="activity-content">
                                    Voluptatem blanditiis blanditiis eveniet
                                </div>
                            </div>
                            <!-- End activity item-->

                            <!-- End activity item-->
                        </div>
                    </div>
                </div>
                <!-- End Recent Activity -->


                <!-- News & Updates Traffic -->
                <div class="card">
                    <div class="filter">
                        <a class="icon" href="#" data-bs-toggle="dropdown"
                        ><i class="bi bi-three-dots"></i
                        ></a>
                        <ul class="dropdown-menu dropdown-menu-end dropdown-menu-arrow">
                            <li class="dropdown-header text-start">
                                <h6>Filter</h6>
                            </li>

                            <li><a class="dropdown-item" href="#">Today</a></li>
                            <li><a class="dropdown-item" href="#">This Month</a></li>
                            <li><a class="dropdown-item" href="#">This Year</a></li>
                        </ul>
                    </div>

                    <div class="card-body pb-0">
                        <h5 class="card-title">
                            Tin tức mới <span>| Hôm nay</span>
                        </h5>

                        <div class="news">
                            <div class="post-item clearfix">
                                <img src="assets/img/news-1.jpg" alt=""/>
                                <h4><a href="#">Nihil blanditiis at in nihil autem</a></h4>
                                <p>
                                    Sit recusandae non aspernatur laboriosam. Quia enim
                                    eligendi sed ut harum...
                                </p>
                            </div>
                        </div>
                        <!-- End sidebar recent posts-->
                    </div>
                </div>
                <!-- End News & Updates -->
            </div>
            <!-- End Right side columns -->
        </div>
    </section>
</main>
<!-- End #main -->

<!-- ======= Footer ======= -->
<%@ include file ="layout/footer.jsp"%>
<!-- End Footer -->

<a
        href="#"
        class="back-to-top d-flex align-items-center justify-content-center"
><i class="bi bi-arrow-up-short"></i
></a>

<%@ include file ="layout/script.jsp"%>

<script>

    const token = localStorage.getItem("accessToken")
    if(!token){
        window.location.href = "/auth/login.jsp";
    }
</script>
</body>
</html>
