pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Admin Dashboard | Product Management</title>
<link rel="stylesheet"
	href="${pageContext.request.contextPath}/css/displayProduct.css">
<link rel="stylesheet"
	href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
<link
	href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap"
	rel="stylesheet">
<script src="${pageContext.request.contextPath}/home.js"></script>
<script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>

</head>
<body>
	<div class="sidebar">
		<div class="sidebar-header">
			<h3>
				<i class="fas fa-store"></i> <span>Admins Panel</span>
			</h3>
		</div>
		<div class="sidebar-menu">
			<ul>
				<li><a href="display.jsp" class="active"><i
						class="fas fa-tachometer-alt"></i><span>Dashboard</span></a></li>
				<li><a href="#"><i class="fas fa-box-open"></i><span>Products</span></a></li>
				<li><a href="#"><i class="fas fa-users"></i><span>Orders</span></a></li>
				<li><a href="faqinsert.jsp"><i class="fas fa-receipt"></i><span>FAQ</span></a></li>
				<li><a href="#"><i class="fas fa-cog"></i><span>Settings</span></a></li>
			</ul>
		</div>
	</div>

	<!-- ========== MAIN CONTENT ========== -->
	<div class="main-content">
		<!-- Header -->
		<div class="header">
			<div class="header-left">
				<h2>Product Management</h2>
			</div>
			<div class="header-right">
				<div class="user-profile">
					<div class="user-info">
						<!-- Optionally show user info -->
					</div>
				</div>


				<!-- Logout Button -->
				<a href="GetdisplayServlet" class="logout-button" id="logoutBtn"
					style="display: inline-flex; align-items: center; gap: 6px; background-color: #e74c3c; color: white; padding: 8px 16px; border-radius: 6px; font-weight: 500; text-decoration: none;">
					<i class="fas fa-sign-out-alt"></i> Logout
				</a>





			</div>
		</div>

		<div class="content-wrapper">
			<div class="card-container">
				<div class="card">
					<div class="card-header">
						<div>
							<div class="card-title">Total Products</div>
							<div class="card-value">${allCloths.size()}</div>
						</div>
						<div class="card-icon blue">
							<i class="fas fa-box"></i>
						</div>
					</div>
					<div class="card-footer">
						<i class="fas fa-arrow-up"></i> 12% from last month
					</div>
				</div>
				<div class="card">
					<div class="card-header">
						<div>
							<div class="card-title">Active Orders</div>
							<div class="card-value">24</div>
						</div>
						<div class="card-icon green">
							<i class="fas fa-shopping-cart"></i>
						</div>
					</div>
					<div class="card-footer">
						<i class="fas fa-arrow-up"></i> 8% from last month
					</div>
				</div>
				<div class="card">
					<div class="card-header">
						<div>
							<div class="card-title">Total Revenue</div>
							<div class="card-value">Rs.12,345</div>
						</div>
						<div class="card-icon purple">
							<i class="fas fa-dollar-sign"></i>
						</div>
					</div>
					<div class="card-footer">
						<i class="fas fa-arrow-up"></i> 15% from last month
					</div>
				</div>
				<div class="card">
					<div class="card-header">
						<div>
							<div class="card-title">New Customers</div>
							<div class="card-value">42</div>
						</div>
						<div class="card-icon orange">
							<i class="fas fa-user-plus"></i>
						</div>
					</div>
					<div class="card-footer">
						<i class="fas fa-arrow-down"></i> 5% from last month
					</div>
				</div>
			</div>

			<!-- Products Table -->
			<div class="table-section">
				<div class="section-header">
					<h3 class="section-title">All Products</h3>
					<div class="section-actions">
						<a href="insert.jsp" class="add-product-btn"><i
							class="fas fa-plus"></i> Add Product</a>
					</div>
				</div>

				<!-- Search Box -->
				<div class="search-box">
					<i class="fas fa-search"></i> <input type="text" id="searchInput"
						placeholder="Search products..." onkeyup="filterTable()">
				</div>

				<table class="data-table">
					<thead>
						<tr>
							<th>ID</th>
							<th>Product</th>
							<th>Brand</th>
							<th>Price</th>
							<th>Description</th>
							<th>Actions</th>
						</tr>
					</thead>
					<tbody>
						<c:forEach var="cloth" items="${allCloths}">
							<tr>
								<td>${cloth.id}</td>
								<td>
									<div style="display: flex; align-items: center; gap: 10px;">
										<img src="${cloth.imagePath}" alt="Product Image"
											style="width: 60px; height: 60px; object-fit: cover; border-radius: 5px; border: 1px solid #ddd;">
										<span>${cloth.name}</span>
									</div>
								</td>
								<td>${cloth.brand}</td>
								<td>Rs.${cloth.price}</td>
								<td><span
									style="display: -webkit-box; -webkit-line-clamp: 2; -webkit-box-orient: vertical; overflow: hidden; text-overflow: ellipsis;">
										${cloth.discription} </span></td>
								<td>
									<div class="action-buttons">
										<a
											href="update.jsp?id=${cloth.id}&name=${cloth.name}&brand=${cloth.brand}&price=${cloth.price}&discription=${cloth.discription}&imagePath=${cloth.imagePath}"
											class="btn btn-primary btn-sm"> <i class="fas fa-edit"></i>
											update
										</a>
										<form action="DeleteServlet" method="post"
											style="display: inline;">
											<input type="hidden" name="id" value="${cloth.id}">
											<button type="submit" class="btn btn-danger btn-sm">
												<i class="fas fa-trash"></i> Delete
											</button>
										</form>
									</div>
								</td>
							</tr>
						</c:forEach>
					</tbody>
				</table>
			</div>
		</div>
	</div>

	<script>
		function filterTable() {
			var input, filter, table, tr, td, i, j, txtValue;
			input = document.getElementById("searchInput");
			filter = input.value.toUpperCase();
			table = document.querySelector(".data-table");
			tr = table.getElementsByTagName("tr");

			for (i = 1; i < tr.length; i++) {
				td = tr[i].getElementsByTagName("td");
				let rowVisible = false;

				for (j = 0; j < td.length; j++) {
					if (td[j]) {
						txtValue = td[j].textContent || td[j].innerText;
						if (txtValue.toUpperCase().indexOf(filter) > -1) {
							rowVisible = true;
							break;
						}
					}
				}

				tr[i].style.display = rowVisible ? "" : "none";
			}
		}
	</script>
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