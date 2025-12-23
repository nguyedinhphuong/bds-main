<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Tin tức bất động sản - Pro Realty</title>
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

        .breadcrumb {
            background: transparent;
            padding: 15px 0;
            margin: 0;
        }

        /* FEATURED NEWS */
        .featured-news {
            background: white;
            border-radius: 16px;
            overflow: hidden;
            box-shadow: 0 8px 24px rgba(0,0,0,0.12);
            margin-bottom: 40px;
        }

        .featured-grid {
            display: grid;
            grid-template-columns: 1.5fr 1fr;
            gap: 0;
        }

        .featured-image {
            height: 500px;
            overflow: hidden;
            position: relative;
        }

        .featured-image img {
            width: 100%;
            height: 100%;
            object-fit: cover;
        }

        .featured-overlay {
            position: absolute;
            bottom: 0;
            left: 0;
            right: 0;
            background: linear-gradient(to top, rgba(0,0,0,0.8), transparent);
            padding: 30px;
            color: white;
        }

        .featured-category {
            display: inline-block;
            padding: 6px 15px;
            background: var(--secondary-color);
            color: white;
            border-radius: 20px;
            font-size: 0.8rem;
            font-weight: 600;
            margin-bottom: 10px;
        }

        .featured-content {
            padding: 40px;
            display: flex;
            flex-direction: column;
            justify-content: center;
        }

        .featured-title {
            font-size: 2rem;
            font-weight: 700;
            margin-bottom: 15px;
            line-height: 1.3;
        }

        .featured-excerpt {
            color: #666;
            line-height: 1.8;
            margin-bottom: 20px;
        }

        .featured-meta {
            display: flex;
            align-items: center;
            gap: 15px;
            color: #999;
            font-size: 0.9rem;
        }

        /* CATEGORIES */
        .category-nav {
            background: white;
            padding: 20px 0;
            margin-bottom: 30px;
            border-radius: 12px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.08);
        }

        .category-pills {
            display: flex;
            gap: 10px;
            flex-wrap: wrap;
            justify-content: center;
        }

        .cat-pill {
            padding: 10px 20px;
            background: #f8f9fa;
            border: 2px solid transparent;
            border-radius: 25px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s;
        }

        .cat-pill:hover,
        .cat-pill.active {
            background: var(--primary-color);
            color: white;
            border-color: var(--primary-color);
        }

        /* NEWS CARD */
        .news-card-horizontal {
            background: white;
            border-radius: 12px;
            overflow: hidden;
            box-shadow: 0 2px 12px rgba(0,0,0,0.08);
            margin-bottom: 25px;
            display: flex;
            transition: all 0.3s;
            cursor: pointer;
            border: 2px solid transparent;
        }

        .news-card-horizontal:hover {
            transform: translateY(-3px);
            box-shadow: 0 8px 24px rgba(0,70,190,0.15);
            border-color: var(--primary-color);
        }

        .news-image-box {
            width: 320px;
            flex-shrink: 0;
            overflow: hidden;
        }

        .news-image-box img {
            width: 100%;
            height: 100%;
            object-fit: cover;
            transition: transform 0.5s;
        }

        .news-card-horizontal:hover .news-image-box img {
            transform: scale(1.1);
        }

        .news-content {
            padding: 25px;
            flex: 1;
            display: flex;
            flex-direction: column;
        }

        .news-category-badge {
            display: inline-block;
            padding: 5px 12px;
            background: var(--primary-color);
            color: white;
            font-size: 0.75rem;
            font-weight: 600;
            border-radius: 4px;
            text-transform: uppercase;
            margin-bottom: 12px;
        }

        .news-title {
            font-size: 1.3rem;
            font-weight: 700;
            margin-bottom: 12px;
            line-height: 1.4;
            display: -webkit-box;
            -webkit-line-clamp: 2;
            -webkit-box-orient: vertical;
            overflow: hidden;
        }

        .news-excerpt {
            color: #666;
            line-height: 1.7;
            margin-bottom: 15px;
            flex: 1;
            display: -webkit-box;
            -webkit-line-clamp: 3;
            -webkit-box-orient: vertical;
            overflow: hidden;
        }

        .news-meta-info {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding-top: 15px;
            border-top: 1px solid #eee;
        }

        .news-author {
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .news-author img {
            width: 35px;
            height: 35px;
            border-radius: 50%;
            object-fit: cover;
        }

        .news-stats {
            display: flex;
            gap: 15px;
            color: #999;
            font-size: 0.85rem;
        }

        /* SIDEBAR */
        .sidebar-widget {
            background: white;
            border-radius: 12px;
            padding: 25px;
            box-shadow: 0 2px 12px rgba(0,0,0,0.08);
            margin-bottom: 25px;
        }

        .widget-title {
            font-size: 1.2rem;
            font-weight: 700;
            margin-bottom: 20px;
            padding-bottom: 12px;
            border-bottom: 3px solid var(--primary-color);
        }

        .trending-item {
            display: flex;
            gap: 15px;
            margin-bottom: 20px;
            padding-bottom: 15px;
            border-bottom: 1px solid #eee;
            cursor: pointer;
            transition: all 0.3s;
        }

        .trending-item:last-child {
            border-bottom: none;
        }

        .trending-item:hover {
            padding-left: 5px;
        }

        .trending-number {
            width: 30px;
            height: 30px;
            background: var(--primary-color);
            color: white;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-weight: 700;
            flex-shrink: 0;
        }

        .trending-content h6 {
            font-size: 0.95rem;
            font-weight: 600;
            margin-bottom: 5px;
            line-height: 1.4;
        }

        .trending-views {
            font-size: 0.8rem;
            color: #999;
        }

        .tag-cloud {
            display: flex;
            flex-wrap: wrap;
            gap: 10px;
        }

        .tag-item {
            padding: 8px 15px;
            background: #f8f9fa;
            border-radius: 20px;
            font-size: 0.85rem;
            cursor: pointer;
            transition: all 0.3s;
        }

        .tag-item:hover {
            background: var(--primary-color);
            color: white;
        }

        @media (max-width: 768px) {
            .featured-grid {
                grid-template-columns: 1fr;
            }
            
            .featured-image {
                height: 300px;
            }
            
            .news-card-horizontal {
                flex-direction: column;
            }
            
            .news-image-box {
                width: 100%;
                height: 200px;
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
                        <li class="nav-item"><a class="nav-link" href="projects.jsp">Dự án</a></li>
                        <li class="nav-item"><a class="nav-link active" href="#">Tin tức</a></li>
                    </ul>
                    <div class="ms-4 d-flex gap-2">
                        <button class="btn btn-outline-secondary btn-sm fw-bold">Đăng nhập</button>
                        <button class="btn btn-danger btn-sm fw-bold px-3">Đăng tin</button>
                    </div>
                </div>
            </nav>
        </div>
    </header>

    <!-- BREADCRUMB -->
    <div class="container">
        <nav aria-label="breadcrumb">
            <ol class="breadcrumb">
                <li class="breadcrumb-item"><a href="index.jsp">Trang chủ</a></li>
                <li class="breadcrumb-item active">Tin tức</li>
            </ol>
        </nav>
    </div>

    <!-- MAIN CONTENT -->
    <div class="container my-4">
        <!-- FEATURED NEWS -->
        <div class="featured-news">
            <div class="featured-grid">
                <div class="featured-image">
                    <img src="https://images.unsplash.com/photo-1560518883-ce09059eeffa?w=1200" alt="">
                    <div class="featured-overlay">
                        <span class="featured-category">Thị trường</span>
                    </div>
                </div>
                <div class="featured-content">
                    <h2 class="featured-title">Thị trường BĐS 2025: Cơ hội vàng cho nhà đầu tư</h2>
                    <p class="featured-excerpt">
                        Thị trường bất động sản Việt Nam đang bước vào giai đoạn phục hồi mạnh mẽ với nhiều tín hiệu tích cực. Các chuyên gia nhận định đây sẽ là thời điểm vàng để các nhà đầu tư tham gia thị trường...
                    </p>
                    <div class="featured-meta">
                        <span><i class="bi bi-person-circle"></i> Nguyễn Văn A</span>
                        <span><i class="bi bi-calendar3"></i> 14/12/2024</span>
                        <span><i class="bi bi-eye"></i> 12,345 lượt xem</span>
                    </div>
                    <button class="btn btn-danger mt-3">Đọc tiếp <i class="bi bi-arrow-right"></i></button>
                </div>
            </div>
        </div>

        <!-- CATEGORIES -->
        <div class="category-nav">
            <div class="category-pills">
                <span class="cat-pill active">Tất cả</span>
                <span class="cat-pill">Thị trường</span>
                <span class="cat-pill">Chính sách</span>
                <span class="cat-pill">Phân tích</span>
                <span class="cat-pill">Dự án</span>
                <span class="cat-pill">Tài chính</span>
                <span class="cat-pill">Đầu tư</span>
            </div>
        </div>

        <div class="row">
            <!-- MAIN NEWS -->
            <div class="col-lg-8">
                <!-- News Item 1 -->
                <div class="news-card-horizontal">
                    <div class="news-image-box">
                        <img src="https://images.unsplash.com/photo-1560518883-ce09059eeffa?w=600" alt="">
                    </div>
                    <div class="news-content">
                        <span class="news-category-badge">Thị trường</span>
                        <h3 class="news-title">Thị trường BĐS Hà Nội quý 4/2024: Tín hiệu tích cực từ phân khúc cao cấp</h3>
                        <p class="news-excerpt">
                            Thị trường bất động sản Hà Nội đang có những chuyển biến tích cực với nguồn cung tăng mạnh và thanh khoản cải thiện đáng kể. Phân khúc cao cấp là điểm sáng với nhiều dự án được đưa ra thị trường...
                        </p>
                        <div class="news-meta-info">
                            <div class="news-author">
                                <img src="https://randomuser.me/api/portraits/men/32.jpg" alt="">
                                <div>
                                    <div class="fw-bold">Trần Minh</div>
                                    <small class="text-muted">14/12/2024</small>
                                </div>
                            </div>
                            <div class="news-stats">
                                <span><i class="bi bi-eye"></i> 2,345</span>
                                <span><i class="bi bi-chat-dots"></i> 23</span>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- News Item 2 -->
                <div class="news-card-horizontal">
                    <div class="news-image-box">
                        <img src="https://images.unsplash.com/photo-1582407947304-fd86f028f716?w=600" alt="">
                    </div>
                    <div class="news-content">
                        <span class="news-category-badge" style="background: #52c41a">Chính sách</span>
                        <h3 class="news-title">Chính phủ ban hành nghị định mới về kinh doanh bất động sản</h3>
                        <p class="news-excerpt">
                            Nghị định sửa đổi nhiều quy định quan trọng nhằm tháo gỡ khó khăn cho thị trường, tạo hành lang pháp lý minh bạch hơn cho các hoạt động kinh doanh bất động sản tại Việt Nam...
                        </p>
                        <div class="news-meta-info">
                            <div class="news-author">
                                <img src="https://randomuser.me/api/portraits/women/44.jpg" alt="">
                                <div>
                                    <div class="fw-bold">Lê Hương</div>
                                    <small class="text-muted">13/12/2024</small>
                                </div>
                            </div>
                            <div class="news-stats">
                                <span><i class="bi bi-eye"></i> 3,567</span>
                                <span><i class="bi bi-chat-dots"></i> 45</span>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- News Item 3 -->
                <div class="news-card-horizontal">
                    <div class="news-image-box">
                        <img src="https://images.unsplash.com/photo-1554469384-e58fac16e23a?w=600" alt="">
                    </div>
                    <div class="news-content">
                        <span class="news-category-badge" style="background: #FFB800">Phân tích</span>
                        <h3 class="news-title">Dự báo xu hướng đầu tư BĐS năm 2025: Cơ hội ở đâu?</h3>
                        <p class="news-excerpt">
                            Các chuyên gia nhận định năm 2025 sẽ là thời điểm vàng cho nhà đầu tư khi thị trường đã ổn định và lãi suất có xu hướng giảm. Các phân khúc đáng chú ý bao gồm căn hộ trung cấp và đất nền khu đô thị...
                        </p>
                        <div class="news-meta-info">
                            <div class="news-author">
                                <img src="https://randomuser.me/api/portraits/men/75.jpg" alt="">
                                <div>
                                    <div class="fw-bold">Hoàng Anh</div>
                                    <small class="text-muted">12/12/2024</small>
                                </div>
                            </div>
                            <div class="news-stats">
                                <span><i class="bi bi-eye"></i> 5,890</span>
                                <span><i class="bi bi-chat-dots"></i> 67</span>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- News Item 4 -->
                <div class="news-card-horizontal">
                    <div class="news-image-box">
                        <img src="https://images.unsplash.com/photo-1516156008625-3a9d6067fab5?w=600" alt="">
                    </div>
                    <div class="news-content">
                        <span class="news-category-badge" style="background: #9b59b6">Dự án</span>
                        <h3 class="news-title">Ra mắt dự án căn hộ cao cấp trung tâm quận Cầu Giấy</h3>
                        <p class="news-excerpt">
                            Dự án mới với quy mô 2 tòa tháp 45 tầng, tổng số 1.200 căn hộ với đầy đủ tiện ích hiện đại, dự kiến bàn giao cuối 2025. Giá bán khởi điểm từ 45 triệu đồng/m²...
                        </p>
                        <div class="news-meta-info">
                            <div class="news-author">
                                <img src="https://randomuser.me/api/portraits/women/50.jpg" alt="">
                                <div>
                                    <div class="fw-bold">Thu Trang</div>
                                    <small class="text-muted">11/12/2024</small>
                                </div>
                            </div>
                            <div class="news-stats">
                                <span><i class="bi bi-eye"></i> 1,890</span>
                                <span><i class="bi bi-chat-dots"></i> 12</span>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- PAGINATION -->
                <nav class="mt-4">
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

            <!-- SIDEBAR -->
            <div class="col-lg-4">
                <!-- TRENDING NEWS -->
                <div class="sidebar-widget">
                    <h5 class="widget-title">Tin nổi bật</h5>
                    
                    <div class="trending-item">
                        <div class="trending-number">1</div>
                        <div class="trending-content">
                            <h6>Lãi suất vay mua nhà giảm mạnh xuống dưới 8%/năm</h6>
                            <div class="trending-views"><i class="bi bi-eye"></i> 15,234 lượt xem</div>
                        </div>
                    </div>

                    <div class="trending-item">
                        <div class="trending-number">2</div>
                        <div class="trending-content">
                            <h6>Top 5 khu vực đáng đầu tư BĐS tại Hà Nội 2025</h6>
                            <div class="trending-views"><i class="bi bi-eye"></i> 12,567 lượt xem</div>
                        </div>
                    </div>

                    <div class="trending-item">
                        <div class="trending-number">3</div>
                        <div class="trending-content">
                            <h6>Vingroup công bố dự án nghìn tỷ tại TP.HCM</h6>
                            <div class="trending-views"><i class="bi bi-eye"></i> 10,890 lượt xem</div>
                        </div>
                    </div>

                    <div class="trending-item">
                        <div class="trending-number">4</div>
                        <div class="trending-content">
                            <h6>Giá đất Hà Nội tăng trung bình 15% trong năm 2024</h6>
                            <div class="trending-views"><i class="bi bi-eye"></i> 9,234 lượt xem</div>
                        </div>
                    </div>

                    <div class="trending-item">
                        <div class="trending-number">5</div>
                        <div class="trending-content">
                            <h6>Hướng dẫn mua nhà trả góp năm 2025</h6>
                            <div class="trending-views"><i class="bi bi-eye"></i> 8,567 lượt xem</div>
                        </div>
                    </div>
                </div>

                <!-- TAGS -->
                <div class="sidebar-widget">
                    <h5 class="widget-title">Từ khóa phổ biến</h5>
                    <div class="tag-cloud">
                        <span class="tag-item">Mua nhà</span>
                        <span class="tag-item">Đầu tư</span>
                        <span class="tag-item">Chung cư</span>
                        <span class="tag-item">Biệt thự</span>
                        <span class="tag-item">Hà Nội</span>
                        <span class="tag-item">TP.HCM</span>
                        <span class="tag-item">Vinhomes</span>
                        <span class="tag-item">Lãi suất</span>
                        <span class="tag-item">Pháp lý</span>
                        <span class="tag-item">Giá đất</span>
                    </div>
                </div>

                <!-- NEWSLETTER -->
                <div class="sidebar-widget" style="background: linear-gradient(135deg, var(--primary-color), #0056d6); color: white;">
                    <h5 class="widget-title" style="border-color: white;">Đăng ký nhận tin</h5>
                    <p class="mb-3">Nhận tin tức BĐS mới nhất qua email</p>
                    <input type="email" class="form-control mb-2" placeholder="Email của bạn">
                    <button class="btn btn-light w-100 fw-bold">Đăng ký ngay</button>
                </div>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        document.querySelectorAll('.cat-pill').forEach(pill => {
            pill.addEventListener('click', function() {
                document.querySelectorAll('.cat-pill').forEach(p => p.classList.remove('active'));
                this.classList.add('active');
            });
        });
    </script>
</body>
</html>