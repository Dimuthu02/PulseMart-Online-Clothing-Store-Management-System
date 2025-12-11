<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>PulseMart - About Us</title>
    <link rel="stylesheet" href="https://pro.fontawesome.com/releases/v5.10.0/css/all.css" />
    <link rel="stylesheet" href="ReviewStyle.css">
    <style>
        /* Custom Styles for About Page */
        #page-header.about-header {
            background-image: url("img/back.jpg");
            background-position: 30% center;
            background-size: cover;
            display: flex;
            justify-content: flex-start;
            align-items: center;
            text-align: left;
            flex-direction: column;
            height: 40vh;
            padding-left: 80px;
        }
        
        #page-header.about-header h2,
        #page-header.about-header p {
            color: #000;
            text-shadow: none;
            align-self: flex-start;
        }
        
        #about-head {
            display: flex;
            gap: 40px;
            align-items: center;
            padding: 80px;
        }
        
        #about-head img {
            width: 45%;
            border-radius: 10px;
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
        }
        
        #about-head div {
            width: 55%;
        }
        
        /* Team Section */
        #team {
            padding: 40px 80px;
            text-align: center;
            background: #f9f9f9;
        }
        
        #team h2 {
            margin-bottom: 30px;
            font-size: 36px;
            color: #222;
        }
        
        .team-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 30px;
            margin-top: 30px;
        }
        
        .team-member {
            background: white;
            padding: 30px 20px;
            border-radius: 10px;
            box-shadow: 0 5px 15px rgba(0,0,0,0.05);
            transition: transform 0.3s;
        }
        
        .team-member:hover {
            transform: translateY(-10px);
        }
        
        .team-member img {
            width: 150px;
            height: 150px;
            border-radius: 50%;
            object-fit: cover;
            margin-bottom: 15px;
            border: 3px solid #088178;
        }
        
        .team-member h4 {
            margin: 10px 0 5px;
            color: #222;
        }
        
        .team-member p {
            color: #088178;
            font-size: 14px;
        }
    </style>
</head>
<body>
    <!-- Original Header -->
    <section id="header">
        <a href="#"><img src="img/logo.png" class="logo"></a>
        <div>
             <ul id="navbar">
                    <li><a  href="GetdisplayServlet">Home</a></li>
                    <li><a href="getshop">Shop</a></li>
                    <li><a href="blog.jsp">Blog</a></li>
                    <li><a class="active" href="about.jsp">About</a></li>
                    <li><a href="FAQ.jsp">FAQ</a></li>
                    <li><a href="getreview">Review</a></li>

                                <li><a href="UserProfileServlet" class="login-btn"><i class="fas fa-user"></i></a></li>    
<li><a href="Login.jsp" class="login-btn"><i class="fas fa-sign-in-alt"></i> Login</a></li>
                </ul>
        </div>
    </section>

    <!-- About Hero with back.jpg Banner -->
    <section id="page-header" class="about-header">
        <h2>#KnowUs</h2>
        <p>Learn more about our story and mission</p>
    </section>

    <!-- About Content Section -->
    <section id="about-head">
        <img src="img/about/team-office.jpg" alt="Our Office"> <!-- Replaced a6.png with team-office.jpg -->
        <div>
            <h2>Who We Are?</h2>
            <p>PulseMart is a leading online fashion retailer dedicated to bringing you the latest trends at affordable prices. Founded in 2015, we've grown from a small startup to one of the most trusted names in e-commerce fashion. Our mission is to make high-quality fashion accessible to everyone without compromising on style or breaking the bank.</p>
            <abbr title="PulseMart">We work with top designers and manufacturers to bring you exclusive collections you won't find anywhere else.</abbr>
            
            <br><br>
            
            <div class="marquee">
                <span>Free shipping on orders over Rs.5000 | 30-day return policy | 24/7 customer support</span>
            </div>
        </div>
    </section>

    <!-- Team Section -->
    <section id="team">
        <h2>Meet Our Team</h2>
        <div class="team-grid">
            <!-- Team Member 1 -->
            <div class="team-member">
                <img src="img/team/ceo.jpg" alt="Oshan Brandigampola">
                <h4>Oshan Brandigampola</h4>
                <p>CEO & Founder</p>
            </div>
            
            <!-- Team Member 2 -->
            <div class="team-member">
                <img src="img/team/Dimuthu.jpg" alt="Dimuthu Karunarathne">
                <h4>Dimuthu Karunarathne</h4>
                <p>Head Designer</p>
            </div>
            
            <!-- Team Member 3 -->
            <div class="team-member">
                <img src="img/team/marketing.jpg" alt="Sathnidhu Wijesekara">
                <h4>Sathnidhu Wijesekara</h4>
                <p>Marketing Director</p>
            </div>
            
            <!-- Team Member 4 -->
            <div class="team-member">
                <img src="img/team/customer-service.jpg" alt="Yasira Heshan">
                <h4>Yasira Heshan</h4>
                <p>Customer Experience</p>
            </div>
        </div>
    </section>

    <!-- App Section -->
    <section id="about-app" class="section-p1">
        <h1>Download Our <a href="#">App</a></h1>
        <div class="video">
            <video autoplay muted loop src="img/about/app-preview.mp4"></video>
        </div>
    </section>

    <!-- Features Section -->
    <section id="feature" class="section-p1">
        <div class="fe-box">
            <img src="img/features/f1.png" alt="Free Shipping">
            <h6>Free Shipping</h6>
        </div>
        <div class="fe-box">
            <img src="img/features/f2.png" alt="Online Order">
            <h6>Online Order</h6>
        </div>
        <div class="fe-box">
            <img src="img/features/f3.png" alt="Save Money">
            <h6>Save Money</h6>
        </div>
        <div class="fe-box">
            <img src="img/features/f4.png" alt="Promotions">
            <h6>Promotions</h6>
        </div>
        <div class="fe-box">
            <img src="img/features/f5.png" alt="24/7 Support">
            <h6>24/7 Support</h6>
        </div>
        <div class="fe-box">
            <img src="img/features/f6.png" alt="Happy Sell">
            <h6>Happy Sell</h6>
        </div>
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