<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
 <head>
        <meta charset="UTF-8">
        <meta http-equiv="X-UA-Compatible" content="IE=edge">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Tech2etc E-commerce Tutorial</title>
        <link rel="stylesheet" href="https://pro.fontawesome.com/releases/v5.10.0/css/all.css" />

            <link rel="stylesheet" href="css/shop.css">
    </head>
<body>

   <script src="js/hero-slider.js"></script>
    <section id="header">
            <a href="#"><img src="img/logo.png" class="logo"></a>
            
            <div>
                <ul id="navbar">
                    <li><a href="GetdisplayServlet">Home</a></li>
                    <li><a class="active" href="getshop">Shop</a></li>
                    <li><a href="blog.jsp">Blog</a></li>
                    <li><a href="about.jsp">About</a></li>
                    <li><a href="FAQ.jsp">FAQ</a></li>
                    <li><a href="reviews.jsp">Review</a></li>
                    
                                <li><a href="UserProfileServlet" class="login-btn"><i class="fas fa-user"></i></a></li>    
<li><a href="Login.jsp" class="login-btn"><i class="fas fa-sign-in-alt"></i> Login</a></li>
                </ul>
            </div>
        </section>
        
          <section id="page-header">
    <h2>#Stay Home</h2>
    <p>Save More with coupons up to 70% off!</p>
  </section>
        
        <section id="product1" class="section-p1">
            
            <div class="pro-container">
            
             <c:forEach var="cloth" items="${allCloths}">
                <div class="pro" onclick="window.location.href='sproduct.jsp';">
                 <img src="${cloth.imagePath}" alt="">
                    <div class="des">
                        <span>${cloth.brand}</span>
                        <h5> ${cloth.name}</h5>
                        <div class="Star">
                            <i class="fas fa-star"></i>
                            <i class="fas fa-star"></i>
                            <i class="fas fa-star"></i>
                            <i class="fas fa-star"></i>
                            <i class="fas fa-star"></i>
                        </div>
                        <h4>Rs.${cloth.price}</h4>
                    </div>
                    <a href="#"><i class="fal fa-shopping-cart cart"></i></a>
                </div>

 </c:forEach>
                <div class="pro">
                    <img src="imgS/products/n2.jpg" alt="">
                    <div class="des" onclick="window.location.href='sproduct.jsp';">
                        <span>Autumn</span>
                        <h5>Mens Long Sleeve Shirts Cotton Business TShirts</h5>
                        <div class="Star">
                            <i class="fas fa-star"></i>
                            <i class="fas fa-star"></i>
                            <i class="fas fa-star"></i>
                            <i class="fas fa-star"></i>
                            <i class="fas fa-star"></i>
                        </div>
                        <h4>Rs.3999.00</h4>
                    </div>
                    <a href="#"><i class="fal fa-shopping-cart cart"></i></a>
                </div>

                <div class="pro">
                    <img src="imgS/products/n3.jpg" alt="">
                    <div class="des">
                        <span>Harajuku</span>
                        <h5>INCERUN Men Striped Shirt Stand Collar Short Sleeve Casual Men Shirts S-5XL</h5>
                        <div class="Star">
                            <i class="fas fa-star"></i>
                            <i class="fas fa-star"></i>
                            <i class="fas fa-star"></i>
                            <i class="fas fa-star"></i>
                            <i class="fas fa-star"></i>
                        </div>
                        <h4>Rs.5999.00</h4>
                    </div>
                    <a href="#"><i class="fal fa-shopping-cart cart"></i></a>
                </div>

                <div class="pro">
                    <img src="imgS/products/n4.jpg" alt="">
                    <div class="des">
                        <span>adidas</span>
                        <h5>New Plus Size Men Solid Color Business Shirt</h5>
                        <div class="Star">
                            <i class="fas fa-star"></i>
                            <i class="fas fa-star"></i>
                            <i class="fas fa-star"></i>
                            <i class="fas fa-star"></i>
                            <i class="fas fa-star"></i>
                        </div>
                        <h4>Rs.3566.00</h4>
                    </div>
                    <a href="#"><i class="fal fa-shopping-cart cart"></i></a>
                </div>

                <div class="pro">
                    <img src="imgS/products/n5.jpg" alt="">
                    <div class="des">
                        <span>Carnage</span>
                        <h5>
                            Mens short men casual shorts jogger short</h5>
                        <div class="Star">
                            <i class="fas fa-star"></i>
                            <i class="fas fa-star"></i>
                            <i class="fas fa-star"></i>
                            <i class="fas fa-star"></i>
                            <i class="fas fa-star"></i>
                        </div>
                        <h4>Rs.3499.00</h4>
                    </div>
                    <a href="#"><i class="fal fa-shopping-cart cart"></i></a>
                </div>

                <div class="pro">
                    <img src="imgS/products/n6.jpg" alt="">
                    <div class="des">
                        <span>adidas</span>
                        <h5>Cartoon Astronaut T-Shirts</h5>
                        <div class="Star">
                            <i class="fas fa-star"></i>
                            <i class="fas fa-star"></i>
                            <i class="fas fa-star"></i>
                            <i class="fas fa-star"></i>
                            <i class="fas fa-star"></i>
                        </div>
                        <h4>$78</h4>
                    </div>
                    <a href="#"><i class="fal fa-shopping-cart cart"></i></a>
                </div>

                <div class="pro">
                    <img src="imgS/products/n7.jpg" alt="">
                    <div class="des">
                        <span>Hustle</span>
                        <h5> Casual Loose Solid Color Thin Breathable Top 3Xl</h5>
                        <div class="Star">
                            <i class="fas fa-star"></i>
                            <i class="fas fa-star"></i>
                            <i class="fas fa-star"></i>
                            <i class="fas fa-star"></i>
                            <i class="fas fa-star"></i>
                        </div>
                        <h4>$78</h4>
                    </div>
                    <a href="#"><i class="fal fa-shopping-cart cart"></i></a>
                </div>

                <div class="pro">
                    <img src="imgS/products/n8.jpg" alt="">
                    <div class="des">
                        <span>Nuts</span>
                        <h5>Men's Linen Short Sleeve Shirt Black Blue CHY</h5>
                        <div class="Star">
                            <i class="fas fa-star"></i>
                            <i class="fas fa-star"></i>
                            <i class="fas fa-star"></i>
                            <i class="fas fa-star"></i>
                            <i class="fas fa-star"></i>
                        </div>
                        <h4>Rs.3400.00</h4>
                    </div>
                    <a href="#"><i class="fal fa-shopping-cart cart"></i></a>
                </div>

                


            </div>
        </section>
        
         <section id="pagination" class="section-p1">
          <a href="#">1</a>
          <a href="#">2</a>
          <a href="#"><i class="fal fa-long-arrow-alt-right"></i></a> 
        </section>
       
        <section id="newsletter" class="section-p1 section-m1">
            <div class= "newtext">

                <h4> Sign Up For Newsletters</h4>
                <p>Get E-mail updates about our latest shop and <span>special offers</span>.</p>
            </div>
            <div class="form">
                <input type="text" placeholder="Your Email Address">
                <button class="normal">Sign Up</button>
            </div>
        </section>
        <footer class="section-p1">
        <div class="col">
            <img class="logo" src="imgS/logo.png" alt="">
            <h4>Contact</h4>
        <p> <strong>Address :</strong>SLIIT Malabe Campus, New Kandy Road, Malabe</p>
        <p> <strong>Phone :</strong>+94 11 754 4801</p>
        <p> <strong>Hours :</strong>8.00 AM - 19.00 PM Mon-Sat</p>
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
    <a href="#">Term & Condition</a>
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
        <img src="imgS/pay/app.jpg" alt="">
        <img src="imgs/pay/play.jpg" alt="">
    </div>
    <p>Secured Payment Gate way</p>
    <img src="img/pay/pay.png" alt="">
</div> 


<div class="copyright">
    <p>© 2021, Tech2 etc - HTML CSS Ecommerce Template</p>
</div>

   </footer>
        <script src="script.js"></script>
        
   
</body>
</html>