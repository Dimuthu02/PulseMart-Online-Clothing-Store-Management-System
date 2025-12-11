<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    
    <%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
    
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>PulseMart - Reviews</title>
    <link rel="stylesheet" href="https://pro.fontawesome.com/releases/v5.10.0/css/all.css" />
    <link rel="stylesheet" href="ReviewStyle.css">
    <style>
        /* Custom styles for reviews page */
        #page-header.reviews-header {
            background-image: url("img/banner/b19.jpg");
            background-position: center;
            background-size: cover;
            height: 40vh;
            display: flex;
            flex-direction: column;
            justify-content: center;
            align-items: center;
            text-align: center;
            color: white;
        }
        
        #page-header.reviews-header h2 {
            font-size: 46px;
            margin-bottom: 15px;
            color: white;
        }
        
        #page-header.reviews-header p {
            font-size: 18px;
            color: white;
        }
        
        #reviews {
            padding: 80px 0;
        }
        
        .reviews-container {
            max-width: 1200px;
            margin: 0 auto;
            padding: 0 20px;
        }
        
        .reviews-header {
            text-align: center;
            margin-bottom: 50px;
            position: relative;
        }
        
        .reviews-header h2 {
            font-size: 36px;
            color: #222;
            margin-bottom: 15px;
        }
        
        .reviews-header p {
            color: #465b52;
            max-width: 700px;
            margin: 0 auto;
        }
        
        .add-review-btn {
            position: absolute;
            top: 0;
            right: 20px;
            background: #088178;
            color: white;
            border: none;
            padding: 10px 20px;
            border-radius: 4px;
            cursor: pointer;
            font-weight: 600;
            transition: all 0.3s ease;
        }
        
        .add-review-btn:hover {
            background: #065f5a;
            transform: translateY(-2px);
        }
        
        .review-filters {
            display: flex;
            justify-content: center;
            gap: 15px;
            margin-bottom: 30px;
            flex-wrap: wrap;
        }
        
        .filter-btn {
            padding: 8px 20px;
            background: #f3f3f3;
            border: none;
            border-radius: 20px;
            cursor: pointer;
            transition: all 0.3s ease;
        }
        
        .filter-btn:hover, .filter-btn.active {
            background: #088178;
            color: white;
        }
        
        .review-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(350px, 1fr));
            gap: 30px;
        }
        
        .review-card {
            background: white;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 5px 15px rgba(0,0,0,0.05);
            transition: transform 0.3s ease;
        }
        
        .review-card:hover {
            transform: translateY(-5px);
        }
        
        .review-header {
            margin-bottom: 20px;
        }
        
        .reviewer-info h4 {
            font-size: 18px;
            margin-bottom: 5px;
            color: #222;
        }
        
        .review-product {
            font-size: 14px;
            color: #088178;
            margin-bottom: 5px;
        }
        
        .review-stars {
            color: rgb(243, 181, 25);
            font-size: 14px;
            margin-bottom: 10px;
        }
        
        .review-content {
            color: #465b52;
            line-height: 1.6;
            margin-bottom: 15px;
        }
        
        .review-actions {
            display: flex;
            gap: 15px;
            margin-top: 20px;
        }
        
        .helpful-btn {
            display: flex;
            align-items: center;
            gap: 5px;
            background: #f3f3f3;
            border: none;
            padding: 5px 15px;
            border-radius: 20px;
            cursor: pointer;
            transition: all 0.3s ease;
        }
        
        .helpful-btn:hover {
            background: #e0e0e0;
        }
        
        .pagination {
            display: flex;
            justify-content: center;
            margin-top: 50px;
            gap: 10px;
        }
        
        .pagination a {
            display: inline-block;
            padding: 10px 18px;
            background: #088178;
            color: white;
            text-decoration: none;
            border-radius: 4px;
            font-weight: 600;
            transition: all 0.3s ease;
        }
        
        .pagination a:hover {
            background: #065f5a;
            transform: translateY(-2px);
        }
        
        @media (max-width: 768px) {
            .review-grid {
                grid-template-columns: 1fr;
            }
            
            #page-header.reviews-header h2 {
                font-size: 36px;
            }
            
            .add-review-btn {
                position: static;
                margin-top: 20px;
            }
        }
    </style>
</head>
<body>
    <section id="header">
        <a href="#"><img src="img/logo.png" class="logo" alt="PulseMart"></a>
        <div>
                 <ul id="navbar">
                    <li><a  href="GetdisplayServlet">Home</a></li>
                    <li><a href="getshop">Shop</a></li>
                    <li><a href="blog.jsp">Blog</a></li>
                    <li><a href="about.jsp">About</a></li>
                    <li><a href="FAQ.jsp">FAQ</a></li>
                    <li><a class="active" href="getreview">Review</a></li>
                   
                                <li><a href="UserProfileServlet" class="login-btn"><i class="fas fa-user"></i></a></li>    
