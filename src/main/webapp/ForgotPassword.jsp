<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Forgot Password</title>
<link
	href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css"
	rel="stylesheet">
<script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
<script
	src="https://cdnjs.cloudflare.com/ajax/libs/jquery/3.6.0/jquery.min.js"></script>
<style>
body {
	background-color: #f8f9fa;
}

.card {
	margin-top: 60px;
	padding: 30px;
	box-shadow: 0px 0px 10px rgba(0, 0, 0, 0.1);
	border-radius: 10px;
}
</style>
</head>
<body>

	<div class="container">
		<div class="row justify-content-center">
			<div class="col-md-6">
				<div class="card">
					<h3 class="text-center">Forgot Password?</h3>
					<p class="text-center">Enter your registered email. We will
						send you an OTP to reset your password.</p>

					<form action="forgotPassword" method="POST">
						<div class="form-group">
							<label>Email Address</label> <input type="email" name="email"
								class="form-control" required>
						</div>
						<button type="submit" class="btn btn-primary btn-block">Send
							OTP</button>
						<a href="Login.jsp" class="btn btn-secondary btn-block">Back
							to Login</a>
					</form>
				</div>
			</div>
		</div>
	</div>

	<%
	String status = (String) request.getAttribute("status");
	%>
	<script>
		
	<%if ("notfound".equals(status)) {%>
		Swal.fire({
			icon : 'error',
			title : 'Email Not Found',
			text : 'This email is not registered in our database.',
			timer : 3000,
			showConfirmButton : false
		});
	<%}%>
		
	</script>

</body>
</html>
