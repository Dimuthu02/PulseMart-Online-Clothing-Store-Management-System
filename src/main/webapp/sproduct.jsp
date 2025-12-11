<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<<!DOCTYPE html>

<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Tech2etc E-commerce Tutorial</title>
    <link rel="stylesheet" href="https://pro.fontawesome.com/releases/v5.10.0/css/all.css" />
    <link rel="stylesheet" href="css/style.css">
    <style>
        .button-group {
            display: flex;
            gap: 10px;
            margin-top: 20px;
        }

        .btn-buy {
            background-color: #1dcaff;
            color: white;
            border: none;
            padding: 12px 30px;
            font-size: 16px;
            border-radius: 4px;
            cursor: pointer;
        }

        .btn-cart {
            background-color: #ff6a00;
            color: white;
            border: none;
            padding: 12px 30px;
            font-size: 16px;
            border-radius: 4px;
            cursor: pointer;
        }

        .btn-buy:hover,
        .btn-cart:hover {
            opacity: 0.9;
        }
    </style>
</head>

<body>
    <section id="header">
        <a href="#"><img src="img/logo.png" class="logo"></a>
         <div>
                 <ul id="navbar">
                    <li><a  href="GetdisplayServlet">Home</a></li>
                    <li><a  class="active" href="getshop">Shop</a></li>
                    <li><a href="blog.jsp">Blog</a></li>
                    <li><a href="about.jsp">About</a></li>
                    <li><a href="FAQ.jsp">FAQ</a></li>
                    <li><a href="getreview">Review</a></li>
              
                                <li><a href="UserProfileServlet" class="login-btn"><i class="fas fa-user"></i></a></li>    
<li><a href="Login.jsp" class="login-btn"><i class="fas fa-sign-in-alt"></i> Login</a></li>
                </ul>
            </div>
    </section>

    <section id="prodetails" class="section-p1">
        <div class="single-pro-image">
            <img src="img/products/n2.jpg" width="100%" id="MainImg" alt="">
        </div>
        <div class="single-pro-details">
            <h6>Home / T-Shirts</h6>
            <h4>The Navy Blue Men’s Polo T Shirt</h4>
            <h2>Rs. 3999.00 </h2>
            <select>
                <option>Select Option</option>
                <option>XL</option>
                <option>2XL</option>
                <option>Large</option>
                <option>Small</option>
            </select>
            <input type="number" value="1">

            <!-- Updated Button Layout -->
      <div class="button-group">
    <button class="btn-cart" id="addToCartBtn">Add to Cart</button>
<a href="inserts.jsp" class="modern-btn">Buy Now</a>
<style>
  .modern-btn {
    display: inline-block;
    padding: 12px 24px;
    background: linear-gradient(135deg, #e53935, #d32f2f);
    color: white;
    font-size: 16px;
    font-weight: 600;
    text-decoration: none;
    border-radius: 8px;
    box-shadow: 0 4px 6px rgba(0,0,0,0.1);
    transition: background 0.3s ease, transform 0.2s ease;
  }

  .modern-btn:hover {
    background: linear-gradient(135deg, #d32f2f, #e53935);
    transform: translateY(-2px);
  }

  .modern-btn:active {
    transform: translateY(0);
    box-shadow: 0 2px 4px rgba(0,0,0,0.2);
  }
</style>

</div>



            <h4>Product Details</h4>
            <span><b>The Navy Blue Men’s Polo T Shirt </b>is a Premium Polo Shirt made with 65/35 cotton pique materials,
             fine durable stitches and export-ready production<br> standards to give you the best value and comfort.
              The fit of the t-shirt falls between regular and slim. 
             Relaxed on shoulders and neck, slightly slimmer yet <br>
            comfortable on the body.<br>

<b>Care Instructions</b>

Wash at or below 30°C.Tumble dry at low to medium temperature. Do not dry clean. Iron at medium temperature. 
We recommend turning the garment inside out during laundry and drying.</span>
        </div>
    </section>

    
</body>

</html>