<li><a href="Login.jsp" class="login-btn"><i class="fas fa-sign-in-alt"></i> Login</a></li>
                </ul>
                
        </div>
    </section>

    <section id="page-header" class="reviews-header">
        <h2>#CustomerReviews</h2>
        <p>Read what our customers say about our products</p>
    </section>

    <section id="reviews" class="section-p1">
        <div class="reviews-container">
            <div class="reviews-header">
                <h2>Customer Reviews</h2>
                <p>We value our customers' feedback. Here's what they have to say about their shopping experience with us.</p>
                <button class="add-review-btn" onclick="window.location.href='ReviewInsert.jsp'">
                    <i class="fas fa-plus"></i> Add Review
                </button>
            </div>
            
            <div class="review-filters">
                <button class="filter-btn active">All Reviews</button>
                <button class="filter-btn">5 Stars</button>
                <button class="filter-btn">4 Stars</button>
                <button class="filter-btn">3 Stars</button>
                <button class="filter-btn">With Photos</button>
            </div>
            
            
            
                 <c:forEach var="review" items="${allreviews}">  
            <div class="review-grid">
                <!-- Review 1 -->
                <div class="review-card">
                    <div class="review-header">
                        <div class="reviewer-info">
                            <h4>${review.customer_name}</h4>
                            <p class="review-product">${review.item_name}</p>
                            <div class="review-stars">
                                <i class="fas fa-star"></i>
                                <i class="fas fa-star"></i>
                                <i class="fas fa-star"></i>
                                <i class="fas fa-star"></i>
                                <i class="fas fa-star"></i>
                            </div>
                        </div>
                    </div>
                    <div class="review-content">
                        <p>${review.review_text} </p>
                    </div>
                  
                </div>
            
              </c:forEach>
            
            
            
             
         
            
            
            
            
       
                <!-- Review 2 -->
                <div class="review-card">
                    <div class="review-header">
                        <div class="reviewer-info">
                            <h4>Sarah Johnson</h4>
                            <p class="review-product">Autumn Long Sleeve Shirt</p>
                            <div class="review-stars">
                                <i class="fas fa-star"></i>
                                <i class="fas fa-star"></i>
                                <i class="fas fa-star"></i>
                                <i class="fas fa-star"></i>
                                <i class="fas fa-star-half-alt"></i>
                            </div>
                        </div>
                    </div>
                    <div class="review-content">
                        <p>Great quality shirt for the price. The fabric is soft and the stitching is well done. The only reason I'm not giving 5 stars is that the color was slightly different than shown in the pictures, but still very nice.</p>
                    </div>
                    
                </div>
                
                <!-- Review 3 -->
                <div class="review-card">
                    <div class="review-header">
                        <div class="reviewer-info">
                            <h4>Michael Brown</h4>
                            <p class="review-product">Harajuku Striped Shirt</p>
                            <div class="review-stars">
                                <i class="fas fa-star"></i>
                                <i class="fas fa-star"></i>
                                <i class="fas fa-star"></i>
                                <i class="fas fa-star"></i>
                                <i class="fas fa-star"></i>
                            </div>
                        </div>
                    </div>
                    <div class="review-content">
                        <p>This shirt exceeded my expectations! The fabric is high quality and the fit is perfect. I've received so many compliments when wearing it. Will definitely be purchasing more items from PulseMart.</p>
                        <div class="review-photo">
                            <img src="img/reviews/review-photo1.jpg" alt="Product photo" style="max-width: 100%; margin-top: 15px; border-radius: 5px;">
                        </div>
                    </div>
                    
                </div>
            </div>
            
            <div class="pagination">
                <a href="#">&laquo; Previous</a>
                <a href="#" class="active">1</a>
                <a href="#">2</a>
                <a href="#">3</a>
                <a href="#">Next &raquo;</a>
            </div>
        </div>
    </section>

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

    <script src="js/ReviewScript.js"></script>
    <script>
        // Filter functionality
  
        
       
            // Filter functionality
            document.querySelectorAll('.filter-btn').forEach(btn => {
                btn.addEventListener('click', function() {
                    document.querySelector('.filter-btn.active').classList.remove('active');
                    this.classList.add('active');
                    
                    const filterType = this.textContent.trim();
                    const reviewCards = document.querySelectorAll('.review-card');
                    
                    reviewCards.forEach(card => {
                        // Get star rating (count filled stars)
                        const stars = card.querySelectorAll('.fa-star:not(.far)').length;
                        const hasPhoto = card.querySelector('.review-photo img') !== null;
                        
                        let shouldShow = true;
                        
                        if (filterType === 'All Reviews') {
                            shouldShow = true;
                        } 
                        else if (filterType === '5 Stars' && stars !== 5) {
                            shouldShow = false;
                        }
                        else if (filterType === '4 Stars' && stars !== 4) {
                            shouldShow = false;
                        }
                        else if (filterType === '3 Stars' && stars !== 3) {
                            shouldShow = false;
                        }
                        else if (filterType === 'With Photos' && !hasPhoto) {
                            shouldShow = false;
                        }
                        
                        card.style.display = shouldShow ? 'block' : 'none';
                    });
                });
            });
            
            // Pagination functionality
            document.querySelectorAll('.pagination a').forEach(link => {
                link.addEventListener('click', function(e) {
                    e.preventDefault();
                    
                    // Remove active class from all pagination links
                    document.querySelectorAll('.pagination a').forEach(a => {
                        a.classList.remove('active');
                    });
                    
                    // Add active class to clicked link if it's a number
                    if (!isNaN(parseInt(this.textContent))) {
                        this.classList.add('active');
                    }
                    
                    // Here you would normally make an AJAX call or similar
                    // For now, we'll just log the action
                    console.log('Navigating to page:', this.textContent);
                    
                    // In a real implementation, you would:
                    // 1. Make an AJAX call to get reviews for the selected page
                    // 2. Update the review-grid content dynamically
                    // 3. Update the pagination controls
                });
            });
            
  

            // Initialize filters on page load
            document.querySelector('.filter-btn.active').click();
        
       
    </script>
        // Helpful button functionality
        document.querySelectorAll('.helpful-btn').forEach(btn => {
            btn.addEventListener('click', function() {
                const countElement = this.querySelector('span') || this;
                let countText = countElement.textContent.match(/\((\d+)\)/);
                if (countText) {
                    let count = parseInt(countText[1]);
                    count++;
                    countElement.textContent = countElement.textContent.replace(/\(\d+\)/, `(${count})`);
                }
            });
        });
    </script>
</body>
</html>