<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Nhà đất cho thuê - Pro Realty</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css">
    <link href="https://fonts.googleapis.com/css2?family=Roboto:wght@300;400;500;700;900&display=swap" rel="stylesheet">
    <style>
        :root {
            --primary-color: #0046be;
            --secondary-color: #e03c31;
            --text-main: #2C2C2C;
        }

        body {
            font-family: 'Roboto', sans-serif;
            background-color: #f4f4f4;
            font-size: 14px;
        }

        .header-wrapper {
            background: #fff;
            box-shadow: 0 1px 3px rgba(0,0,0,0.1);
            position: sticky;
            top: 0;
            z-index: 1000;
        }

        .logo-box {
            background: var(--primary-color);
            color: white;
            padding: 2px 8px;
            border-radius: 4px;
            font-weight: 900;
        }

        .hero-section {
            background: linear-gradient(135deg, rgba(0,54,148,0.9), rgba(0,70,190,0.9)),
                        url('https://images.unsplash.com/photo-1560518883-ce09059eeffa?w=1600');
            background-size: cover;
            background-position: center;
            padding: 80px 0;
            color: white;
        }

        .hero-title {
            font-size: 2.5rem;
            font-weight: 700;
            margin-bottom: 20px;
        }

        .search-box-hero {
            background: white;
            border-radius: 12px;
            padding: 25px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.2);
        }

        .filter-tabs {
            display: flex;
            gap: 10px;
            margin-bottom: 20px;
        }

        .filter-tab {
            padding: 10px 20px;
            border: none;
            background: #f0f0f0;
            border-radius: 8px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s;
        }

        .filter-tab.active {
            background: var(--primary-color);
            color: white;
        }

        .rent-card {
            background: white;
            border-radius: 12px;
            overflow: hidden;
            box-shadow: 0 2px 12px rgba(0,0,0,0.08);
            transition: all 0.3s;
            margin-bottom: 20px;
            cursor: pointer;
            border: 2px solid transparent;
        }

        .rent-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 8px 24px rgba(0,70,190,0.2);
            border-color: var(--primary-color);
        }

        .rent-image {
            position: relative;
            height: 220px;
            overflow: hidden;
        }

        .rent-image img {
            width: 100%;
            height: 100%;
            object-fit: cover;
            transition: transform 0.5s;
        }

        .rent-card:hover .rent-image img {
            transform: scale(1.1);
        }

        .rent-badge {
            position: absolute;
            top: 12px;
            left: 12px;
            padding: 6px 12px;
            background: #52c41a;
            color: white;
            font-size: 0.75rem;
            font-weight: 700;
            border-radius: 6px;
            text-transform: uppercase;
        }

        .hot-badge {
            position: absolute;
            top: 12px;
            right: 12px;
            padding: 6px 12px;
            background: linear-gradient(135deg, #e03c31, #ff4757);
            color: white;
            font-size: 0.75rem;
            font-weight: 700;
            border-radius: 6px;
        }

        .rent-body {
            padding: 20px;
        }

        .rent-title {
            font-size: 1.1rem;
            font-weight: 700;
            margin-bottom: 12px;
            display: -webkit-box;
            -webkit-line-clamp: 2;
            -webkit-box-orient: vertical;
            overflow: hidden;
        }

        .rent-price {
            color: var(--secondary-color);
            font-size: 1.4rem;
            font-weight: 700;
            margin-bottom: 10px;
        }

        .rent-price small {
            font-size: 0.9rem;
            color: #666;
            font-weight: 400;
        }

        .rent-specs {
            display: flex;
            gap: 15px;
            margin-bottom: 12px;
            flex-wrap: wrap;
        }

        .spec-item {
            display: flex;
            align-items: center;
            gap: 5px;
            padding: 5px 10px;
            background: #f0f7ff;
            border-radius: 6px;
            font-size: 0.85rem;
            color: var(--primary-color);
        }

        .rent-location {
            color: #666;
            font-size: 0.9rem;
            margin-bottom: 15px;
        }

        .rent-footer {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding-top: 15px;
            border-top: 1px solid #eee;
        }

        .category-pills {
            display: flex;
            gap: 10px;
            flex-wrap: wrap;
            margin-bottom: 30px;
        }

        .category-pill {
            padding: 10px 20px;
            background: white;
            border: 2px solid #ddd;
            border-radius: 25px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s;
        }

        .category-pill:hover,
        .category-pill.active {
            background: var(--primary-color);
            color: white;
            border-color: var(--primary-color);
        }
    </style>
</head>
<body>
    <!-- HEADER -->
    <header class="header-wrapper">
        <div class="container">
            <nav class="navbar navbar-expand-lg py-3">
                <a class="navbar-brand d-flex align-items-center gap-2" href="index.jsp">
                    <div class="logo-box">PRO</div>
                    <span class="fw-black fs-4 text-primary">REALTY<span class="text-warning">.VN</span></span>
                </a>
                <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
                    <span class="navbar-toggler-icon"></span>
                </button>
                <div class="collapse navbar-collapse justify-content-end" id="navbarNav">
                    <ul class="navbar-nav gap-3 fw-bold small text-uppercase">
                        <li class="nav-item"><a class="nav-link" href="properties.html">Nhà đất bán</a></li>
                        <li class="nav-item"><a class="nav-link active" href="#">Nhà đất cho thuê</a></li>
                        <li class="nav-item"><a class="nav-link" href="projects.jsp">Dự án</a></li>
                        <li class="nav-item"><a class="nav-link" href="news.jsp">Tin tức</a></li>
                    </ul>
                    <div class="ms-4 d-flex gap-2">
                        <button class="btn btn-outline-secondary btn-sm fw-bold">Đăng nhập</button>
                        <button class="btn btn-danger btn-sm fw-bold px-3">Đăng tin</button>
                    </div>
                </div>
            </nav>
        </div>
    </header>

    <!-- HERO SECTION -->
    <section class="hero-section">
        <div class="container">
            <h1 class="hero-title text-center">Tìm Nhà Đất Cho Thuê</h1>
            <p class="text-center mb-4">Hơn 50,000+ bất động sản cho thuê trên toàn quốc</p>

            <div class="search-box-hero">
                <div class="filter-tabs">
                    <button class="filter-tab active">Cho thuê</button>
                    <button class="filter-tab" onclick="window.location.href='properties.html'">Mua bán</button>
                </div>
                <div class="row g-3">
                    <div class="col-md-4">
                        <input type="text" class="form-control" placeholder="Tìm theo địa điểm, dự án...">
                    </div>
                    <div class="col-md-2">
                        <select class="form-select">
                            <option>Loại BĐS</option>
                            <option>Nhà riêng</option>
                            <option>Chung cư</option>
                            <option>Văn phòng</option>
                        </select>
                    </div>
                    <div class="col-md-2">
                        <select class="form-select">
                            <option>Giá thuê</option>
                            <option>< 5 Triệu</option>
                            <option>5 - 10 Triệu</option>
                            <option>10 - 20 Triệu</option>
                            <option>> 20 Triệu</option>
                        </select>
                    </div>
                    <div class="col-md-2">
                        <select class="form-select">
                            <option>Diện tích</option>
                            <option>< 30m²</option>
                            <option>30 - 50m²</option>
                            <option>50 - 80m²</option>
                        </select>
                    </div>
                    <div class="col-md-2">
                        <button class="btn btn-danger w-100"><i class="bi bi-search"></i> Tìm</button>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- CATEGORIES -->
    <section class="py-4" style="background: white;">
        <div class="container">
            <div class="category-pills">
                <span class="category-pill active">Tất cả</span>
                <span class="category-pill">Chung cư</span>
                <span class="category-pill">Nhà riêng</span>
                <span class="category-pill">Văn phòng</span>
                <span class="category-pill">Mặt bằng</span>
                <span class="category-pill">Phòng trọ</span>
            </div>
        </div>
    </section>

    <!-- PROPERTIES -->
    <section class="py-5">
        <div class="container">
            <div class="d-flex justify-content-between align-items-center mb-4">
                <h4 class="mb-0"><strong>2,456</strong> bất động sản cho thuê</h4>
                <select class="form-select w-auto">
                    <option>Mới nhất</option>
                    <option>Giá thấp đến cao</option>
                    <option>Giá cao đến thấp</option>
                    <option>Diện tích lớn nhất</option>
                </select>
            </div>

            <div class="row">
                <!-- Property 1 -->
                <div class="col-lg-4 col-md-6 mb-4">
                    <div class="rent-card">
                        <div class="rent-image">
                            <img src="https://images.unsplash.com/photo-1600585154340-be6161a56a0c?w=600" alt="">
                            <span class="rent-badge">Cho thuê</span>
                            <span class="hot-badge">HOT</span>
                        </div>
                        <div class="rent-body">
                            <h6 class="rent-title">Cho thuê chung cư Vinhomes Sky Lake 2PN full nội thất</h6>
                            <div class="rent-price">15 Triệu <small>/ tháng</small></div>
                            <div class="rent-specs">
                                <span class="spec-item"><i class="bi bi-bounding-box"></i> 85m²</span>
                                <span class="spec-item"><i class="bi bi-door-closed"></i> 2 PN</span>
                                <span class="spec-item"><i class="bi bi-droplet"></i> 2 WC</span>
                            </div>
                            <div class="rent-location">
                                <i class="bi bi-geo-alt-fill"></i> Phạm Hùng, Nam Từ Liêm, HN
                            </div>
                            <div class="rent-footer">
                                <small class="text-muted"><i class="bi bi-clock"></i> 2 giờ trước</small>
                                <button class="btn btn-sm btn-outline-primary">Xem chi tiết</button>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Property 2 -->
                <div class="col-lg-4 col-md-6 mb-4">
                    <div class="rent-card">
                        <div class="rent-image">
                            <img src="https://images.unsplash.com/photo-1560448204-e02f11c3d0e2?w=600" alt="">
                            <span class="rent-badge">Cho thuê</span>
                        </div>
                        <div class="rent-body">
                            <h6 class="rent-title">Nhà riêng 4 tầng Đội Cấn cho thuê làm văn phòng</h6>
                            <div class="rent-price">35 Triệu <small>/ tháng</small></div>
                            <div class="rent-specs">
                                <span class="spec-item"><i class="bi bi-bounding-box"></i> 70m²</span>
                                <span class="spec-item"><i class="bi bi-layers"></i> 4 tầng</span>
                                <span class="spec-item"><i class="bi bi-droplet"></i> 3 WC</span>
                            </div>
                            <div class="rent-location">
                                <i class="bi bi-geo-alt-fill"></i> Đội Cấn, Ba Đình, Hà Nội
                            </div>
                            <div class="rent-footer">
                                <small class="text-muted"><i class="bi bi-clock"></i> 5 giờ trước</small>
                                <button class="btn btn-sm btn-outline-primary">Xem chi tiết</button>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Property 3 -->
                <div class="col-lg-4 col-md-6 mb-4">
                    <div class="rent-card">
                        <div class="rent-image">
                            <img src="https://images.unsplash.com/photo-1522708323590-d24dbb6b0267?w=600" alt="">
                            <span class="rent-badge">Cho thuê</span>
                        </div>
                        <div class="rent-body">
                            <h6 class="rent-title">Văn phòng 100m² tòa nhà hạng A Duy Tân giá tốt</h6>
                            <div class="rent-price">25 Triệu <small>/ tháng</small></div>
                            <div class="rent-specs">
                                <span class="spec-item"><i class="bi bi-bounding-box"></i> 100m²</span>
                                <span class="spec-item"><i class="bi bi-building"></i> Tầng 8</span>
                                <span class="spec-item"><i class="bi bi-wifi"></i> Internet</span>
                            </div>
                            <div class="rent-location">
                                <i class="bi bi-geo-alt-fill"></i> Duy Tân, Cầu Giấy, Hà Nội
                            </div>
                            <div class="rent-footer">
                                <small class="text-muted"><i class="bi bi-clock"></i> 1 ngày trước</small>
                                <button class="btn btn-sm btn-outline-primary">Xem chi tiết</button>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Property 4 -->
                <div class="col-lg-4 col-md-6 mb-4">
                    <div class="rent-card">
                        <div class="rent-image">
                            <img src="https://images.unsplash.com/photo-1502672260266-1c1ef2d93688?w=600" alt="">
                            <span class="rent-badge">Cho thuê</span>
                            <span class="hot-badge">HOT</span>
                        </div>
                        <div class="rent-body">
                            <h6 class="rent-title">Căn hộ Studio Vinhomes Metropolis view đẹp</h6>
                            <div class="rent-price">12 Triệu <small>/ tháng</small></div>
                            <div class="rent-specs">
                                <span class="spec-item"><i class="bi bi-bounding-box"></i> 45m²</span>
                                <span class="spec-item"><i class="bi bi-door-closed"></i> 1 PN</span>
                                <span class="spec-item"><i class="bi bi-droplet"></i> 1 WC</span>
                            </div>
                            <div class="rent-location">
                                <i class="bi bi-geo-alt-fill"></i> Liễu Giai, Ba Đình, Hà Nội
                            </div>
                            <div class="rent-footer">
                                <small class="text-muted"><i class="bi bi-clock"></i> 3 giờ trước</small>
                                <button class="btn btn-sm btn-outline-primary">Xem chi tiết</button>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Property 5 -->
                <div class="col-lg-4 col-md-6 mb-4">
                    <div class="rent-card">
                        <div class="rent-image">
                            <img src="https://images.unsplash.com/photo-1554995207-c18c203602cb?w=600" alt="">
                            <span class="rent-badge">Cho thuê</span>
                        </div>
                        <div class="rent-body">
                            <h6 class="rent-title">Mặt bằng kinh doanh 150m² mặt phố Trần Duy Hưng</h6>
                            <div class="rent-price">80 Triệu <small>/ tháng</small></div>
                            <div class="rent-specs">
                                <span class="spec-item"><i class="bi bi-bounding-box"></i> 150m²</span>
                                <span class="spec-item"><i class="bi bi-shop"></i> Mặt tiền</span>
                                <span class="spec-item"><i class="bi bi-droplet"></i> 2 WC</span>
                            </div>
                            <div class="rent-location">
                                <i class="bi bi-geo-alt-fill"></i> Trần Duy Hưng, Cầu Giấy, HN
                            </div>
                            <div class="rent-footer">
                                <small class="text-muted"><i class="bi bi-clock"></i> 1 ngày trước</small>
                                <button class="btn btn-sm btn-outline-primary">Xem chi tiết</button>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Property 6 -->
                <div class="col-lg-4 col-md-6 mb-4">
                    <div class="rent-card">
                        <div class="rent-image">
                            <img src="https://images.unsplash.com/photo-1556912167-f556f1f39fdf?w=600" alt="">
                            <span class="rent-badge">Cho thuê</span>
                        </div>
                        <div class="rent-body">
                            <h6 class="rent-title">Phòng trọ cao cấp Giảng Võ có điều hòa, nóng lạnh</h6>
                            <div class="rent-price">4.5 Triệu <small>/ tháng</small></div>
                            <div class="rent-specs">
                                <span class="spec-item"><i class="bi bi-bounding-box"></i> 25m²</span>
                                <span class="spec-item"><i class="bi bi-snow"></i> Điều hòa</span>
                                <span class="spec-item"><i class="bi bi-wifi"></i> Wifi</span>
                            </div>
                            <div class="rent-location">
                                <i class="bi bi-geo-alt-fill"></i> Giảng Võ, Ba Đình, Hà Nội
                            </div>
                            <div class="rent-footer">
                                <small class="text-muted"><i class="bi bi-clock"></i> 6 giờ trước</small>
                                <button class="btn btn-sm btn-outline-primary">Xem chi tiết</button>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <!-- PAGINATION -->
            <nav>
                <ul class="pagination justify-content-center">
                    <li class="page-item disabled"><a class="page-link" href="#">«</a></li>
                    <li class="page-item active"><a class="page-link" href="#">1</a></li>
                    <li class="page-item"><a class="page-link" href="#">2</a></li>
                    <li class="page-item"><a class="page-link" href="#">3</a></li>
                    <li class="page-item"><a class="page-link" href="#">4</a></li>
                    <li class="page-item"><a class="page-link" href="#">»</a></li>
                </ul>
            </nav>
        </div>
    </section>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        document.querySelectorAll('.category-pill').forEach(pill => {
            pill.addEventListener('click', function() {
                document.querySelectorAll('.category-pill').forEach(p => p.classList.remove('active'));
                this.classList.add('active');
            });
        });
    </script>
</body>
</html>