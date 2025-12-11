<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>PulseMart - Blog</title>
    <link rel="stylesheet" href="https://pro.fontawesome.com/releases/v5.10.0/css/all.css" />
    <link rel="stylesheet" href="ReviewStyle.css">
    <style>
        /* Custom Styles for This Page */
        #page-header.blog-header {
            background-image: url("img/banner/b17.jpg");
            background-position: center;
            background-size: cover;
            display: flex;
            justify-content: center;
            align-items: center;
            text-align: center;
            flex-direction: column;
            height: 40vh;
            color: white;
        }
        
        #blog {
            display: flex;
            flex-direction: column;
            gap: 40px;
            padding: 60px 80px;
        }
        
        .blog-box {
            display: flex;
            align-items: center;
            gap: 40px;
            padding: 30px;
            border-radius: 10px;
            background: white;
            box-shadow: 0 5px 15px rgba(0,0,0,0.05);
            transition: transform 0.3s, box-shadow 0.3s;
        }
        
        .blog-box:hover {
            transform: translateY(-5px);
            box-shadow: 0 10px 25px rgba(0,0,0,0.1);
        }
        
        .blog-box:nth-child(even) {
            flex-direction: row-reverse;
        }
        
        .blog-img {
            flex: 1;
            position: relative;
        }
        
        .blog-img img {
            width: 100%;
            height: 300px;
            object-fit: cover;
            border-radius: 8px;
        }
        
        .blog-date {
            position: absolute;
            top: 15px;
            right: 15px;
            background: #088178;
            color: white;
            padding: 5px 15px;
            border-radius: 20px;
            font-size: 14px;
        }
        
        .blog-details {
            flex: 1;
        }
        
        .blog-details h4 {
            font-size: 24px;
            margin-bottom: 15px;
            color: #222;
        }
        
        .blog-details p {
            color: #465b52;
            margin-bottom: 20px;
            line-height: 1.6;
        }
        
        .blog-details a {
            color: #222;
            font-weight: 600;
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            gap: 5px;
            transition: color 0.3s;
        }
        
        .blog-details a i {
            font-size: 12px;
        }
        
        .blog-box:hover .blog-details a {
            color: #088178;
        }
        
        @media (max-width: 900px) {
            .blog-box {
                flex-direction: column !important;
            }
            
            .blog-img, .blog-details {
                width: 100%;
            }
        }
    </style>
</head>
<body>
    <!-- Original Header -->
    <section id="header">
        <a href="#"><img src="img/logo.png" class="logo"></a>
        <div>
             <ul id="navbar">
                    <li><a href="GetdisplayServlet">Home</a></li>
                    <li><a href="getshop">Shop</a></li>
                    <li><a class="active"  href="blog.jsp">Blog</a></li>
                    <li><a href="about.jsp">About</a></li>
                    <li><a href="FAQ.jsp">FAQ</a></li>
                    <li><a href="getreview">Review</a></li>
                                <li><a href="UserProfileServlet" class="login-btn"><i class="fas fa-user"></i></a></li>    
