<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ page import="java.net.URLDecoder"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Edit FAQ</title>
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css"
	rel="stylesheet">
<script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
</head>
<body style="background-color: #f8f9fa;">
	<%
	String id = request.getParameter("id");
	String question = URLDecoder.decode(request.getParameter("question"), "UTF-8");
	String answer = URLDecoder.decode(request.getParameter("answer"), "UTF-8");
	String category = URLDecoder.decode(request.getParameter("category"), "UTF-8");
	String publishedDate = URLDecoder.decode(request.getParameter("publishedDate"), "UTF-8");
	%>

	<div class="container mt-5 shadow p-4 bg-white rounded">
		<div class="d-flex justify-content-between align-items-center mb-4">
			<h2 class="text-primary fw-bold">Edit FAQ</h2>
			<a href="faqdisplay.jsp"
				class="btn btn-secondary btn-sm rounded-pill">⬅ Back to FAQ List</a>
		</div>

		<form method="post" action="faqupdateservlet"
			onsubmit="return validateForm()">
			<div class="mb-3">
				<label class="form-label fw-semibold">ID</label> <input type="text"
					class="form-control shadow-sm rounded-pill px-3" name="id"
					value="<%=id%>" readonly>
			</div>

			<div class="mb-3">
				<label class="form-label fw-semibold">Question</label> <input
					type="text" class="form-control shadow-sm rounded-pill px-3"
					id="question" name="question" value="<%=question%>" required>
			</div>

			<div class="mb-3">
				<label class="form-label fw-semibold">Answer</label> <input
					type="text" class="form-control shadow-sm rounded-pill px-3"
					name="answer" value="<%=answer%>" required>
			</div>

			<div class="mb-3">
				<label class="form-label fw-semibold">Category</label> <input
					type="text" class="form-control shadow-sm rounded-pill px-3"
					id="category" name="category" value="<%=category%>" readonly>
			</div>

			<div class="mb-4">
				<label class="form-label fw-semibold">Published Date</label> <input
					type="text" class="form-control shadow-sm rounded-pill px-3"
					name="publishedDate" value="<%=publishedDate%>" readonly>
			</div>

			<div class="text-center">
				<button type="submit"
					class="btn btn-primary btn-sm rounded-pill px-4">Update
					FAQ</button>
			</div>
		</form>
	</div>


	<script>
		function validateForm() {
			const question = document.getElementById("question").value.trim();
			const category = document.getElementById("category").value.trim();
			const onlyDigits = /^\d+$/;

			if (onlyDigits.test(question)) {
				Swal.fire({
					icon : 'warning',
					title : 'Invalid Question',
					text : 'Question cannot be only digits!'
				});
				return false;
			}

			if (question.length <= 5) {
				Swal.fire({
					icon : 'warning',
					title : 'Question Too Short',
					text : 'Question must be more than 5 characters long!'
				});
				return false;
			}
			
			   if (/^\d+$/.test(question)) {
			        e.preventDefault();
			        return Swal.fire({
			            icon: 'error',
			            title: 'Invalid Question Format',
			            text: 'Question must not consist of numbers only.'
			        });
			    }

			if (onlyDigits.test(category)) {
				Swal.fire({
					icon : 'warning',
					title : 'Invalid Category',
					text : 'Category cannot be only digits!'
				});
				return false;
			}

			return true;
		}
	</script>


	<%
	String msg = request.getParameter("msg");
	if ("updateerror".equals(msg)) {
	%>
	<script>
		Swal.fire({
			icon : 'error',
			title : 'Update Failed',
			text : 'Cannot update FAQ. Please try again!'
		});
	</script>
	<%
	}
	%>
</body>
</html>