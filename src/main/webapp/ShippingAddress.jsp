<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="userPackage.UserModel" %>
<%
    UserModel user = (UserModel) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Update Home Address</title>
<link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
<script src="https://cdnjs.cloudflare.com/ajax/libs/jquery/3.6.0/jquery.min.js"></script>
<style>
body { background-color: #f8f9fa; }
.card { margin-top: 50px; padding: 20px; box-shadow: 0px 0px 10px rgba(0, 0, 0, 0.1); }
</style>
</head>
<body>

<div class="container">
    <div class="row justify-content-center">
        <div class="col-md-6">
            <div class="card">
                <h3 class="text-center">Update Home Address</h3>
                <form action="UpdateServletuser" method="POST">
                    <input type="hidden" name="id" value="<%= user.getId() %>">
                    <input type="hidden" name="name" value="<%= user.getName() %>">
                    <input type="hidden" name="email" value="<%= user.getEmail() %>">
                    <input type="hidden" name="mobile" value="<%= user.getMobile() %>">
                    <input type="hidden" name="password" value="<%= user.getPassword() %>">
                    <input type="hidden" name="gender" value="<%= user.getGender() %>">
                    <input type="hidden" name="role" value="<%= user.getRole() %>">
                    <input type="hidden" name="height_cm" value="<%= user.getHeightCm() %>">
                    <input type="hidden" name="chest_cm" value="<%= user.getChestCm() %>">
                    <input type="hidden" name="waist_cm" value="<%= user.getWaistCm() %>">

                    <div class="form-group">
                        <label>Address Line</label>
                        <input type="text" name="addressLine" class="form-control" value="<%= user.getAddressLine() %>" required>
                    </div>
                    <div class="form-group">
                        <label>City</label>
                        <input type="text" name="city" class="form-control" value="<%= user.getCity() %>" required>
                    </div>
                    <div class="form-group">
                        <label>Postal Code</label>
                        <input type="text" name="postal_code" class="form-control" value="<%= user.getPostalCode() %>" required>
                    </div>
                    <button type="submit" class="btn btn-primary btn-block">Update Address</button>
                    <a href="UserProfile.jsp" class="btn btn-secondary btn-block">Back to My Profile</a>
                </form>
            </div>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
<%
    String status = (String) request.getAttribute("status");
    if ("success".equals(status)) {
%>
<script>
Swal.fire({ icon: 'success', title: 'Address Updated!', text: 'Your home address has been saved.', timer: 3000, showConfirmButton: false });
</script>
<% } else if ("error".equals(status)) { %>
<script>
Swal.fire({ icon: 'error', title: 'Update Failed!', text: 'Please try again.', timer: 3000, showConfirmButton: false });
</script>
<% } %>
</body>
</html>




