<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Validate OTP</title>


<link
	href="https://maxcdn.bootstrapcdn.com/bootstrap/3.3.7/css/bootstrap.min.css"
	rel="stylesheet">
<script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
<link
	href="https://maxcdn.bootstrapcdn.com/font-awesome/4.5.0/css/font-awesome.min.css"
	rel="stylesheet">


<script src="https://code.jquery.com/jquery-3.3.1.min.js"></script>
<script
	src="https://maxcdn.bootstrapcdn.com/bootstrap/3.3.7/js/bootstrap.min.js"></script>

<style>
body {
	background-color: #f8f9fa;
}

.form-gap {
	padding-top: 70px;
}

.panel {
	border-radius: 10px;
	box-shadow: 0px 4px 8px rgba(0, 0, 0, 0.1);
}

.panel-body {
	padding: 30px;
}

.btn-primary {
	background-color: #007bff;
	border: none;
	border-radius: 5px;
}

.btn-primary:hover {
	background-color: #0056b3;
}

.text-danger {
	font-weight: bold;
}
</style>
</head>
<body>
	<div class="form-gap"></div>
	<div class="container">
		<div class="row justify-content-center">
			<div class="col-md-6 col-md-offset-3">
				<div class="panel panel-default">
					<div class="panel-body text-center">
						<h3>
							<i class="fa fa-lock fa-4x"></i>
						</h3>
						<h2 class="text-center">Enter OTP</h2>
						<p class="text-muted">Please enter the OTP sent to your email.</p>

						<%
						if (request.getAttribute("message") != null) {
						%>
						<p class="text-danger"><%=request.getAttribute("message")%></p>
						<%
						}
						%>

						<form id="otp-form" action="ValidateOtp" method="post"
							class="form">
							<div class="form-group">
								<div class="input-group">
									<span class="input-group-addon"><i
										class="glyphicon glyphicon-lock"></i></span> <input id="otp"
										name="otp" placeholder="Enter OTP" class="form-control"
										type="text" required>
								</div>
							</div>

							<div class="form-group">
								<input name="recover-submit"
									class="btn btn-lg btn-primary btn-block" value="Verify OTP"
									type="submit">
							</div>

							<input type="hidden" name="token" value="">
						</form>

						<div class="text-center">
							<a href="ForgotPassword.jsp" class="btn btn-link">Resend OTP</a>
							| <a href="Login.jsp" class="btn btn-link">Back to Login</a>
						</div>
					</div>
				</div>
			</div>
		</div>
	</div>
	<%
	String status = (String) request.getAttribute("status");
	%>
	<script>
    let status = "<%=status != null ? status : ""%>
		";
		if (status === "success") {
			Swal.fire({
				icon : 'success',
				title : 'OTP Sent!',
				text : 'Check your email for the OTP to reset your password.',
				timer : 3000,
				showConfirmButton : false
			});
		}
	</script>



</body>
</html>