<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>User Profile</title>
<link rel="stylesheet"
	href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
<script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
<style>
body {
	background: linear-gradient(to right, #f4f6f9, #e4ebf0);
	font-family: 'Segoe UI', sans-serif;
}

.profile-container {
	display: flex;
	margin-top: 40px;
	margin-bottom: 60px;
}

.sidebar {
	width: 260px;
	background: #ffffff;
	border-right: 1px solid #dee2e6;
	padding: 30px 20px;
	text-align: center;
	border-radius: 8px;
	box-shadow: 0 0 10px rgba(0, 0, 0, 0.08);
}

.sidebar img {
	width: 130px;
	height: 130px;
	border-radius: 50%;
	object-fit: cover;
	margin-bottom: 15px;
	border: 3px solid #5a5a5a;
}

.sidebar h5 {
	margin-bottom: 30px;
	color: #444;
	font-weight: bold;
}

.sidebar .nav-link {
	color: #333;
	padding: 10px;
	text-align: left;
	font-weight: 500;
	border-radius: 6px;
	margin-bottom: 8px;
}

.sidebar .nav-link:hover {
	background-color: #e9ecef;
}

.profile-details {
	flex-grow: 1;
	background: white;
	padding: 40px;
	margin-left: 20px;
	border-radius: 8px;
	box-shadow: 0 4px 15px rgba(0, 0, 0, 0.1);
}

.row-info {
	margin-bottom: 15px;
	padding: 10px;
	background-color: #f8f9fa;
	border-radius: 6px;
}

.row-info .label {
	font-weight: 600;
	color: #333;
	width: 160px;
	display: inline-block;
}

footer {
	background-color: #343a40;
	color: white;
	padding: 15px 0;
	text-align: center;
}

footer a {
	color: #f8f9fa;
	text-decoration: none;
	font-weight: 500;
}

footer a:hover {
	color: #ffc107;
}
</style>
</head>
<body>
	<header class="bg-white shadow-sm">
		<div
			class="container d-flex justify-content-between align-items-center py-3">
			<a href="#"><img src="img/logo.png" alt="Logo" class="logo"
				style="height: 50px;"></a>
			<nav>
				<ul class="nav" id="navbar">
					<li class="nav-item"><a class="nav-link"
						href="GetdisplayServlet">Home</a></li>
					<li class="nav-item"><a class="nav-link" href="getshop">Shop</a></li>
					<li class="nav-item"><a class="nav-link" href="blog.jsp">Blog</a></li>
					<li class="nav-item"><a class="nav-link" href="about.jsp">About</a></li>
					<li class="nav-item"><a class="nav-link" href="FAQ.jsp">FAQ</a></li>
					<li class="nav-item"><a class="nav-link" href="getreview">Review</a></li>
					<li class="nav-item"><a class="nav-link" href="carts.jsp"><i
							class="fas fa-shopping-bag"></i></a></li>
					<li class="nav-item"><a class="nav-link"
						href="UserProfileServlet"><i class="fas fa-user"></i></a></li>
					<li class="nav-item"><a class="nav-link" href="Login.jsp"><i
							class="fas fa-sign-in-alt"></i> Logout</a></li>
				</ul>
			</nav>
		</div>
	</header>


	<div class="container profile-container">
		<!-- Avatar -->
		<div class="sidebar shadow-sm">
			<c:choose>
				<c:when test="${user.gender eq 'female'}">
					<img src="https://cdn-icons-png.flaticon.com/512/2922/2922561.png"
						alt="Female Avatar">
				</c:when>
				<c:otherwise>
					<img src="https://cdn-icons-png.flaticon.com/512/2922/2922510.png"
						alt="Male Avatar">
				</c:otherwise>
			</c:choose>
			<h5>${user.name}</h5>

			<a href="#" class="nav-link active">Account</a> <a
				href="ForgotPassword.jsp" class="nav-link">Password Recovery</a> <a
				href="#" class="nav-link">Billing Address</a> <a
				href="ShippingAddress.jsp" class="nav-link">Home Address</a> <a
				href="BodyMeasurements.jsp" class="nav-link">Body Measurements</a> <a
				href="#" class="nav-link">My Orders</a> <a href="#" class="nav-link">Privacy</a>

			<form id="deleteForm" action="DeleteServletuser" method="post"
				class="mt-3">
				<input type="hidden" name="id" value="${user.id}" />
				<button type="button" class="btn btn-danger btn-block"
					onclick="confirmDelete()">Delete Account</button>
			</form>
		</div>

		<!-- Details -->
		<div class="profile-details shadow-sm">
			<h3 class="mb-4 text-primary">Profile Overview</h3>

			<div class="row-info">
				<span class="label">User ID:</span> ${user.id}
			</div>
			<div class="row-info">
				<span class="label">Name:</span> ${user.name}
			</div>
			<div class="row-info">
				<span class="label">Email:</span> ${user.email}
			</div>
			<div class="row-info">
				<span class="label">Mobile:</span> ${user.mobile}
			</div>
			<div class="row-info">
				<span class="label">Gender:</span> ${user.gender}
			</div>
			<div class="row-info">
				<span class="label">Role:</span> ${user.role}
			</div>

			<!-- Update Profile -->
			<div class="mt-4">
				<a
					href="UpdateProfile.jsp?id=${user.id}&name=${user.name}&email=${user.email}&mobile=${user.mobile}&password=${user.password}&gender=${user.gender}&role=${user.role}">

					<button class="btn btn-primary">Update Profile</button>
				</a>
			</div>
		</div>
	</div>

	<!-- Footer -->
	<footer class="bg-dark text-white pt-4 mt-5">
		<div class="container">


			<div class="row mb-3">
				<div class="col text-center text-md-start">
					<img class="logo" src="img/logo.png" alt="Logo"
						style="height: 40px;">
				</div>
			</div>


			<div class="row text-center text-md-start">
				<div class="col">
					<h5>Contact</h5>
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
				</div>
				<div class="col">
					<h5>About</h5>
					<ul class="list-unstyled">
						<li><a href="#" class="text-white">About us</a></li>
						<li><a href="#" class="text-white">Delivery Information</a></li>
						<li><a href="#" class="text-white">Privacy Policy</a></li>
						<li><a href="#" class="text-white">Terms & Conditions</a></li>
						<li><a href="#" class="text-white">Contact us</a></li>
					</ul>
				</div>
				<div class="col">
					<h5>My Account</h5>
					<ul class="list-unstyled">
						<li><a href="#" class="text-white">Sign In</a></li>
						<li><a href="#" class="text-white">View Cart</a></li>
						<li><a href="#" class="text-white">My Wishlist</a></li>
						<li><a href="#" class="text-white">Track Order</a></li>
						<li><a href="#" class="text-white">Help</a></li>
					</ul>
				</div>
				<div class="col">
					<h5>Install App</h5>
					<p>From App Store or Google Play</p>
					<div class="d-flex mb-2">
						<img src="img/pay/app.jpg" class="me-2" style="height: 40px;">
						<img src="img/pay/play.jpg" style="height: 40px;">
					</div>
					<p>Secured Payment Gateway</p>
					<img src="img/pay/pay.png" style="height: 30px;">
				</div>
				<div class="col">
					<h5>Follow Us</h5>
					<p>
						<a href="#" class="text-white">Facebook</a>
					</p>
					<p>
						<a href="#" class="text-white">Instagram</a>
					</p>
					<p>
						<a href="#" class="text-white">Twitter</a>
					</p>
				</div>
			</div>


			<div class="text-center mt-4">
				<p class="mb-0">© 2025. All Rights Reserved | Designed by ####</p>
			</div>
		</div>
	</footer>

	<%
	String status = (String) request.getAttribute("status");
	if ("success".equals(status)) {
	%>
	<script>
Swal.fire({
    icon: 'success',
    title: 'Updated!',
    text: 'Your information has been updated successfully.',
    timer: 3000,
    showConfirmButton: false
});
</script>
	<%
	} else if ("error".equals(status)) {
	%>
	<script>
Swal.fire({
    icon: 'error',
    title: 'Update Failed!',
    text: 'Something went wrong. Please try again.',
    timer: 3000,
    showConfirmButton: false
});
</script>
	<%
	}
	%>


	<script>
    function confirmDelete() {
        Swal.fire({
            title: 'Are you sure?',
            text: "Do you really want to delete your account?",
            icon: 'warning',
            showCancelButton: true,
            confirmButtonText: 'Yes, delete it!',
            cancelButtonText: 'Cancel'
        }).then((result) => {
            if (result.isConfirmed) {
                document.getElementById('deleteForm').submit();
            }
        });
    }
</script>

</body>
</html>