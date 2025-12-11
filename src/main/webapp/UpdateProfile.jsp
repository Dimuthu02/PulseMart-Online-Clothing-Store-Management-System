<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ page import="userPackage.UserModel"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Update Profile</title>


<link rel="stylesheet"
	href="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
<script
	src="https://cdnjs.cloudflare.com/ajax/libs/jquery/3.6.0/jquery.min.js"></script>

<style>
body {
	background-color: #f8f9fa;
}

.card {
	margin-top: 50px;
	padding: 20px;
	box-shadow: 0px 0px 10px rgba(0, 0, 0, 0.1);
}
</style>
</head>
<body>

	<%
	UserModel user = (UserModel) session.getAttribute("user");
	%>

	<div class="container">
		<div class="row justify-content-center">
			<div class="col-md-6">
				<div class="card">
					<h3 class="text-center">Update Your Profile</h3>
					<form action="UpdateServletuser" method="POST">
						<input type="hidden" name="height_cm"
							value="<%=user.getHeightCm()%>"> <input type="hidden"
							name="chest_cm" value="<%=user.getChestCm()%>"> <input
							type="hidden" name="waist_cm" value="<%=user.getWaistCm()%>">
						<input type="hidden" name="addressLine"
							value="<%=user.getAddressLine()%>"> <input
							type="hidden" name="city" value="<%=user.getCity()%>">
						<input type="hidden" name="postal_code"
							value="<%=user.getPostalCode()%>">

						<div class="form-group">
							<label>ID</label> <input type="text" name="id"
								class="form-control"
								value="<%=user != null ? user.getId() : ""%>" readonly>
						</div>
						<div class="form-group">
							<label>Name</label> <input type="text" name="name"
								class="form-control"
								value="<%=user != null ? user.getName() : ""%>" required>
						</div>
						<div class="form-group">
							<label>Email</label> <input type="email" name="email"
								class="form-control"
								value="<%=user != null ? user.getEmail() : ""%>" required>
						</div>
						<div class="form-group">
							<label>Mobile</label> <input type="text" name="mobile"
								class="form-control"
								value="<%=user != null ? user.getMobile() : ""%>" required>
						</div>

						<div class="form-group">
							<label>Password</label> <input type="password"
								name="dummyPassword" class="form-control" value="********"
								readonly>
						</div>
						<input type="hidden" name="password"
							value="<%=user != null ? user.getPassword() : ""%>">

						<div class="form-group">
							<label>Gender</label> <input type="text" name="gender"
								class="form-control"
								value="<%=user != null ? user.getGender() : ""%>" readonly>
						</div>

						<div class="form-group">
							<label>Role</label> <input type="text" name="role"
								class="form-control"
								value="<%=user != null ? user.getRole() : ""%>" readonly>
						</div>

						<button type="submit" class="btn btn-primary btn-block">Update
							Profile</button>
						<a href="UserProfile.jsp?id=<%=user.getId()%>"
							class="btn btn-secondary btn-block">Back to My Profile</a>
					</form>
				</div>
			</div>
		</div>
	</div>

	<!-- SweetAlert -->
	<script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>

	<script>
		document.querySelector("form").addEventListener(
				"submit",
				function(event) {
					const mobile = document
							.querySelector("input[name='mobile']").value;
					const mobilePattern = /^\d{10}$/;

					if (!mobilePattern.test(mobile)) {
						event.preventDefault();
						Swal.fire("Invalid Mobile Number",
								"Mobile number must be exactly 10 digits.",
								"error");
					}
				});
	</script>

</body>
</html>


