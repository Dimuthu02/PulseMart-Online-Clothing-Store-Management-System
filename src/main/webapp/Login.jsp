<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Login Page</title>
<meta name="viewport" content="width=device-width, initial-scale=1">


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
	height: 100vh;
}

.login-container {
	max-width: 400px;
	width: 100%;
	background: white;
	padding: 30px;
	border-radius: 10px;
	box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
}

.toggle-password {
	cursor: pointer;
	position: absolute;
	right: 15px;
	top: 38px;
	color: #aaa;
}
</style>
</head>
<body>

	<div class="login-container">
		<h3 class="text-center mb-4">Sign In</h3>

		<form action="LoginServlet" method="post">
			<div class="mb-3">
				<label for="email" class="form-label">Email Address</label> <input
					type="email" class="form-control" id="email" name="email"
					value="<%=request.getParameter("email") != null ? request.getParameter("email") : ""%>"
					required>
			</div>

			<div class="mb-3 position-relative">
				<label for="password" class="form-label">Password</label> <input
					type="password" class="form-control" id="password" name="password"
					required> <i class="bi bi-eye-slash toggle-password"
					onclick="togglePassword('password', this)"></i>
			</div>

			<div class="d-flex justify-content-between mb-3">
				<a href="ForgotPassword.jsp" class="text-decoration-none small">Forgot
					Password?</a>
			</div>

			<button type="submit" class="btn btn-primary w-100">Login</button>
		</form>

		<div class="text-center mt-3">
			<small>Don't have an account? <a href="Register.jsp">Register
					here</a></small>
		</div>
	</div>


	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

	<!-- Password Toggle -->
	<script>
    function togglePassword(fieldId, iconElement) {
        const field = document.getElementById(fieldId);
        const isPassword = field.type === "password";
        field.type = isPassword ? "text" : "password";
        iconElement.classList.toggle("bi-eye");
        iconElement.classList.toggle("bi-eye-slash");
    }
</script>


	<script>
    document.addEventListener("DOMContentLoaded", function () {
        <%if (request.getAttribute("error") != null) {%>
            Swal.fire({
                icon: 'error',
                title: 'Login Failed',
                text: '<%=request.getAttribute("error")%>',
                confirmButtonColor: '#3085d6'
            });
        <%}%>


        <%if ("deleted".equals(request.getAttribute("status"))) {%>
            Swal.fire({
                icon: 'success',
                title: 'Account Deleted',
                text: 'You have been logged out.',
                timer: 3000,
                showConfirmButton: false
            });
        <%}%>

        <%if ("success".equals(request.getAttribute("status"))) {%>
            Swal.fire({
                icon: 'success',
                title: 'Password Changed Successfully!',
                text: 'Redirecting to login page...',
                timer: 3000,
                showConfirmButton: false
            });
            setTimeout(() => {
                window.location.href = 'Login.jsp';
            }, 3000);
        <%}%>
    });
</script>

</body>
</html>
