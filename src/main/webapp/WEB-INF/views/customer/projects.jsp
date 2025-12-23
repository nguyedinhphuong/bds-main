<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Dự án bất động sản - Pro Realty</title>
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

        .hero-banner {
            background: linear-gradient(135deg, rgba(0,54,148,0.85), rgba(0,70,190,0.85)),
                        url('https://images.unsplash.com/photo-1486325212027-8081e485255e?w=1600');
            background-size: cover;
            background-position: center;
            padding: 100px 0;
            color: white;
            text-align: center;
        }

        .hero-banner h1 {
            font-size: 3rem;
            font-weight: 900;
            margin-bottom: 20px;
        }

        .search-bar-project {
            background: white;
            border-radius: 50px;
            padding: 8px 15px;
            max-width: 600px;
            margin: 0 auto;
            display: flex;
            gap: 10px;
            box-shadow: 0 10px 40px rgba(0,0,0,0.2);
        }

        .search-bar-project input {
            border: none;
            flex: 1;
            padding: 10px;
        }

        .search-bar-project input:focus {
            outline: none;
        }

        .search-bar-project button {
            background: var(--primary-color);
            color: white;
            border: none;
            border-radius: 50px;
            padding: 10px 30px;
            font-weight: 600;
        }

        .filter-section {
            background: white;
            padding: 20px 0;
            box-shadow: 0 2px 8px rgba(0,0,0,0.08);
        }

        .filter-chips {
            display: flex;
            gap: 10px;
            flex-wrap: wrap;
        }

        .filter-chip {
            padding: 8px 18px;
            background: white;
            border: 2px solid #ddd;
            border-radius: 20px;
            font-weight: 500;
            cursor: pointer;
            transition: all 0.3s;
        }

        .filter-chip:hover,
        .filter-chip.active {
            background: var(--primary-color);
            color: white;
            border-color: var(--primary-color);
        }

        .project-card {
            background: white;
            border-radius: 12px;
            overflow: hidden;
            box-shadow: 0 4px 15px rgba(0,0,0,0.1);
            transition: all 0.3s;
            cursor: pointer;
            height: 100%;
            display: flex;
            flex-direction: column;
        }

        .project-card:hover {
            transform: translateY(-8px);
            box-shadow: 0 12px 30px rgba(0,70,190,0.25);
        }

        .project-image {
            position: relative;
            height: 250px;
            overflow: hidden;
        }

        .project-image img {
            width: 100%;
            height: 100%;
            object-fit: cover;
            transition: transform 0.5s;
        }

        .project-card:hover .project-image img {
            transform: scale(1.1);
        }

        .project-status-badge {
            position: absolute;
            top: 15px;
            right: 15px;
            padding: 8px 16px;
            border-radius: 25px;
            font-size: 0.8rem;
            font-weight: 700;
            text-transform: uppercase;
            backdrop-filter: blur(10px);
        }

        .status-selling {
            background: rgba(82, 196, 26, 0.95);
            color: white;
        }

        .status-coming {
            background: rgba(255, 184, 0, 0.95);
            color: white;
        }

        .status-handover {
            background: rgba(0, 70, 190, 0.95);
            color: white;
        }

        .project-developer {
            position: absolute;
            bottom: 15px;
            left: 15px;
            background: rgba(255,255,255,0.95);
            padding: 5px 12px;
            border-radius: 20px;
            font-size: 0.75rem;
            font-weight: 600;
            color: var(--primary-color);
        }

        .project-body {
            padding: 25px;
            flex: 1;
            display: flex;
            flex-direction: column;
        }

        .project-name {
            font-size: 1.3rem;
            font-weight: 700;
            margin-bottom: 10px;
            color: var(--text-main);
        }

        .project-location {
            color: #666;
            font-size: 0.95rem;
            margin-bottom: 15px;
            display: flex;
            align-items: center;
            gap: 6px;
        }

        .project-info-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 12px;
            margin-bottom: 15px;
        }

        .info-item {
            background: #f8f9fa;
            padding: 10px;
            border-radius: 8px;
        }

        .info-label {
            font-size: 0.75rem;
            color: #999;
            display: block;
            margin-bottom: 4px;
        }

        .info-value {
            font-weight: 700;
            color: var(--secondary-color);
            font-size: 1rem;
        }

        .project-footer {
            margin-top: auto;
            padding-top: 15px;
            border-top: 1px solid #eee;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .progress-bar-custom {
            flex: 1;
            height: 6px;
            background: #eee;
            border-radius: 10px;
            overflow: hidden;
            margin-right: 10px;
        }

        .progress-fill {
            height: 100%;
            background: linear-gradient(90deg, var(--primary-color), #52c41a);
            border-radius: 10px;
        }

        .section-title {
            font-size: 1.8rem;
            font-weight: 700;
            margin-bottom: 30px;
            text-align: center;
        }

        .featured-project {
            background: white;
            border-radius: 16px;
            overflow: hidden;
            box-shadow: 0 8px 24px rgba(0,0,0,0.12);
            margin-bottom: 50px;
        }

        .featured-content {
            display: grid;
            grid-template-columns: 1.2fr 1fr;
            gap: 0;
        }

        .featured-image {
            height: 400px;
            overflow: hidden;
        }

        .featured-image img {
            width: 100%;
            height: 100%;
            object-fit: cover;
        }

        .featured-info {
            padding: 40px;
            display: flex;
            flex-direction: column;
            justify-content: center;
        }

        @media (max-width: 768px) {
            .featured-content {
                grid-template-columns: 1fr;
            }
            
            .featured-image {
                height: 300px;
            }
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
                        <li class="nav-item"><a class="nav-link" href="rent.jsp">Nhà đất cho thuê</a></li>
                        <li class="nav-item"><a class="nav-link active" href="#">Dự án</a></li>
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

    <!-- HERO -->
    <section class="hero-banner">
        <div class="container">
            <h1>Dự Án Bất Động Sản</h1>
            <p class="fs-5 mb-4">Khám phá hơn 850+ dự án uy tín trên toàn quốc</p>
            <div class="search-bar-project">
                <input type="text" placeholder="Tìm kiếm dự án theo tên, khu vực...">
                <button><i class="bi bi-search"></i> Tìm kiếm</button>
            </div>
        </div>
    </section>

    <!-- FILTERS -->
    <section class="filter-section">
        <div class="container">
            <div class="filter-chips">
                <span class="filter-chip active">Tất cả</span>
                <span class="filter-chip">Đang mở bán</span>
                <span class="filter-chip">Sắp mở bán</span>
                <span class="filter-chip">Đã bàn giao</span>
                <span class="filter-chip">Hà Nội</span>
                <span class="filter-chip">TP.HCM</span>
                <span class="filter-chip">Đà Nẵng</span>
            </div>
        </div>
    </section>

    <!-- FEATURED PROJECT -->
    <section class="py-5">
        <div class="container">
            <h2 class="section-title">Dự Án Nổi Bật</h2>
            
            <div class="featured-project">
                <div class="featured-content">
                    <div class="featured-image">
                        <img src="https://images.unsplash.com/photo-1545324418-cc1a3fa10c00?w=1000" alt="">
                    </div>
                    <div class="featured-info">
                        <span class="badge bg-success mb-3">ĐANG MỞ BÁN</span>
                        <h3 class="mb-3">Vinhomes Ocean Park 3 - The Crown</h3>
                        <p class="text-muted mb-3"><i class="bi bi-geo-alt-fill"></i> Gia Lâm, Hà Nội</p>
                        <div class="mb-3">
                            <p class="mb-2"><strong>Chủ đầu tư:</strong> Vingroup</p>
                            <p class="mb-2"><strong>Quy mô:</strong> 65.8 ha</p>
                            <p class="mb-2"><strong>Giá bán:</strong> Từ 1.2 Tỷ</p>
                            <p class="mb-2"><strong>Loại hình:</strong> Căn hộ, Shophouse</p>
                        </div>
                        <button class="btn btn-danger btn-lg">Xem chi tiết dự án</button>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- ALL PROJECTS -->
    <section class="pb-5">
        <div class="container">
            <h2 class="section-title">Tất Cả Dự Án</h2>

            <div class="row g-4">
                <!-- Project 1 -->
                <div class="col-lg-4 col-md-6">
                    <div class="project-card">
                        <div class="project-image">
                            <img src="https://images.unsplash.com/photo-1545324418-cc1a3fa10c00?w=600" alt="">
                            <span class="project-status-badge status-selling">Đang mở bán</span>
                            <span class="project-developer">Vingroup</span>
                        </div>
                        <div class="project-body">
                            <h5 class="project-name">Vinhomes Ocean Park 3</h5>
                            <div class="project-location">
                                <i class="bi bi-geo-alt-fill"></i>
                                <span>Gia Lâm, Hà Nội</span>
                            </div>
                            <div class="project-info-grid">
                                <div class="info-item">
                                    <span class="info-label">Giá từ</span>
                                    <div class="info-value">1.2 Tỷ</div>
                                </div>
                                <div class="info-item">
                                    <span class="info-label">Diện tích</span>
                                    <div class="info-value">60-150m²</div>
                                </div>
                            </div>
                            <div class="project-footer">
                                <div class="progress-bar-custom">
                                    <div class="progress-fill" style="width: 75%"></div>
                                </div>
                                <small class="text-muted">75% đã bán</small>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Project 2 -->
                <div class="col-lg-4 col-md-6">
                    <div class="project-card">
                        <div class="project-image">
                            <img src="https://images.unsplash.com/photo-1486325212027-8081e485255e?w=600" alt="">
                            <span class="project-status-badge status-coming">Sắp mở bán</span>
                            <span class="project-developer">Masterise Homes</span>
                        </div>
                        <div class="project-body">
                            <h5 class="project-name">Masteri Lumiere Riverside</h5>
                            <div class="project-location">
                                <i class="bi bi-geo-alt-fill"></i>
                                <span>Thảo Điền, TP.HCM</span>
                            </div>
                            <div class="project-info-grid">
                                <div class="info-item">
                                    <span class="info-label">Giá từ</span>
                                    <div class="info-value">3.5 Tỷ</div>
                                </div>
                                <div class="info-item">
                                    <span class="info-label">Diện tích</span>
                                    <div class="info-value">70-120m²</div>
                                </div>
                            </div>
                            <div class="project-footer">
                                <small class="text-warning"><i class="bi bi-calendar-event"></i> Mở bán Q1/2025</small>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Project 3 -->
                <div class="col-lg-4 col-md-6">
                    <div class="project-card">
                        <div class="project-image">
                            <img src="https://images.unsplash.com/photo-1512917774080-9991f1c4c750?w=600" alt="">
                            <span class="project-status-badge status-selling">Đang mở bán</span>
                            <span class="project-developer">CapitaLand</span>
                        </div>
                        <div class="project-body">
                            <h5 class="project-name">The Manor Central Park</h5>
                            <div class="project-location">
                                <i class="bi bi-geo-alt-fill"></i>
                                <span>Mỹ Đình, Hà Nội</span>
                            </div>
                            <div class="project-info-grid">
                                <div class="info-item">
                                    <span class="info-label">Giá từ</span>
                                    <div class="info-value">3.8 Tỷ</div>
                                </div>
                                <div class="info-item">
                                    <span class="info-label">Diện tích</span>
                                    <div class="info-value">80-100m²</div>
                                </div>
                            </div>
                            <div class="project-footer">
                                <div class="progress-bar-custom">
                                    <div class="progress-fill" style="width: 60%"></div>
                                </div>
                                <small class="text-muted">60% đã bán</small>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Project 4 -->
                <div class="col-lg-4 col-md-6">
                    <div class="project-card">
                        <div class="project-image">
                            <img src="https://images.unsplash.com/photo-1600585154340-be6161a56a0c?w=600" alt="">
                            <span class="project-status-badge status-handover">Sắp bàn giao</span>
                            <span class="project-developer">Ecopark</span>
                        </div>
                        <div class="project-body">
                            <h5 class="project-name">Ecopark Grand - The Island</h5>
                            <div class="project-location">
                                <i class="bi bi-geo-alt-fill"></i>
                                <span>Văn Giang, Hưng Yên</span>
                            </div>
                            <div class="project-info-grid">
                                <div class="info-item">
                                    <span class="info-label">Giá từ</span>
                                    <div class="info-value">1.8 Tỷ</div>
                                </div>
                                <div class="info-item">
                                    <span class="info-label">Diện tích</span>
                                    <div class="info-value">75-120m²</div>
                                </div>
                            </div>
                            <div class="project-footer">
                                <small class="text-primary"><i class="bi bi-key"></i> Bàn giao Q4/2024</small>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Project 5 -->
                <div class="col-lg-4 col-md-6">
                    <div class="project-card">
                        <div class="project-image">
                            <img src="https://images.unsplash.com/photo-1486406146926-c627a92ad1ab?w=600" alt="">
                            <span class="project-status-badge status-selling">Đang mở bán</span>
                            <span class="project-developer">Sun Group</span>
                        </div>
                        <div class="project-body">
                            <h5 class="project-name">Sun Grand City Ancora</h5>
                            <div class="project-location">
                                <i class="bi bi-geo-alt-fill"></i>
                                <span>Lương Yên, Hà Nội</span>
                            </div>
                            <div class="project-info-grid">
                                <div class="info-item">
                                    <span class="info-label">Giá từ</span>
                                    <div class="info-value">4.2 Tỷ</div>
                                </div>
                                <div class="info-item">
                                    <span class="info-label">Diện tích</span>
                                    <div class="info-value">65-140m²</div>
                                </div>
                            </div>
                            <div class="project-footer">
                                <div class="progress-bar-custom">
                                    <div class="progress-fill" style="width: 85%"></div>
                                </div>
                                <small class="text-muted">85% đã bán</small>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Project 6 -->
                <div class="col-lg-4 col-md-6">
                    <div class="project-card">
                        <div class="project-image">
                            <img src="https://images.unsplash.com/photo-1564013799919-ab600027ffc6?w=600" alt="">
                            <span class="project-status-badge status-coming">Sắp mở bán</span>
                            <span class="project-developer">Novaland</span>
                        </div>
                        <div class="project-body">
                            <h5 class="project-name">Aqua City Phoenix South</h5>
                            <div class="project-location">
                                <i class="bi bi-geo-alt-fill"></i>
                                <span>Biên Hòa, Đồng Nai</span>
                            </div>
                            <div class="project-info-grid">
                                <div class="info-item">
                                    <span class="info-label">Giá từ</span>
                                    <div class="info-value">2.1 Tỷ</div>
                                </div>
                                <div class="info-item">
                                    <span class="info-label">Diện tích</span>
                                    <div class="info-value">80-110m²</div>
                                </div>
                            </div>
                            <div class="project-footer">
                                <small class="text-warning"><i class="bi bi-calendar-event"></i> Mở bán Q2/2025</small>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <!-- PAGINATION -->
            <nav class="mt-5">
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
        document.querySelectorAll('.filter-chip').forEach(chip => {
            chip.addEventListener('click', function() {
                document.querySelectorAll('.filter-chip').forEach(c => c.classList.remove('active'));
                this.classList.add('active');
            });
        });
    </script>
</body>
</html>