<li><a href="Login.jsp" class="login-btn"><i class="fas fa-sign-in-alt"></i> Login</a></li>
                </ul>
        </div>
    </section>

    <!-- Blog Hero with b17 Banner -->
    <section id="page-header" class="blog-header">
        <div class="header-content">
            <h2>#PulseMartBlog</h2>
            <p>Discover the latest fashion trends and styling tips</p>
        </div>
    </section>

    <!-- Blog Posts in Zig-Zag Layout -->
    <section id="blog">
        <!-- Blog Post 1 (Left) -->
        <div class="blog-box">
            <div class="blog-img">
                <img src="img/blog/b1.jpg" alt="Cotton-Jersey Hoodie">
                <span class="blog-date">13/01</span>
            </div>
            <div class="blog-details">
                <h4>The Cotton-Jersey Zip-Up Hoodie</h4>
                <p>Discover how our signature hoodie combines comfort with style for the perfect casual look. Made from premium cotton-jersey fabric, this hoodie offers breathability and durability while maintaining a sleek silhouette.</p>
                <a href="#">CONTINUE READING <i class="fas fa-arrow-right"></i></a>
            </div>
        </div>

        <!-- Blog Post 2 (Right) -->
        <div class="blog-box">
            <div class="blog-img">
                <img src="img/blog/b2.jpg" alt="Styling a Quiff">
                <span class="blog-date">12/04</span>
            </div>
            <div class="blog-details">
                <h4>How to Style a Quiff</h4>
                <p>Learn professional styling tips to achieve the perfect quiff with our premium hair products. We break down the step-by-step process and recommend the best products for different hair types.</p>
                <a href="#">CONTINUE READING <i class="fas fa-arrow-right"></i></a>
            </div>
        </div>

        <!-- Blog Post 3 (Left) -->
        <div class="blog-box">
            <div class="blog-img">
                <img src="img/blog/b3.jpg" alt="Skater Girl Items">
                <span class="blog-date">06/03</span>
            </div>
            <div class="blog-details">
                <h4>Must-Have Skater Girl Items</h4>
                <p>Explore our curated collection of essential skater fashion items that combine style with functionality. From durable sneakers to flexible jeans, we've got everything for the urban skater.</p>
                <a href="#">CONTINUE READING <i class="fas fa-arrow-right"></i></a>
            </div>
        </div>

        <!-- Blog Post 4 (Right) -->
        <div class="blog-box">
            <div class="blog-img">
                <img src="img/blog/b4.jpg" alt="Runway Trends">
                <span class="blog-date">08/02</span>
            </div>
            <div class="blog-details">
                <h4>Runway-Inspired Trends</h4>
                <p>How to incorporate the latest runway trends into your everyday wardrobe with our affordable selections. We translate high-fashion concepts into wearable street style.</p>
                <a href="#">CONTINUE READING <i class="fas fa-arrow-right"></i></a>
            </div>
        </div>

        <!-- Blog Post 5 (Left) -->
        <div class="blog-box">
            <div class="blog-img">
                <img src="img/blog/b5.jpg" alt="Menswear Trends">
                <span class="blog-date">05/01</span>
            </div>
            <div class="blog-details">
                <h4>AW20 Menswear Trends</h4>
                <p>A complete guide to the top menswear trends for Autumn/Winter 2020 and how to wear them. From oversized coats to leather accents, we cover all the season's highlights.</p>
                <a href="#">CONTINUE READING <i class="fas fa-arrow-right"></i></a>
            </div>
        </div>

        <!-- Blog Post 6 (Right) -->
        <div class="blog-box">
            <div class="blog-img">
                <img src="img/blog/b6.jpg" alt="Spring Colors">
                <span class="blog-date">10/03</span>
            </div>
            <div class="blog-details">
                <h4>Spring Color Palettes</h4>
                <p>Explore the trending color combinations for Spring 2023 and how to mix them in your outfits. We showcase complementary pairings and bold statement colors.</p>
                <a href="#">CONTINUE READING <i class="fas fa-arrow-right"></i></a>
            </div>
        </div>
    </section>

    <!-- Pagination -->
    <section id="pagination">
        <a href="#">1</a>
        <a href="#">2</a>
        <a href="#"><i class="fal fa-long-arrow-alt-right"></i></a>
    </section>

    <!-- Original Newsletter Section -->
    <section id="newsletter" class="section-p1 section-m1">
        <div class="newtext">
            <h4>Sign Up For Newsletters</h4>
            <p>Get E-mail updates about our latest shop and <span>special offers</span>.</p>
        </div>
        <div class="form">
            <input type="text" placeholder="Your Email Address">
            <button class="normal">Sign Up</button>
        </div>
    </section>

    <!-- Original Footer -->
    <footer class="section-p1">
        <div class="col">
            <img class="logo" src="img/logo.png" alt="">
            <h4>Contact</h4>
            <p><strong>Address:</strong> SLIIT Malabe Campus, New Kandy Road, Malabe</p>
            <p><strong>Phone:</strong> +94 11 754 4801</p>
            <p><strong>Hours:</strong> 8.00 AM - 19.00 PM Mon-Sat</p>
            <div class="follow">
                <h4>Follow us</h4>
                <div class="icon">
                    <i class="fab fa-facebook-f"></i>
                    <i class="fab fa-twitter"></i>
                    <i class="fab fa-instagram"></i>
                    <i class="fab fa-pinterest-p"></i>
                    <i class="fab fa-youtube"></i>
                </div>
            </div>
        </div>

        <div class="col">
            <h4>About</h4>
            <a href="#">About us</a>
            <a href="#">Delivery Information</a>
            <a href="#">Privacy Policy</a>
            <a href="#">Terms & Conditions</a>
            <a href="#">Contact us</a>
        </div>

        <div class="col">
            <h4>My Account</h4>
            <a href="#">Sign In</a>
            <a href="#">View Cart</a>
            <a href="#">My Wishlist</a>
            <a href="#">Track My Order</a>
            <a href="#">Help</a>
        </div>

        <div class="col install">
            <h4>Install App</h4>
            <p>From App Store or Google Play</p>
            <div class="row">
                <img src="img/pay/app.jpg" alt="">
                <img src="img/pay/play.jpg" alt="">
            </div>
            <p>Secured Payment Gateways</p>
            <img src="img/pay/pay.png" alt="">
        </div>

        <div class="copyright">
            <p>© 2025, PulseMart - All Rights Reserved</p>
        </div>
    </footer>

    <script src="ReviewScript.js"></script>
</body>
</html>