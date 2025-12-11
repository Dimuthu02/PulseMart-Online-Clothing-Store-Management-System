<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ page
	import="faqpackage.faqModel, java.util.*, faqpackage.faqcontroller"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>FAQs - PulseMart</title>
<link rel="stylesheet"
	href="https://pro.fontawesome.com/releases/v5.10.0/css/all.css" />
<link rel="stylesheet" href="ReviewStyle.css">
<style>
body {
	font-family: 'Poppins', sans-serif;
	background: #f9f9f9;
	margin: 0;
	padding: 0;
}

#page-header.faq-header {
	background-image: url("img/banner/b1.jpg");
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

#page-header.faq-header h2 {
	font-size: 40px;
	background: linear-gradient(to right, #00c9ff, #92fe9d);
	-webkit-background-clip: text;
	-webkit-text-fill-color: transparent;
	font-weight: bold;
}

#faq-section {
	display: flex;
	flex-direction: column;
	gap: 30px;
	padding: 60px 80px;
}

.faq-box {
	display: flex;
	align-items: flex-start;
	gap: 40px;
	background: white;
	border-radius: 12px;
	padding: 30px;
	box-shadow: 0 8px 24px rgba(0, 0, 0, 0.06);
	transition: transform 0.3s ease, box-shadow 0.3s ease;
}

.faq-box:hover {
	transform: translateY(-5px);
	box-shadow: 0 10px 30px rgba(0, 0, 0, 0.1);
}

.faq-box:nth-child(even) {
	flex-direction: row-reverse;
}

.faq-icon {
	font-size: 34px;
	color: #088178;
	margin-top: 5px;
}

.faq-content {
	flex: 1;
}

.faq-content h4 {
	font-size: 24px;
	color: #111;
	margin-bottom: 12px;
}

.faq-content p {
	font-size: 16.5px;
	color: #444;
	line-height: 1.6;
}

.faq-meta {
	font-size: 13px;
	color: #777;
	margin-top: 8px;
}

#searchInput {
	margin: 30px auto;
	width: 60%;
	padding: 14px;
	font-size: 16px;
	border-radius: 10px;
	border: 1px solid #ccc;
	box-shadow: 0 4px 10px rgba(0, 0, 0, 0.05);
}

@media ( max-width : 900px) {
	#faq-section {
		padding: 30px 20px;
	}
	.faq-box {
		flex-direction: column !important;
	}
}
</style>
</head>
<body>
	<!-- Header Navbar -->
	<section id="header">
		<a href="#"><img src="img/logo.png" class="logo"></a>
		<div>
			<ul id="navbar">
				<li><a href="GetdisplayServlet">Home</a></li>
				<li><a href="getshop">Shop</a></li>
				<li><a href="blog.jsp">Blog</a></li>
				<li><a href="about.jsp">About</a></li>
				<li><a class="active" href="FAQ.jsp">FAQ</a></li>
				<li><a href="reviews.jsp">Review</a></li>
				<li><a href="carts.jsp"><i class="fas fa-shopping-bag"></i></a></li>
				<li><a href="UserProfileServlet" class="login-btn"><i
						class="fas fa-user"></i></a></li>
				<li><a href="Login.jsp" class="login-btn"><i
						class="fas fa-sign-in-alt"></i> Login</a></li>
			</ul>
		</div>
	</section>

	
	<section id="page-header" class="faq-header">
		<h2>#GotQuestions?</h2>
		<p>Here are the most asked questions by our PulseMart customers</p>
	</section>

	<!-- Search Box -->
	<div style="text-align: center; margin-bottom: 20px;">
		<input type="text" id="searchInput" placeholder="Search FAQs..."
			style="width: 60%; padding: 12px; font-size: 16px; border-radius: 8px; border: 1px solid #ccc;">
		<p style="font-size: 14px; color: #666; margin-top: 8px;">
			🔍 Filter FAQs by keywords like <strong>Shipping</strong>, <strong>Returns</strong>,<strong>Order</strong>,<strong>Payment</strong>
			or <strong>Product</strong>
		</p>
	</div>

	<!-- FAQ Content -->
	<section id="faq-section">
		<%
		List<faqModel> list = faqcontroller.getallfaq();
		Collections.reverse(list); 
		for (faqModel faq : list) {
		%>
		<div class="faq-box">
			<div class="faq-icon">
				<i class="fas fa-question-circle"></i>
			</div>
			<div class="faq-content">
				<h4><%=faq.getQuestion()%></h4>
				<p><%=faq.getAnswer()%></p>
				<div class="faq-meta">
					Category:
					<%=faq.getCategory()%>
					| Published on:
					<%=faq.getPublishedDate()%></div>
			</div>
		</div>
		<%
		}
		%>
	</section>

	<!-- Pagination -->
	<section id="pagination">
		<a href="#">1</a> <a href="#">2</a> <a href="#"><i
			class="fal fa-long-arrow-alt-right"></i></a>
	</section>

	<!-- Newsletter -->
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

	<!-- Footer -->
	<footer class="section-p1">
		<div class="col">
			<img class="logo" src="img/logo.png" alt="">
			<h4>Contact</h4>
			<p>
				<strong>Address:</strong> SLIIT Malabe Campus, New Kandy Road,
				Malabe
			</p>
			<p>
				<strong>Phone:</strong> +94 11 754 4801
			</p>
			<p>
				<strong>Hours:</strong> 8.00 AM - 19.00 PM Mon-Sat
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
				href="#">Privacy Policy</a> <a href="#">Terms & Conditions</a> <a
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
			<p>Secured Payment Gateways</p>
			<img src="img/pay/pay.png" alt="">
		</div>

		<div class="copyright">
			<p>© 2025, PulseMart - All Rights Reserved</p>
		</div>
	</footer>

	
	<script>
        document.getElementById("searchInput").addEventListener("input", function () {
            const query = this.value.toLowerCase();
            const faqs = document.querySelectorAll(".faq-box");
            let anyVisible = false;

            faqs.forEach(box => {
                const content = box.textContent.toLowerCase();
                if (content.includes(query)) {
                    box.style.display = "flex";
                    anyVisible = true;
                } else {
                    box.style.display = "none";
                }
            });

            if (!anyVisible && query.length > 0) {
                Swal.fire({
                    icon: 'info',
                    title: 'No Match Found',
                    text: 'No FAQs match your search!'
                });
            }
        });
    </script>

	<script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
</body>
</html>