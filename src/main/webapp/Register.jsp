<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>User Registration</title>


<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css"
	rel="stylesheet">
<link rel="stylesheet"
	href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css">


<link rel="stylesheet"
	href="https://cdn.jsdelivr.net/npm/sweetalert2@11/dist/sweetalert2.min.css">
<script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>

<style>
body {
	background-color: #f8f9fa;
	display: flex;
	justify-content: center;
	align-items: center;
	min-height: 100vh;
}

.container {
	max-width: 450px;
	background: white;
	padding: 30px;
	border-radius: 8px;
	box-shadow: 0px 4px 10px rgba(0, 0, 0, 0.1);
}

.terms-label {
	color: #0d6efd;
	font-size: 0.9rem;
}

.social-icons img {
	width: 32px;
	margin: 0 5px;
}

.position-relative i.toggle-password {
	position: absolute;
	top: 38px;
	right: 15px;
	cursor: pointer;
	color: #6c757d;
}

#passwordStrength {
	font-size: 0.85rem;
	margin-top: 5px;
}
</style>
</head>
<body>

	<div class="container">
		<h3 class="text-center mb-3">Create Account</h3>

		<form action="UserInsertServlet" method="post"
			onsubmit="return validateForm()">
			<div class="mb-3">
				<label class="form-label">Full Name</label> <input type="text"
					class="form-control" name="name" required>
			</div>

			<div class="mb-3">
				<label class="form-label">Email</label> <input type="email"
					class="form-control" name="email" required>
			</div>

			<div class="mb-3">
				<label class="form-label">Mobile Number</label> <input type="tel"
					class="form-control" name="mobile" required>
			</div>

			<div class="mb-3 position-relative">
				<label class="form-label">Password</label> <input type="password"
					class="form-control" id="password" name="password" required>
				<i class="bi bi-eye-slash toggle-password"
					onclick="togglePassword('password', this)"></i>
				<div id="passwordStrength" class="text-muted">
					<span class="badge bg-secondary">Enter a password</span>
				</div>
			</div>

			<div class="mb-3 position-relative">
				<label class="form-label">Confirm Password</label> <input
					type="password" class="form-control" id="confirmPassword" required>
				<i class="bi bi-eye-slash toggle-password"
					onclick="togglePassword('confirmPassword', this)"></i>
			</div>

			<div class="mb-3">
				<label class="form-label">Gender</label><br>
				<div class="form-check form-check-inline">
					<input class="form-check-input" type="radio" name="gender"
						value="Male" required> <label class="form-check-label">Male</label>
				</div>
				<div class="form-check form-check-inline">
					<input class="form-check-input" type="radio" name="gender"
						value="Female"> <label class="form-check-label">Female</label>
				</div>
			</div>

			<input type="hidden" name="role"
				value="<%=request.getParameter("role") != null ? request.getParameter("role") : "user"%>">

			<div class="form-check mb-3">
				<input class="form-check-input" type="checkbox" id="agreeTerms"
					required> I agree to the <label
					class="form-check-label terms-label" for="agreeTerms">Terms
					and Conditions</label>
			</div>

			<button type="submit" class="btn btn-primary w-100">Register</button>
		</form>

		<div class="text-center mt-3">
			<small>Already have an account? <a href="Login.jsp">Login
					here</a></small>
		</div>

		<div class="text-center mt-3 social-icons">
			<img src="https://img.icons8.com/color/48/google-logo.png"
				title="Google" /> <img
				src="https://img.icons8.com/ios-filled/50/3b5998/facebook-new.png"
				title="Facebook" /> <img
				src="https://img.icons8.com/ios-filled/50/000000/mac-os.png"
				title="Apple" />
		</div>
	</div>

	<script>
		function togglePassword(fieldId, iconElement) {
			const field = document.getElementById(fieldId);
			const isPassword = field.type === "password";
			field.type = isPassword ? "text" : "password";
			iconElement.classList.toggle("bi-eye");
			iconElement.classList.toggle("bi-eye-slash");
		}

		function validateForm() {
			const password = document.getElementById('password').value;
			const confirmPassword = document.getElementById('confirmPassword').value;
			const mobile = document.querySelector('input[name="mobile"]').value;

			if (password !== confirmPassword) {
				Swal.fire("Error", "Passwords do not match!", "error");
				return false;
			}

			if (!/^\d{10}$/.test(mobile)) {
				Swal.fire("Error", "Mobile number must be exactly 10 digits!",
						"error");
				return false;
			}

			if (!/^(?=.*[A-Za-z])(?=.*\d)(?=.*[A-Z]).{8,}$/.test(password)) {
				Swal
						.fire(
								"Error",
								"Password must be at least 8 characters, include 1 letter, 1 number, and 1 uppercase letter.",
								"error");
				return false;
			}

			if (!document.getElementById('agreeTerms').checked) {
				Swal.fire("Error",
						"You must agree to the Terms and Conditions.",
						"warning");
				return false;
			}

			return true;
		}

		document
				.getElementById("password")
				.addEventListener(
						"input",
						function() {
							const password = this.value;
							const badge = document
									.getElementById("passwordStrength");
							const pattern = /^(?=.*[A-Za-z])(?=.*\d)(?=.*[A-Z]).{8,}$/;

							if (password.length === 0) {
								badge.innerHTML = '<span class="badge bg-secondary">Enter a password</span>';
							} else if (pattern.test(password)) {
								badge.innerHTML = '<span class="badge bg-success">Strong password</span>';
							} else {
								badge.innerHTML = '<span class="badge bg-danger">Weak: Needs 8+ chars, 1 digit, 1 uppercase</span>';
							}
						});

		// SweetAlert server messages
		document.addEventListener("DOMContentLoaded", function() {
	<%String status = (String) request.getAttribute("status");%>
		
	<%if ("duplicate".equals(status)) {%>
		Swal.fire("Error", "Email already exists!", "error");
	<%} else if ("success".equals(status)) {%>
		Swal.fire({
				icon : 'success',
				title : 'Registration Successful!',
				text : 'Please login to continue.',
				confirmButtonColor : '#3085d6'
			});
	<%} else if ("fail".equals(status)) {%>
		Swal.fire("Error", "Something went wrong. Try again.", "error");
	<%}%>
		});
	</script>

	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
