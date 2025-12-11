<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Reset Password</title>
<link rel="stylesheet"
	href="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
<link rel="stylesheet"
	href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css">
<script
	src="https://cdnjs.cloudflare.com/ajax/libs/jquery/3.6.0/jquery.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
<link rel="stylesheet"
	href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" />

<style>
body {
	background-color: #f4f6f9;
	font-family: 'Segoe UI', sans-serif;
}

.container {
	margin-top: 80px;
}

.card {
	padding: 30px;
	border-radius: 10px;
	box-shadow: 0 0 12px rgba(0, 0, 0, 0.1);
	background-color: #fff;
}

.form-group {
	margin-bottom: 1.5rem;
}

.password-wrapper {
	position: relative;
	display: flex;
	align-items: center;
}

.password-wrapper input {
	padding-right: 40px;
}

.toggle-password {
	position: absolute;
	right: 15px;
	color: #888;
	cursor: pointer;
	font-size: 1.2rem;
}

.btn-block {
	width: 100%;
}
</style>
</head>
<body>

	<div class="container">
		<div class="row justify-content-center">
			<div class="col-md-6 col-lg-5">
				<div class="card">
					<h4 class="text-center mb-4">Reset Your Password</h4>
					<form id="resetForm" action="ResetPassword" method="POST">
						<div class="form-group">
							<label>Enter New Password</label>
							<div class="password-wrapper">
								<input type="password" name="newPassword" class="form-control"
									id="newPassword" required> <i
									class="bi bi-eye-slash toggle-password"
									onclick="togglePassword('newPassword', this)"></i>
							</div>
						</div>
						<div class="form-group">
							<label>Confirm New Password</label>
							<div class="password-wrapper">
								<input type="password" name="confirmPassword"
									class="form-control" id="confirmPassword" required> <i
									class="bi bi-eye-slash toggle-password"
									onclick="togglePassword('confirmPassword', this)"></i>
							</div>
						</div>
						<button type="submit" class="btn btn-primary btn-block">Change
							Password</button>
						<a href="Login.jsp" class="btn btn-secondary btn-block">Back
							to Login</a>
					</form>
				</div>
			</div>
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

		document
				.getElementById("resetForm")
				.addEventListener(
						"submit",
						function(e) {
							const newPassword = document
									.getElementById("newPassword").value;
							const confirmPassword = document
									.getElementById("confirmPassword").value;

							const passwordPattern = /^(?=.*[A-Za-z])(?=.*\d)(?=.*[A-Z]).{8,}$/;

							if (!passwordPattern.test(newPassword)) {
								e.preventDefault();
								Swal
										.fire({
											icon : 'warning',
											title : 'Weak Password!',
											text : 'Password must be at least 8 characters long and contain at least one uppercase letter, one number, and one letter.',
											timer : 3500,
											showConfirmButton : false
										});
							} else if (newPassword !== confirmPassword) {
								e.preventDefault();
								Swal
										.fire({
											icon : 'error',
											title : 'Password Mismatch!',
											text : 'Passwords do not match. Please try again.',
											timer : 3000,
											showConfirmButton : false
										});
							}
						});
	</script>

	<%
	if ("error".equals(request.getAttribute("status"))) {
	%>
	<script>
		Swal.fire({
			icon : 'error',
			title : 'Error!',
			text : 'Something went wrong. Please try again!',
			timer : 3000,
			showConfirmButton : false
		});
	</script>
	<%
	}
	%>

</body>
</html>
