<%-- 
    Document   : page
    Created on : Jan 6, 2026, 7:26:48 PM
    Author     : ADMIN
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>FashionStore - Thời Trang Trẻ Trung</title>
    
    <!-- Bootstrap 5 CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Bootstrap Icons -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.2/font/bootstrap-icons.css">
    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&family=Playfair+Display:wght@700&display=swap" rel="stylesheet">
    
    <style>
        :root {
            --primary-color: #FF6B9D;
            --secondary-color: #C44569;
            --accent-color: #FFA07A;
            --pastel-blue: #B4E4FF;
            --pastel-purple: #E5D4FF;
            --pastel-yellow: #FFF4B7;
            --dark-text: #2C3E50;
            --light-bg: #FFF9F9;
            --white: #FFFFFF;
        }
        
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        
        body {
            font-family: 'Poppins', sans-serif;
            color: var(--dark-text);
            background-color: var(--white);
            overflow-x: hidden;
        }
        
        /* Header Styles */
        .navbar {
            background: rgba(255, 255, 255, 0.98);
            backdrop-filter: blur(10px);
            box-shadow: 0 2px 20px rgba(0, 0, 0, 0.08);
            padding: 1rem 0;
            transition: all 0.3s ease;
        }
        
        .navbar.scrolled {
            padding: 0.5rem 0;
            box-shadow: 0 4px 30px rgba(0, 0, 0, 0.12);
        }
        
        .navbar-brand {
            font-family: 'Playfair Display', serif;
            font-size: 1.8rem;
            font-weight: 700;
            background: linear-gradient(135deg, var(--primary-color), var(--secondary-color));
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
        }
        
        .nav-link {
            color: var(--dark-text);
            font-weight: 500;
            margin: 0 0.5rem;
            transition: all 0.3s ease;
            position: relative;
        }
        
        .nav-link::after {
            content: '';
            position: absolute;
            bottom: -5px;
            left: 50%;
            transform: translateX(-50%);
            width: 0;
            height: 2px;
            background: linear-gradient(90deg, var(--primary-color), var(--accent-color));
            transition: width 0.3s ease;
        }
        
        .nav-link:hover::after {
            width: 80%;
        }
        
        .nav-link:hover {
            color: var(--primary-color);
        }
        
        /* Mega Dropdown Menu */
        .nav-item.dropdown {
            position: relative;
        }
        
        .mega-dropdown {
            position: absolute;
            top: 100%;
            left: 50%;
            transform: translateX(-50%);
            background: white;
            border-radius: 15px;
            box-shadow: 0 10px 40px rgba(0, 0, 0, 0.15);
            padding: 2rem;
            min-width: 600px;
            opacity: 0;
            visibility: hidden;
            pointer-events: none;
            transition: all 0.3s ease;
            margin-top: 0.5rem;
            padding-top: 2.5rem;
            z-index: 1000;
        }
        
        .nav-item.dropdown:hover .mega-dropdown,
        .mega-dropdown:hover,
        .nav-item.dropdown.active .mega-dropdown {
            opacity: 1;
            visibility: visible;
            pointer-events: auto;
        }
        
        .dropdown-category {
            margin-bottom: 1.5rem;
        }
        
        .dropdown-category:last-child {
            margin-bottom: 0;
        }
        
        .category-title {
            font-size: 1.1rem;
            font-weight: 600;
            color: var(--primary-color);
            margin-bottom: 1rem;
            display: flex;
            align-items: center;
            gap: 0.5rem;
        }
        
        .category-title i {
            font-size: 1.3rem;
        }
        
        .brand-list {
            display: flex;
            flex-wrap: wrap;
            gap: 0.8rem;
            list-style: none;
            padding: 0;
            margin: 0;
        }
        
        .brand-item {
            flex: 0 0 calc(33.333% - 0.6rem);
        }
        
        .brand-link {
            display: block;
            padding: 0.6rem 1rem;
            background: var(--light-bg);
            border-radius: 10px;
            color: var(--dark-text);
            text-decoration: none;
            transition: all 0.3s ease;
            font-size: 0.9rem;
            text-align: center;
        }
        
        .brand-link:hover {
            background: linear-gradient(135deg, var(--primary-color), var(--secondary-color));
            color: white;
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(255, 107, 157, 0.3);
        }
        
        .simple-category {
            display: block;
            padding: 0.6rem 1rem;
            background: var(--light-bg);
            border-radius: 10px;
            color: var(--dark-text);
            text-decoration: none;
            transition: all 0.3s ease;
            font-size: 0.95rem;
            margin-bottom: 0.5rem;
        }
        
        .simple-category:hover {
            background: var(--pastel-purple);
            color: var(--dark-text);
            padding-left: 1.5rem;
        }
        
        .nav-icons {
            display: flex;
            gap: 1.2rem;
            align-items: center;
        }
        
        .nav-icon {
            font-size: 1.3rem;
            color: var(--dark-text);
            transition: all 0.3s ease;
            cursor: pointer;
            position: relative;
        }
        
        .nav-icon:hover {
            color: var(--primary-color);
            transform: scale(1.1);
        }
        
        .cart-badge {
            position: absolute;
            top: -8px;
            right: -8px;
            background: var(--primary-color);
            color: white;
            border-radius: 50%;
            width: 18px;
            height: 18px;
            font-size: 0.7rem;
            display: flex;
            align-items: center;
            justify-content: center;
        }
        
        /* User Account Dropdown */
        .user-dropdown-wrapper {
            position: relative;
        }
        
        .user-dropdown {
            position: absolute;
            top: calc(100% + 1rem);
            right: 0;
            background: white;
            border-radius: 15px;
            box-shadow: 0 10px 40px rgba(0, 0, 0, 0.15);
            padding: 0.5rem 0;
            min-width: 220px;
            opacity: 0;
            visibility: hidden;
            pointer-events: none;
            transition: all 0.3s ease;
            z-index: 1000;
        }
        
        .user-dropdown-wrapper:hover .user-dropdown,
        .user-dropdown-wrapper.active .user-dropdown {
            opacity: 1;
            visibility: visible;
            pointer-events: auto;
            top: calc(100% + 0.5rem);
        }
        
        .user-dropdown-item {
            display: flex;
            align-items: center;
            gap: 0.8rem;
            padding: 0.8rem 1.5rem;
            color: var(--dark-text);
            text-decoration: none;
            transition: all 0.3s ease;
            font-size: 0.95rem;
        }
        
        .user-dropdown-item i {
            font-size: 1.1rem;
            width: 20px;
            text-align: center;
        }
        
        .user-dropdown-item:hover {
            background: var(--light-bg);
            color: var(--primary-color);
        }
        
        .user-dropdown-divider {
            height: 1px;
            background: #eee;
            margin: 0.5rem 0;
        }
        
        .user-dropdown-item.logout {
            color: #e74c3c;
        }
        
        .user-dropdown-item.logout:hover {
            background: #fee;
            color: #c0392b;
        }
        
        /* Hero Section */
        .hero-section {
            position: relative;
            height: 90vh;
            background: linear-gradient(135deg, var(--pastel-purple) 0%, var(--pastel-blue) 100%);
            overflow: hidden;
            display: flex;
            align-items: center;
        }
        
        .hero-content {
            position: relative;
            z-index: 2;
        }
        
        .hero-title {
            font-family: 'Playfair Display', serif;
            font-size: 4rem;
            font-weight: 700;
            line-height: 1.2;
            margin-bottom: 1.5rem;
            animation: fadeInUp 1s ease;
        }
        
        .hero-subtitle {
            font-size: 1.3rem;
            color: var(--dark-text);
            margin-bottom: 2rem;
            animation: fadeInUp 1.2s ease;
        }
        
        .hero-image {
            position: absolute;
            right: 0;
            top: 50%;
            transform: translateY(-50%);
            width: 50%;
            height: 100%;
            object-fit: cover;
            animation: fadeInRight 1.5s ease;
        }
        
        .btn-primary-custom {
            background: linear-gradient(135deg, var(--primary-color), var(--secondary-color));
            border: none;
            padding: 1rem 3rem;
            font-size: 1.1rem;
            font-weight: 600;
            border-radius: 50px;
            color: white;
            transition: all 0.3s ease;
            box-shadow: 0 10px 30px rgba(255, 107, 157, 0.3);
        }
        
        .btn-primary-custom:hover {
            transform: translateY(-3px);
            box-shadow: 0 15px 40px rgba(255, 107, 157, 0.4);
            background: linear-gradient(135deg, var(--secondary-color), var(--primary-color));
        }
        
        /* Category Section */
        .category-section {
            padding: 5rem 0;
            background: var(--light-bg);
        }
        
        .section-title {
            font-family: 'Playfair Display', serif;
            font-size: 2.5rem;
            font-weight: 700;
            text-align: center;
            margin-bottom: 3rem;
            position: relative;
        }
        
        .section-title::after {
            content: '';
            position: absolute;
            bottom: -15px;
            left: 50%;
            transform: translateX(-50%);
            width: 80px;
            height: 4px;
            background: linear-gradient(90deg, var(--primary-color), var(--accent-color));
            border-radius: 2px;
        }
        
        .category-card {
            background: white;
            border-radius: 20px;
            overflow: hidden;
            box-shadow: 0 5px 20px rgba(0, 0, 0, 0.08);
            transition: all 0.3s ease;
            cursor: pointer;
            height: 300px;
            position: relative;
        }
        
        .category-card:hover {
            transform: translateY(-10px);
            box-shadow: 0 15px 40px rgba(0, 0, 0, 0.15);
        }
        
        .category-image {
            width: 100%;
            height: 100%;
            object-fit: cover;
            transition: transform 0.5s ease;
        }
        
        .category-card:hover .category-image {
            transform: scale(1.1);
        }
        
        .category-overlay {
            position: absolute;
            bottom: 0;
            left: 0;
            right: 0;
            background: linear-gradient(to top, rgba(0, 0, 0, 0.7), transparent);
            padding: 2rem;
            color: white;
        }
        
        .category-name {
            font-size: 1.5rem;
            font-weight: 600;
            margin: 0;
        }
        
        /* Products Section */
        .products-section {
            padding: 5rem 0;
        }
        
        .product-card {
            background: white;
            border-radius: 20px;
            overflow: hidden;
            box-shadow: 0 5px 20px rgba(0, 0, 0, 0.08);
            transition: all 0.3s ease;
            margin-bottom: 2rem;
        }
        
        .product-card:hover {
            transform: translateY(-10px);
            box-shadow: 0 15px 40px rgba(0, 0, 0, 0.15);
        }
        
        .product-image-wrapper {
            position: relative;
            overflow: hidden;
            height: 350px;
        }
        
        .product-image {
            width: 100%;
            height: 100%;
            object-fit: cover;
            transition: transform 0.5s ease;
        }
        
        .product-card:hover .product-image {
            transform: scale(1.1);
        }
        
        .product-badge {
            position: absolute;
            top: 15px;
            left: 15px;
            background: var(--primary-color);
            color: white;
            padding: 0.5rem 1rem;
            border-radius: 20px;
            font-size: 0.85rem;
            font-weight: 600;
        }
        
        .product-actions {
            position: absolute;
            top: 15px;
            right: 15px;
            display: flex;
            flex-direction: column;
            gap: 0.5rem;
            opacity: 0;
            transform: translateX(20px);
            transition: all 0.3s ease;
        }
        
        .product-card:hover .product-actions {
            opacity: 1;
            transform: translateX(0);
        }
        
        .action-btn {
            width: 40px;
            height: 40px;
            background: white;
            border: none;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            cursor: pointer;
            transition: all 0.3s ease;
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.1);
        }
        
        .action-btn:hover {
            background: var(--primary-color);
            color: white;
            transform: scale(1.1);
        }
        
        .product-info {
            padding: 1.5rem;
        }
        
        .product-name {
            font-size: 1.1rem;
            font-weight: 600;
            margin-bottom: 0.5rem;
            color: var(--dark-text);
        }
        
        .product-rating {
            color: #FFC107;
            margin-bottom: 0.8rem;
        }
        
        .product-price {
            display: flex;
            align-items: center;
            gap: 1rem;
            margin-bottom: 1rem;
        }
        
        .current-price {
            font-size: 1.5rem;
            font-weight: 700;
            color: var(--primary-color);
        }
        
        .old-price {
            font-size: 1.1rem;
            color: #999;
            text-decoration: line-through;
        }
        
        .add-to-cart-btn {
            width: 100%;
            background: linear-gradient(135deg, var(--primary-color), var(--secondary-color));
            border: none;
            padding: 0.8rem;
            border-radius: 10px;
            color: white;
            font-weight: 600;
            transition: all 0.3s ease;
        }
        
        .add-to-cart-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 10px 25px rgba(255, 107, 157, 0.3);
        }
        
        /* Promo Banner */
        .promo-banner {
            background: linear-gradient(135deg, var(--pastel-yellow) 0%, var(--accent-color) 100%);
            padding: 5rem 0;
            margin: 3rem 0;
            position: relative;
            overflow: hidden;
        }
        
        .promo-content {
            position: relative;
            z-index: 2;
        }
        
        .promo-title {
            font-family: 'Playfair Display', serif;
            font-size: 3rem;
            font-weight: 700;
            margin-bottom: 1rem;
        }
        
        .promo-text {
            font-size: 1.3rem;
            margin-bottom: 2rem;
        }
        
        /* Reviews Section */
        .reviews-section {
            padding: 5rem 0;
            background: var(--light-bg);
        }
        
        .review-card {
            background: white;
            border-radius: 20px;
            padding: 2rem;
            box-shadow: 0 5px 20px rgba(0, 0, 0, 0.08);
            transition: all 0.3s ease;
            height: 100%;
        }
        
        .review-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.12);
        }
        
        .reviewer-info {
            display: flex;
            align-items: center;
            gap: 1rem;
            margin-bottom: 1rem;
        }
        
        .reviewer-avatar {
            width: 60px;
            height: 60px;
            border-radius: 50%;
            object-fit: cover;
        }
        
        .reviewer-name {
            font-weight: 600;
            margin: 0;
        }
        
        .review-rating {
            color: #FFC107;
        }
        
        .review-text {
            color: #666;
            line-height: 1.6;
        }
        
        /* Footer */
        .footer {
            background: linear-gradient(135deg, #2C3E50 0%, #34495E 100%);
            color: white;
            padding: 4rem 0 2rem;
        }
        
        .footer-title {
            font-size: 1.3rem;
            font-weight: 600;
            margin-bottom: 1.5rem;
        }
        
        .footer-links {
            list-style: none;
            padding: 0;
        }
        
        .footer-links li {
            margin-bottom: 0.8rem;
        }
        
        .footer-links a {
            color: rgba(255, 255, 255, 0.8);
            text-decoration: none;
            transition: all 0.3s ease;
        }
        
        .footer-links a:hover {
            color: var(--primary-color);
            padding-left: 5px;
        }
        
        .newsletter-form {
            display: flex;
            gap: 0.5rem;
            margin-top: 1rem;
        }
        
        .newsletter-input {
            flex: 1;
            padding: 0.8rem 1.2rem;
            border: none;
            border-radius: 25px;
            outline: none;
        }
        
        .newsletter-btn {
            background: var(--primary-color);
            border: none;
            padding: 0.8rem 2rem;
            border-radius: 25px;
            color: white;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
        }
        
        .newsletter-btn:hover {
            background: var(--secondary-color);
            transform: translateY(-2px);
        }
        
        .social-icons {
            display: flex;
            gap: 1rem;
            margin-top: 1.5rem;
        }
        
        .social-icon {
            width: 45px;
            height: 45px;
            background: rgba(255, 255, 255, 0.1);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            font-size: 1.2rem;
            transition: all 0.3s ease;
            cursor: pointer;
        }
        
        .social-icon:hover {
            background: var(--primary-color);
            transform: translateY(-5px);
        }
        
        .footer-bottom {
            border-top: 1px solid rgba(255, 255, 255, 0.1);
            margin-top: 3rem;
            padding-top: 2rem;
            text-align: center;
            color: rgba(255, 255, 255, 0.6);
        }
        
        /* Animations */
        @keyframes fadeInUp {
            from {
                opacity: 0;
                transform: translateY(30px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }
        
        @keyframes fadeInRight {
            from {
                opacity: 0;
                transform: translateX(50px);
            }
            to {
                opacity: 1;
                transform: translateX(0);
            }
        }
        
        /* Responsive */
        @media (max-width: 768px) {
            .hero-title {
                font-size: 2.5rem;
            }
            
            .hero-image {
                opacity: 0.3;
                width: 100%;
            }
            
            .section-title {
                font-size: 2rem;
            }
            
            .promo-title {
                font-size: 2rem;
            }
        }
    </style>
</head>
<body>
    <!-- Header -->
    <nav class="navbar navbar-expand-lg fixed-top">
        <div class="container">
            <a class="navbar-brand" href="#">FashionStore</a>
            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
                <span class="navbar-toggler-icon"></span>
            </button>
            <div class="collapse navbar-collapse" id="navbarNav">
                <ul class="navbar-nav mx-auto">
                    <li class="nav-item">
                        <a class="nav-link" href="#">Trang chủ</a>
                    </li>
                    <li class="nav-item dropdown">
                        <a class="nav-link" href="#products">Sản phẩm <i class="bi bi-chevron-down ms-1" style="font-size: 0.8rem;"></i></a>
                        <div class="mega-dropdown">
                            <div class="row">
                                <div class="col-md-4">
                                    <div class="dropdown-category">
                                        <h4 class="category-title">
                                            <i class="bi bi-bag"></i>
                                            Quần
                                        </h4>
                                        <ul class="brand-list">
                                            <li class="brand-item"><a href="#" class="brand-link">Adidas</a></li>
                                            <li class="brand-item"><a href="#" class="brand-link">Nike</a></li>
                                            <li class="brand-item"><a href="#" class="brand-link">Puma</a></li>
                                            <li class="brand-item"><a href="#" class="brand-link">Levi's</a></li>
                                            <li class="brand-item"><a href="#" class="brand-link">Uniqlo</a></li>
                                            <li class="brand-item"><a href="#" class="brand-link">Zara</a></li>
                                        </ul>
                                    </div>
                                </div>
                                <div class="col-md-4">
                                    <div class="dropdown-category">
                                        <h4 class="category-title">
                                            <i class="bi bi-person"></i>
                                            Áo
                                        </h4>
                                        <ul class="brand-list">
                                            <li class="brand-item"><a href="#" class="brand-link">Adidas</a></li>
                                            <li class="brand-item"><a href="#" class="brand-link">Nike</a></li>
                                            <li class="brand-item"><a href="#" class="brand-link">Puma</a></li>
                                            <li class="brand-item"><a href="#" class="brand-link">H&M</a></li>
                                            <li class="brand-item"><a href="#" class="brand-link">Uniqlo</a></li>
                                            <li class="brand-item"><a href="#" class="brand-link">Gucci</a></li>
                                        </ul>
                                    </div>
                                </div>
                                <div class="col-md-4">
                                    <div class="dropdown-category">
                                        <h4 class="category-title">
                                            <i class="bi bi-watch"></i>
                                            Phụ kiện
                                        </h4>
                                        <a href="#" class="simple-category">Túi xách</a>
                                        <a href="#" class="simple-category">Giày dép</a>
                                        <a href="#" class="simple-category">Mũ nón</a>
                                        <a href="#" class="simple-category">Kính mắt</a>
                                        <a href="#" class="simple-category">Đồng hồ</a>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="#new">Hàng mới</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="#promo">Khuyến mãi</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="#about">Giới thiệu</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="#contact">Liên hệ</a>
                    </li>
                </ul>
                <div class="nav-icons">
                    <i class="bi bi-search nav-icon"></i>
                    <div style="position: relative;">
                        <i class="bi bi-cart3 nav-icon"></i>
                        <span class="cart-badge">3</span>
                    </div>
                    <div class="user-dropdown-wrapper">
                        <i class="bi bi-person nav-icon"></i>
                        <div class="user-dropdown">
                            <a href="#" class="user-dropdown-item">
                                <i class="bi bi-person-circle"></i>
                                <span>Thông tin tài khoản</span>
                            </a>
                            <a href="#" class="user-dropdown-item">
                                <i class="bi bi-box-seam"></i>
                                <span>Đơn hàng của tôi</span>
                            </a>
                            <a href="#" class="user-dropdown-item">
                                <i class="bi bi-heart"></i>
                                <span>Sản phẩm yêu thích</span>
                            </a>
                            <a href="#" class="user-dropdown-item">
                                <i class="bi bi-gear"></i>
                                <span>Cài đặt</span>
                            </a>
                            <div class="user-dropdown-divider"></div>
                            <a href="#" class="user-dropdown-item logout">
                                <i class="bi bi-box-arrow-right"></i>
                                <span>Đăng xuất</span>
                            </a>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </nav>

    <!-- Hero Section -->
    <section class="hero-section">
        <div class="container">
            <div class="row">
                <div class="col-lg-6 hero-content">
                    <h1 class="hero-title">Phong Cách<br>Của Riêng Bạn</h1>
                    <p class="hero-subtitle">Khám phá bộ sưu tập thời trang mới nhất dành cho giới trẻ. Trendy, chất lượng và giá cả phải chăng.</p>
                    <button class="btn btn-primary-custom">Mua Ngay <i class="bi bi-arrow-right ms-2"></i></button>
                </div>
            </div>
        </div>
        <img src="https://images.unsplash.com/photo-1483985988355-763728e1935b?w=800" alt="Fashion Model" class="hero-image">
    </section>

    <!-- Categories Section -->
    <section class="category-section" id="categories">
        <div class="container">
            <h2 class="section-title">Danh Mục Nổi Bật</h2>
            <div class="row g-4">
                <div class="col-lg-3 col-md-6">
                    <div class="category-card">
                        <img src="https://images.unsplash.com/photo-1521572163474-6864f9cf17ab?w=400" alt="Áo Thun" class="category-image">
                        <div class="category-overlay">
                            <h3 class="category-name">Áo Thun</h3>
                        </div>
                    </div>
                </div>
                <div class="col-lg-3 col-md-6">
                    <div class="category-card">
                        <img src="https://images.unsplash.com/photo-1556821840-3a63f95609a7?w=400" alt="Áo Hoodie" class="category-image">
                        <div class="category-overlay">
                            <h3 class="category-name">Áo Hoodie</h3>
                        </div>
                    </div>
                </div>
                <div class="col-lg-3 col-md-6">
                    <div class="category-card">
                        <img src="https://images.unsplash.com/photo-1542272604-787c3835535d?w=400" alt="Quần Jean" class="category-image">
                        <div class="category-overlay">
                            <h3 class="category-name">Quần Jean</h3>
                        </div>
                    </div>
                </div>
                <div class="col-lg-3 col-md-6">
                    <div class="category-card">
                        <img src="https://images.unsplash.com/photo-1492707892479-7bc8d5a4ee93?w=400" alt="Phụ Kiện" class="category-image">
                        <div class="category-overlay">
                            <h3 class="category-name">Phụ Kiện</h3>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- Products Section -->
    <section class="products-section" id="products">
        <div class="container">
            <h2 class="section-title">Sản Phẩm Bán Chạy</h2>
            <div class="row">
                <div class="col-lg-3 col-md-6">
                    <div class="product-card">
                        <div class="product-image-wrapper">
                            <img src="https://images.unsplash.com/photo-1503342217505-b0a15ec3261c?w=400" alt="Product" class="product-image">
                            <span class="product-badge">NEW</span>
                            <div class="product-actions">
                                <button class="action-btn"><i class="bi bi-heart"></i></button>
                                <button class="action-btn"><i class="bi bi-eye"></i></button>
                            </div>
                        </div>
                        <div class="product-info">
                            <h3 class="product-name">Áo Thun Basic Trắng</h3>
                            <div class="product-rating">
                                <i class="bi bi-star-fill"></i>
                                <i class="bi bi-star-fill"></i>
                                <i class="bi bi-star-fill"></i>
                                <i class="bi bi-star-fill"></i>
                                <i class="bi bi-star-half"></i>
                                <span class="ms-2">(4.5)</span>
                            </div>
                            <div class="product-price">
                                <span class="current-price">299.000đ</span>
                                <span class="old-price">399.000đ</span>
                            </div>
                            <button class="add-to-cart-btn"><i class="bi bi-cart-plus me-2"></i>Thêm vào giỏ</button>
                        </div>
                    </div>
                </div>
                <div class="col-lg-3 col-md-6">
                    <div class="product-card">
                        <div class="product-image-wrapper">
                            <img src="https://images.unsplash.com/photo-1515886657613-9f3515b0c78f?w=400" alt="Product" class="product-image">
                            <span class="product-badge">HOT</span>
                            <div class="product-actions">
                                <button class="action-btn"><i class="bi bi-heart"></i></button>
                                <button class="action-btn"><i class="bi bi-eye"></i></button>
                            </div>
                        </div>
                        <div class="product-info">
                            <h3 class="product-name">Áo Hoodie Oversize</h3>
                            <div class="product-rating">
                                <i class="bi bi-star-fill"></i>
                                <i class="bi bi-star-fill"></i>
                                <i class="bi bi-star-fill"></i>
                                <i class="bi bi-star-fill"></i>
                                <i class="bi bi-star-fill"></i>
                                <span class="ms-2">(5.0)</span>
                            </div>
                            <div class="product-price">
                                <span class="current-price">499.000đ</span>
                                <span class="old-price">699.000đ</span>
                            </div>
                            <button class="add-to-cart-btn"><i class="bi bi-cart-plus me-2"></i>Thêm vào giỏ</button>
                        </div>
                    </div>
                </div>
                <div class="col-lg-3 col-md-6">
                    <div class="product-card">
                        <div class="product-image-wrapper">
                            <img src="https://images.unsplash.com/photo-1542272454315-7ad9f8a1e3e7?w=400" alt="Product" class="product-image">
                            <span class="product-badge">SALE</span>
                            <div class="product-actions">
                                <button class="action-btn"><i class="bi bi-heart"></i></button>
                                <button class="action-btn"><i class="bi bi-eye"></i></button>
                            </div>
                        </div>
                        <div class="product-info">
                            <h3 class="product-name">Quần Jean Skinny</h3>
                            <div class="product-rating">
                                <i class="bi bi-star-fill"></i>
                                <i class="bi bi-star-fill"></i>
                                <i class="bi bi-star-fill"></i>
                                <i class="bi bi-star-fill"></i>
                                <i class="bi bi-star"></i>
                                <span class="ms-2">(4.0)</span>
                            </div>
                            <div class="product-price">
                                <span class="current-price">599.000đ</span>
                                <span class="old-price">899.000đ</span>
                            </div>
                            <button class="add-to-cart-btn"><i class="bi bi-cart-plus me-2"></i>Thêm vào giỏ</button>
                        </div>
                    </div>
                </div>
                <div class="col-lg-3 col-md-6">
                    <div class="product-card">
                        <div class="product-image-wrapper">
                            <img src="https://images.unsplash.com/photo-1591047139829-d91aecb6caea?w=400" alt="Product" class="product-image">
                            <span class="product-badge">NEW</span>
                            <div class="product-actions">
                                <button class="action-btn"><i class="bi bi-heart"></i></button>
                                <button class="action-btn"><i class="bi bi-eye"></i></button>
                            </div>
                        </div>
                        <div class="product-info">
                            <h3 class="product-name">Túi Xách Mini</h3>
                            <div class="product-rating">
                                <i class="bi bi-star-fill"></i>
                                <i class="bi bi-star-fill"></i>
                                <i class="bi bi-star-fill"></i>
                                <i class="bi bi-star-fill"></i>
                                <i class="bi bi-star-half"></i>
                                <span class="ms-2">(4.5)</span>
                            </div>
                            <div class="product-price">
                                <span class="current-price">399.000đ</span>
                                <span class="old-price">549.000đ</span>
                            </div>
                            <button class="add-to-cart-btn"><i class="bi bi-cart-plus me-2"></i>Thêm vào giỏ</button>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- Promo Banner -->
    <section class="promo-banner" id="promo">
        <div class="container">
            <div class="row align-items-center">
                <div class="col-lg-8 promo-content">
                    <h2 class="promo-title">Bộ Sưu Tập Mùa Hè 2026</h2>
                    <p class="promo-text">Giảm giá lên đến 50% cho tất cả sản phẩm mới. Đừng bỏ lỡ cơ hội!</p>
                    <button class="btn btn-primary-custom">Khám Phá Ngay</button>
                </div>
                <div class="col-lg-4 text-center">
                    <img src="https://images.unsplash.com/photo-1490481651871-ab68de25d43d?w=400" alt="Promo" style="max-width: 100%; border-radius: 20px; box-shadow: 0 20px 60px rgba(0,0,0,0.2);">
                </div>
            </div>
        </div>
    </section>

    <!-- Reviews Section -->
    <section class="reviews-section" id="reviews">
        <div class="container">
            <h2 class="section-title">Khách Hàng Nói Gì</h2>
            <div class="row">
                <div class="col-lg-4 col-md-6 mb-4">
                    <div class="review-card">
                        <div class="reviewer-info">
                            <img src="https://i.pravatar.cc/150?img=1" alt="Reviewer" class="reviewer-avatar">
                            <div>
                                <h4 class="reviewer-name">Nguyễn Minh Anh</h4>
                                <div class="review-rating">
                                    <i class="bi bi-star-fill"></i>
                                    <i class="bi bi-star-fill"></i>
                                    <i class="bi bi-star-fill"></i>
                                    <i class="bi bi-star-fill"></i>
                                    <i class="bi bi-star-fill"></i>
                                </div>
                            </div>
                        </div>
                        <p class="review-text">"Sản phẩm chất lượng tuyệt vời, đúng như mô tả. Giao hàng nhanh, đóng gói cẩn thận. Mình rất hài lòng và sẽ ủng hộ shop lâu dài!"</p>
                    </div>
                </div>
                <div class="col-lg-4 col-md-6 mb-4">
                    <div class="review-card">
                        <div class="reviewer-info">
                            <img src="https://i.pravatar.cc/150?img=5" alt="Reviewer" class="reviewer-avatar">
                            <div>
                                <h4 class="reviewer-name">Trần Hoàng Long</h4>
                                <div class="review-rating">
                                    <i class="bi bi-star-fill"></i>
                                    <i class="bi bi-star-fill"></i>
                                    <i class="bi bi-star-fill"></i>
                                    <i class="bi bi-star-fill"></i>
                                    <i class="bi bi-star-half"></i>
                                </div>
                            </div>
                        </div>
                        <p class="review-text">"Thiết kế trẻ trung, hợp thói quen. Giá cả phải chăng so với chất lượng. Dịch vụ chăm sóc khách hàng rất tốt!"</p>
                    </div>
                </div>
                <div class="col-lg-4 col-md-6 mb-4">
                    <div class="review-card">
                        <div class="reviewer-info">
                            <img src="https://i.pravatar.cc/150?img=9" alt="Reviewer" class="reviewer-avatar">
                            <div>
                                <h4 class="reviewer-name">Lê Thu Hà</h4>
                                <div class="review-rating">
                                    <i class="bi bi-star-fill"></i>
                                    <i class="bi bi-star-fill"></i>
                                    <i class="bi bi-star-fill"></i>
                                    <i class="bi bi-star-fill"></i>
                                    <i class="bi bi-star-fill"></i>
                                </div>
                            </div>
                        </div>
                        <p class="review-text">"Mình đã mua rất nhiều sản phẩm ở đây và chưa bao giờ thất vọng. Chất liệu vải mềm mại, form dáng đẹp. Recommend!"</p>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- Footer -->
    <footer class="footer" id="contact">
        <div class="container">
            <div class="row">
                <div class="col-lg-4 mb-4">
                    <h3 class="footer-title">FashionStore</h3>
                    <p>Thời trang trẻ trung, năng động dành cho giới trẻ. Chất lượng - Uy tín - Giá tốt.</p>
                    <div class="social-icons">
                        <div class="social-icon"><i class="bi bi-facebook"></i></div>
                        <div class="social-icon"><i class="bi bi-instagram"></i></div>
                        <div class="social-icon"><i class="bi bi-tiktok"></i></div>
                        <div class="social-icon"><i class="bi bi-youtube"></i></div>
                    </div>
                </div>
                <div class="col-lg-2 col-md-6 mb-4">
                    <h4 class="footer-title">Liên Kết</h4>
                    <ul class="footer-links">
                        <li><a href="#">Trang chủ</a></li>
                        <li><a href="#">Sản phẩm</a></li>
                        <li><a href="#">Khuyến mãi</a></li>
                        <li><a href="#">Giới thiệu</a></li>
                        <li><a href="#">Liên hệ</a></li>
                    </ul>
                </div>
                <div class="col-lg-2 col-md-6 mb-4">
                    <h4 class="footer-title">Hỗ Trợ</h4>
                    <ul class="footer-links">
                        <li><a href="#">Chính sách đổi trả</a></li>
                        <li><a href="#">Hướng dẫn mua hàng</a></li>
                        <li><a href="#">Thanh toán</a></li>
                        <li><a href="#">Vận chuyển</a></li>
                        <li><a href="#">FAQs</a></li>
                    </ul>
                </div>
                <div class="col-lg-4 mb-4">
                    <h4 class="footer-title">Đăng Ký Nhận Tin</h4>
                    <p>Nhận thông tin về sản phẩm mới và ưu đãi đặc biệt</p>
                    <form class="newsletter-form">
                        <input type="email" class="newsletter-input" placeholder="Email của bạn">
                        <button type="submit" class="newsletter-btn">Đăng ký</button>
                    </form>
                </div>
            </div>
            <div class="footer-bottom">
                <p>&copy; 2026 FashionStore. All rights reserved. Designed with <i class="bi bi-heart-fill" style="color: var(--primary-color);"></i> for Gen Z</p>
            </div>
        </div>
    </footer>

    <!-- Bootstrap JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
    
    <script>
        // Navbar scroll effect
        window.addEventListener('scroll', function() {
            const navbar = document.querySelector('.navbar');
            if (window.scrollY > 50) {
                navbar.classList.add('scrolled');
            } else {
                navbar.classList.remove('scrolled');
            }
        });
        
        // Smooth scroll for navigation links
        document.querySelectorAll('a[href^="#"]').forEach(anchor => {
            anchor.addEventListener('click', function (e) {
                const href = this.getAttribute('href');
                // Don't prevent default if it's the products dropdown link
                if (this.closest('.nav-item.dropdown')) {
                    return;
                }
                e.preventDefault();
                const target = document.querySelector(href);
                if (target) {
                    target.scrollIntoView({
                        behavior: 'smooth',
                        block: 'start'
                    });
                }
            });
        });
        
        // Dropdown toggle on click
        const dropdownItem = document.querySelector('.nav-item.dropdown');
        const dropdownLink = dropdownItem.querySelector('.nav-link');
        const megaDropdown = dropdownItem.querySelector('.mega-dropdown');
        
        // Toggle dropdown on click
        dropdownLink.addEventListener('click', function(e) {
            e.preventDefault();
            dropdownItem.classList.toggle('active');
        });
        
        // Close dropdown when mouse leaves both the nav-item and mega-dropdown
        let isOverDropdown = false;
        let isOverNavItem = false;
        
        dropdownItem.addEventListener('mouseenter', function() {
            isOverNavItem = true;
        });
        
        dropdownItem.addEventListener('mouseleave', function() {
            isOverNavItem = false;
            setTimeout(function() {
                if (!isOverNavItem && !isOverDropdown) {
                    dropdownItem.classList.remove('active');
                }
            }, 100);
        });
        
        megaDropdown.addEventListener('mouseenter', function() {
            isOverDropdown = true;
        });
        
        megaDropdown.addEventListener('mouseleave', function() {
            isOverDropdown = false;
            setTimeout(function() {
                if (!isOverNavItem && !isOverDropdown) {
                    dropdownItem.classList.remove('active');
                }
            }, 100);
        });
        
        // Close dropdown when clicking outside
        document.addEventListener('click', function(e) {
            if (!dropdownItem.contains(e.target)) {
                dropdownItem.classList.remove('active');
            }
        });
        
        // User dropdown toggle (similar to products dropdown)
        const userDropdownWrapper = document.querySelector('.user-dropdown-wrapper');
        const userIcon = userDropdownWrapper.querySelector('.nav-icon');
        const userDropdown = userDropdownWrapper.querySelector('.user-dropdown');
        
        // Toggle user dropdown on click
        userIcon.addEventListener('click', function(e) {
            e.stopPropagation();
            userDropdownWrapper.classList.toggle('active');
        });
        
        // Close dropdown when mouse leaves both the wrapper and dropdown
        let isOverUserDropdown = false;
        let isOverUserWrapper = false;
        
        userDropdownWrapper.addEventListener('mouseenter', function() {
            isOverUserWrapper = true;
        });
        
        userDropdownWrapper.addEventListener('mouseleave', function() {
            isOverUserWrapper = false;
            setTimeout(function() {
                if (!isOverUserWrapper && !isOverUserDropdown) {
                    userDropdownWrapper.classList.remove('active');
                }
            }, 100);
        });
        
        userDropdown.addEventListener('mouseenter', function() {
            isOverUserDropdown = true;
        });
        
        userDropdown.addEventListener('mouseleave', function() {
            isOverUserDropdown = false;
            setTimeout(function() {
                if (!isOverUserWrapper && !isOverUserDropdown) {
                    userDropdownWrapper.classList.remove('active');
                }
            }, 100);
        });
        
        // Close user dropdown when clicking outside
        document.addEventListener('click', function(e) {
            if (!userDropdownWrapper.contains(e.target)) {
                userDropdownWrapper.classList.remove('active');
            }
        });
    </script>
</body>
</html>
