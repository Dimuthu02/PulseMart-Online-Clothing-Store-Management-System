<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<head>
<meta charset="UTF-8">
<meta http-equiv="X-UA-Compatible" content="IE=edge">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Tech2etc Ecommerce Tutorial</title>
<link rel="stylesheet"
	href="https://pro.fontawesome.com/releases/v5.10.0/css/all.css" />

<link rel="stylesheet" href="css/display2.css">

</head>
<body>
	<script src="js/hero-slider.js"></script>
	<section id="header">
		<a href="#"><img src="img/logo.png" class="logo"></a>

		<div>
			<ul id="navbar">
				<li><a class="active" href="GetdisplayServlet">Home</a></li>
				<li><a href="getshop">Shop</a></li>
				<li><a href="blog.jsp">Blog</a></li>
				<li><a href="about.jsp">About</a></li>
				<li><a href="FAQ.jsp">FAQ</a></li>
				<li><a href="getreview">Review</a></li>
				<li><a href="carts.jsp"><i class="fas fa-shopping-bag"></i></a></li>
				<li><a href="UserProfileServlet" class="login-btn"><i
						class="fas fa-user"></i></a></li>
				<li><a href="Login.jsp" class="login-btn"><i
						class="fas fa-sign-in-alt"></i> LogOut</a></li>
			</ul>
		</div>
	</section>

	<section id="hero">
		<div class="hero-slider">

			<!-- Slide 1 -->
			<div class="slide">
				<img src="img/hero4.jpg" alt="Hero Image 1">
				<div class="slide-content">
					<h4
						style="color: #FFD700; text-shadow: 2px 2px 4px rgba(255, 215, 0, 0.5);">New
						Arrivals</h4>
					<h2
						style="color: #FF5733; text-shadow: 3px 3px 6px rgba(255, 87, 51, 0.5);">Summer
						Collection</h2>
					<p
						style="color: #F5F5F5; background-color: rgba(255, 255, 255, 0.1); padding: 5px 10px; border-radius: 5px;">
						Discover the latest trends in fashion. Shop now and get up to <span
							style="color: #FFD700; font-weight: bold;">50% off!</span>
					</p>
					<button
						style="background-color: #FF5733; color: white; border: none; padding: 10px 20px; border-radius: 5px; font-size: 16px; cursor: pointer;">
						Shop Now</button>
				</div>
			</div>


			<!-- Slide 2 -->
			<div class="slide">
				<img src="img/hero1.jpg" alt="Hero Image 2">
				<div class="slide-content">
					<h4>Exclusive Deals</h4>
					<h2>Winter Sale</h2>
					<p>Grab your favorite winter wear at unbeatable prices. Limited
						time offer!</p>
					<button>Explore More</button>
				</div>
			</div>
			<!-- Slide 3 -->
			<div class="slide">
				<img src="img/hero2.jpg" alt="Hero Image 3">
				<div class="slide-content">
					<h4>Trendy Styles</h4>
					<h2>Spring Collection</h2>
					<p>Refresh your wardrobe with our new spring collection. Shop
						now!</p>
					<button>Discover More</button>
				</div>
			</div>
		</div>
		<!-- Slider Navigation Dots -->
		<div class="slider-dots">
			<span class="dot active" data-slide="0"></span> <span class="dot"
				data-slide="1"></span> <span class="dot" data-slide="2"></span>
		</div>

	</section>

	<section id="feature" class="section-p1">
		<div class="fe-box">
			<img src="img/features/f1.png">
			<h6>Free Shipping</h6>
		</div>

		<div class="fe-box">
			<img src="img/features/f2.png">
			<h6>Online Order</h6>
		</div>

		<div class="fe-box">
			<img src="img/features/f3.png">
			<h6>Save Money</h6>
		</div>

		<div class="fe-box">
			<img src="img/features/f4.png">
			<h6>Happy Sell</h6>
		</div>

		<div class="fe-box">
			<img src="img/features/f5.png">
			<h6>f24/7 Support</h6>
		</div>

		<div class="fe-box">
			<img src="img/features/f6.png">
			<h6>Free Shipping</h6>
		</div>


	</section>

	<section id="product1" class="section-p1">
		<h2>Feacture Products</h2>
		<p>Summer Collection New Mordern Design</p>
		<div class="pro-container">

			<c:forEach var="cloth" items="${allCloths}">
				<div class="pro">
					<img src="${cloth.imagePath}" alt="">

					<div class="des">
						<span>${cloth.brand}</span>
						<h5>${cloth.name}</h5>
						<div class="Star">
							<i class="fas fa-star"></i> <i class="fas fa-star"></i> <i
								class="fas fa-star"></i> <i class="fas fa-star"></i> <i
								class="fas fa-star"></i>
						</div>
						<h4>Rs.${cloth.price}</h4>
					</div>
					<a href="#"><i class="fal fa-shopping-cart cart"></i></a>

				</div>

			</c:forEach>
			<div class="pro">
				<img src="img/products/f1.jpg" alt="">
				<div class="des">
					<span>adidas</span>
					<h5>Cartoon Astronaut T-Shirts</h5>
					<div class="Star">
						<i class="fas fa-star"></i> <i class="fas fa-star"></i> <i
							class="fas fa-star"></i> <i class="fas fa-star"></i> <i
							class="fas fa-star"></i>
					</div>
					<h4>Rs.3599.00</h4>
				</div>
				<a href="#"><i class="fal fa-shopping-cart cart"></i></a>

			</div>

			<div class="pro">
				<img src="img/products/f2.jpg" alt="">
				<div class="des">
					<span>King Streat</span>
					<h5>Mustard Men’s Crew Neck T Shirt</h5>
					<div class="Star">
						<i class="fas fa-star"></i> <i class="fas fa-star"></i> <i
							class="fas fa-star"></i> <i class="fas fa-star"></i> <i
							class="fas fa-star"></i>
					</div>
					<h4>Rs.3799.00</h4>
				</div>
				<a href="#"><i class="fal fa-shopping-cart cart"></i></a>
			</div>

			<div class="pro">
				<img src="img/products/f3.jpg" alt="">
				<div class="des">
					<span>Livera</span>
					<h5>Maroon Men’s Crew Neck T Shirt</h5>
					<div class="Star">
						<i class="fas fa-star"></i> <i class="fas fa-star"></i> <i
							class="fas fa-star"></i> <i class="fas fa-star"></i> <i
							class="fas fa-star"></i>
					</div>
					<h4>Rs.2499.00</h4>
				</div>
				<a href="#"><i class="fal fa-shopping-cart cart"></i></a>
			</div>

			<div class="pro">
				<img src="img/products/f4.jpg" alt="">
				<div class="des">
					<span>Nuts</span>
					<h5>Men’s Crew Neck T Shirt</h5>
					<div class="Star">
						<i class="fas fa-star"></i> <i class="fas fa-star"></i> <i
							class="fas fa-star"></i> <i class="fas fa-star"></i> <i
							class="fas fa-star"></i>
					</div>
					<h4>Rs.4000.00</h4>
				</div>
				<a href="#"><i class="fal fa-shopping-cart cart"></i></a>
			</div>

			<div class="pro">
				<img src="img/products/f5.jpg" alt="">
				<div class="des">
					<span>MINISO</span>
					<h5>Bamboo Mesh Ice Silk T-shirt Men's</h5>
					<div class="Star">
						<i class="fas fa-star"></i> <i class="fas fa-star"></i> <i
							class="fas fa-star"></i> <i class="fas fa-star"></i> <i
							class="fas fa-star"></i>
					</div>
					<h4>Rs.3999.00</h4>
				</div>
				<a href="#"><i class="fal fa-shopping-cart cart"></i></a>
			</div>


			<div class="pro">
				<img src="img/products/f6.jpg" alt="">
				<div class="des">
					<span>Moose</span>
					<h5>Comfort Fit Crew Neck T-Shirt - Black</h5>
					<div class="Star">
						<i class="fas fa-star"></i> <i class="fas fa-star"></i> <i
							class="fas fa-star"></i> <i class="fas fa-star"></i> <i
							class="fas fa-star"></i>
					</div>
					<h4>Rs.2300.00</h4>
				</div>
				<a href="#"><i class="fal fa-shopping-cart cart"></i></a>
			</div>

			<div class="pro">
				<img src="img/products/f7.jpg" alt="">
				<div class="des">
					<span>MUM</span>
					<h5>Ladies' High Waisted Pants</h5>
					<div class="Star">
						<i class="fas fa-star"></i> <i class="fas fa-star"></i> <i
							class="fas fa-star"></i> <i class="fas fa-star"></i> <i
							class="fas fa-star"></i>
					</div>
					<h4>Rs.2499.00</h4>
				</div>
				<a href="#"><i class="fal fa-shopping-cart cart"></i></a>
			</div>

			<div class="pro">
				<img src="img/products/f8.jpg" alt="">
				<div class="des">
					<span>ZANZEA</span>
					<h5>Summer Fashion Womens Dress</h5>
					<div class="Star">
						<i class="fas fa-star"></i> <i class="fas fa-star"></i> <i
							class="fas fa-star"></i> <i class="fas fa-star"></i> <i
							class="fas fa-star"></i>
					</div>
					<h4>Rs.2699.00</h4>
				</div>
				<a href="#"><i class="fal fa-shopping-cart cart"></i></a>
			</div>




		</div>
	</section>



	<section id="banner" class="section-p1"
		style="background: linear-gradient(to right, rgba(0, 0, 0, 0.4), rgba(0, 0, 0, 0.2)), url('img/banner/b2.jpg') center/cover no-repeat; color: #fff; text-align: center; padding: 80px 20px; border-radius: 20px; margin: 40px auto; box-shadow: 0 10px 30px rgba(0, 0, 0, 0.1);">


		<h4
			style="font-size: 20px; font-weight: 500; color: #f1f1f1; margin-bottom: 10px;">Repair
			Service</h4>

		<h2 style="font-size: 38px; color: #fff; margin: 10px 0;">
			Up to <span style="color: #ffeb3b; font-weight: bold;">70% off</span>
			- ALL t-shirt & Accessories
		</h2>

		<button class="normal"
			style="margin-top: 20px; padding: 12px 28px; background-color: #ff4d4d; border: none; color: white; font-size: 16px; border-radius: 30px; cursor: pointer; transition: background 0.3s ease, transform 0.2s ease;"
			onmouseover="this.style.backgroundColor='#e04343'; this.style.transform='scale(1.05)'"
			onmouseout="this.style.backgroundColor='#ff4d4d'; this.style.transform='scale(1)'">
			Explore More</button>
	</section>



	<section id="product1" class="section-p1">
		<h2>New Arrivals</h2>
		<p>Summer Collection New Mordern Design</p>
		<div class="pro-container">
			<div class="pro">
				<img src="img/products/n1.jpg" alt="">
				<div class="des">
					<span>Livera</span>
					<h5>Loose Fit with Short Sleeves for Men - Perfect for Casual
						Look</h5>
					<div class="Star">
						<i class="fas fa-star"></i> <i class="fas fa-star"></i> <i
							class="fas fa-star"></i> <i class="fas fa-star"></i> <i
							class="fas fa-star"></i>
					</div>
					<h4>Rs.6999.00</h4>
				</div>
				<a href="#"><i class="fal fa-shopping-cart cart"></i></a>
			</div>


			<div class="pro">
				<img src="img/products/n2.jpg" alt="">
				<div class="des">
					<span>Autumn</span>
					<h5>Mens Long Sleeve Shirts Cotton Business TShirts</h5>
					<div class="Star">
						<i class="fas fa-star"></i> <i class="fas fa-star"></i> <i
							class="fas fa-star"></i> <i class="fas fa-star"></i> <i
							class="fas fa-star"></i>
					</div>
					<h4>Rs.3999.00</h4>
				</div>
				<a href="#"><i class="fal fa-shopping-cart cart"></i></a>
			</div>

			<div class="pro">
				<img src="img/products/n3.jpg" alt="">
				<div class="des">
					<span>Harajuku</span>
					<h5>INCERUN Men Striped Shirt Stand Collar Short Sleeve Casual
						Men Shirts S-5XL</h5>
					<div class="Star">
						<i class="fas fa-star"></i> <i class="fas fa-star"></i> <i
							class="fas fa-star"></i> <i class="fas fa-star"></i> <i
							class="fas fa-star"></i>
					</div>
					<h4>Rs.5999.00</h4>
				</div>
				<a href="#"><i class="fal fa-shopping-cart cart"></i></a>
			</div>

			<div class="pro">
				<img src="img/products/n4.jpg" alt="">
				<div class="des">
					<span>adidas</span>
					<h5>New Plus Size Men Solid Color Business Shirt</h5>
					<div class="Star">
						<i class="fas fa-star"></i> <i class="fas fa-star"></i> <i
							class="fas fa-star"></i> <i class="fas fa-star"></i> <i
							class="fas fa-star"></i>
					</div>
					<h4>Rs.3566.00</h4>
				</div>
				<a href="#"><i class="fal fa-shopping-cart cart"></i></a>
			</div>

			<div class="pro">
				<img src="img/products/n5.jpg" alt="">
				<div class="des">
					<span>Carnage</span>
					<h5>Mens short men casual shorts jogger short</h5>
					<div class="Star">
						<i class="fas fa-star"></i> <i class="fas fa-star"></i> <i
							class="fas fa-star"></i> <i class="fas fa-star"></i> <i
							class="fas fa-star"></i>
					</div>
					<h4>Rs.3499.00</h4>
				</div>
				<a href="#"><i class="fal fa-shopping-cart cart"></i></a>
			</div>

			<div class="pro">
				<img src="img/products/n6.jpg" alt="">
				<div class="des">
					<span>adidas</span>
					<h5>Cartoon Astronaut T-Shirts</h5>
					<div class="Star">
						<i class="fas fa-star"></i> <i class="fas fa-star"></i> <i
							class="fas fa-star"></i> <i class="fas fa-star"></i> <i
							class="fas fa-star"></i>
					</div>
					<h4>rs.46999.00</h4>
				</div>
				<a href="#"><i class="fal fa-shopping-cart cart"></i></a>
			</div>

			<div class="pro">
				<img src="img/products/n7.jpg" alt="">
				<div class="des">
					<span>Hustle</span>
					<h5>Casual Loose Solid Color Thin Breathable Top 3Xl</h5>
					<div class="Star">
						<i class="fas fa-star"></i> <i class="fas fa-star"></i> <i
							class="fas fa-star"></i> <i class="fas fa-star"></i> <i
							class="fas fa-star"></i>
					</div>
					<h4>Rs.3499.00</h4>
				</div>
				<a href="#"><i class="fal fa-shopping-cart cart"></i></a>
			</div>

			<div class="pro">
				<img src="img/products/n8.jpg" alt="">
				<div class="des">
					<span>Nuts</span>
					<h5>Men's Linen Short Sleeve Shirt Black Blue CHY</h5>
					<div class="Star">
						<i class="fas fa-star"></i> <i class="fas fa-star"></i> <i
							class="fas fa-star"></i> <i class="fas fa-star"></i> <i
							class="fas fa-star"></i>
					</div>
					<h4>Rs.3400.00</h4>
				</div>
				<a href="#"><i class="fal fa-shopping-cart cart"></i></a>
			</div>




		</div>
	</section>


	<section id="sm-banner" class="section-p1"
		style="display: flex; gap: 20px; justify-content: space-between; flex-wrap: wrap; padding: 40px 20px;">
		<div class="banner-box"
			style="flex: 1 1 45%; background: url('img/banner/b17.jpg') center/cover no-repeat; padding: 60px 30px; border-radius: 20px; color: white; text-align: left;">
			<h4 style="font-size: 20px;">Crazy deals</h4>
			<h2 style="font-size: 36px; margin: 10px 0;">Buy 1 get free</h2>
			<span style="display: block; margin-bottom: 20px;">The best
				classic dress is on sale at PulseMart</span>
			<button class="white"
				style="padding: 10px 24px; border: 2px solid white; background: transparent; color: white; border-radius: 30px; cursor: pointer;">Learn
				More</button>
		</div>

		<div class="banner-box banner-box2"
			style="flex: 1 1 45%; background: url('img/banner/b10.jpg') center/cover no-repeat; padding: 60px 30px; border-radius: 20px; color: white; text-align: left;">
			<h4 style="font-size: 20px;">Spring/Summer</h4>
			<h2 style="font-size: 36px; margin: 10px 0;">Upcoming season</h2>
			<span style="display: block; margin-bottom: 20px;">The best
				classic dress is on sale at PulseMart</span>
			<button class="white"
				style="padding: 10px 24px; border: 2px solid white; background: transparent; color: white; border-radius: 30px; cursor: pointer;">Collection</button>
		</div>
	</section>

	<section id="banner3"
		style="display: flex; justify-content: space-between; gap: 20px; padding: 40px 20px;">
		<div class="banner-box"
			style="flex: 1 1 30%; background: url('img/banner/b7.jpg') center/cover no-repeat; padding: 50px 20px; border-radius: 20px; color: white; text-align: center;">
			<h2 style="font-size: 28px;">SEASONAL SALE</h2>
			<h3 style="font-size: 18px;">Winter Collection -50% OFF</h3>
		</div>

		<div class="banner-box banner-box2"
			style="flex: 1 1 30%; background: url('img/banner/b4.jpg') center/cover no-repeat; padding: 50px 20px; border-radius: 20px; color: white; text-align: center;">
			<h2 style="font-size: 28px;">NEW FOOTWEAR COLLECTION</h2>
			<h3 style="font-size: 18px;">Spring/summer 2022</h3>
		</div>

		<div class="banner-box banner-box3"
			style="flex: 1 1 30%; background: url('img/banner/b18.jpg') center/cover no-repeat; padding: 50px 20px; border-radius: 20px; color: white; text-align: center;">
			<h2 style="font-size: 28px;">T-SHIRTS</h2>
			<h3 style="font-size: 18px;">New Trendy Prints</h3>
		</div>
	</section>




	<section id="newsletter" class="section-p1 section-m1">
		<div class="newtext">

			<h4>Sign Up For Newsletters</h4>
			<p>
				Get E-mail updates about our latest shop and <span>special
					offers</span>.
			</p>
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
			<p>
				<strong>Address :</strong>SLIIT Malabe Campus, New Kandy Road,
				Malabe
			</p>
			<p>
				<strong>Phone :</strong>+94 11 754 4801
			</p>
			<p>
				<strong>Hours :</strong>8.00 AM - 19.00 PM Mon-Sat
			</p>
			<div class="follow">
				<h4>Follow us</h4>
				<div class="icon">
					<i class="fab fa-facebook-f"></i> <i class="fab fa-twitter"></i> <i
						class="fab fa-instagram"></i> <i class="fab fa-pinterest-p"></i> <i
						class="fab fa-youtube"></i>
				</div>
			</div>
		</div>

		<div class="col">
			<h4>About</h4>
			<a href="#">About us</a> <a href="#">Delivery Information</a> <a
				href="#">Privacy Policy</a> <a href="#">Term & Condition</a> <a
				href="#">Contact us</a>
		</div>


		<div class="col">
			<h4>My Account</h4>
			<a href="#">Sign In</a> <a href="#">View Cart</a> <a href="#">My
				Wishlist</a> <a href="#">Track My Order</a> <a href="#">Help</a>

		</div>
		<div class="col install">
			<h4>Install App</h4>
			<p>From App Store or Google Play</p>
			<div class="row">
				<img src="img/pay/app.jpg" alt=""> <img src="img/pay/play.jpg"
					alt="">
			</div>
			<p>Secured Payment Gatway</p>
			<img src="img/pay/pay.png" alt="">
		</div>


		<div class="copyright">
			<p>Copyrights 2025. All Rights Reserved | Designed by #### |</p>
		</div>

	</footer>
	<script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>

	<%
	if ("success".equals(request.getParameter("login"))) {
	%>
	<script>
		Swal.fire({
			icon : 'success',
			title : 'Login Successful!',
			text : 'Welcome back!',
			timer : 2500,
			showConfirmButton : false
		});
	</script>
	<%
	}
	%>

</body>
</html>


</body>
</html>