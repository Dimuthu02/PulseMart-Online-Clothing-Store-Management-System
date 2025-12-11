<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>FAQ Management | Add FAQ</title>


<script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>


<link rel="stylesheet"
	href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">


<link
	href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600&display=swap"
	rel="stylesheet">


<link rel="stylesheet"
	href="${pageContext.request.contextPath}/css/insertProduct.css">
</head>
<body>

	<div class="container">
		<div class="sidebar">
			<div class="sidebar-header">
				<h3>
					<i class="fas fa-question-circle"></i> <span>FAQ_Store</span>
				</h3>
			</div>
			<div class="sidebar-menu">
				<ul>
					<li><a href="#"><i class="fas fa-tachometer-alt"></i> <span>Dashboard</span></a></li>
					<li><a href="#" class="active"><i
							class="fas fa-question-circle"></i> <span>FAQs</span></a></li>
					<li><a href="#"><i class="fas fa-receipt"></i> <span>Orders</span></a></li>
					<li><a href="#"><i class="fas fa-cog"></i> <span>Settings</span></a></li>
				</ul>
			</div>
		</div>

		<div class="main-content">
			<div class="form-header">
				<h2>Add New FAQ</h2>
				<a href="display.jsp" class="back-btn"><i
					class="fas fa-arrow-left"></i> Back to List</a>
			</div>

			<div class="form-card">
				<form method="post" action="Faqinsertservlet" id="faqForm">
					<div class="form-group">
						<label for="question">Question</label> <input type="text"
							id="question" name="question" class="form-control"
							placeholder="Enter FAQ question" required>
					</div>

					<div class="form-group">
						<label for="answer">Answer</label>
						<textarea id="answer" name="answer" class="form-control" rows="4"
							placeholder="Enter answer" required></textarea>
					</div>

					<div class="form-group">
						<label for="category">Category</label> <select name="category"
							id="category" class="form-control" required>
							<option value="">-- Select Category --</option>
							<option value="Orders & Tracking">Orders & Tracking</option>
							<option value="Shipping & Delivery">Shipping & Delivery</option>
							<option value="Returns & Refunds">Returns & Refunds</option>
							<option value="Payments & Billing">Payments & Billing</option>
							<option value="Product Information">Product Information</option>
						</select>
					</div>

					<div class="form-group">
						<label for="publisheddate">Published Date</label> <input
							type="date" id="publisheddate" name="publisheddate"
							class="form-control" required>
					</div>

					<button type="submit" class="submit-btn">
						<i class="fas fa-save"></i> Add FAQ
					</button>
				</form>
			</div>
		</div>
	</div>

	<script>
document.getElementById('faqForm').addEventListener('submit', function (e) {
    const question = document.getElementById('question').value.trim();
    const answer = document.getElementById('answer').value.trim();
    const category = document.getElementById('category').value;
    const publishedDate = document.getElementById('publisheddate').value;

    if (question.length < 5) {
        e.preventDefault();
        return Swal.fire({
            icon: 'error',
            title: 'Invalid Question',
            text: 'Question must be at least 5 characters long.'
        });
    }
    
    if (/^\d+$/.test(question)) {
        e.preventDefault();
        return Swal.fire({
            icon: 'error',
            title: 'Invalid Question Format',
            text: 'Question must not consist of numbers only.'
        });
    }


    if (!category) {
        e.preventDefault();
        return Swal.fire({
            icon: 'error',
            title: 'Missing Category',
            text: 'Please select a category.'
        });
    }

    if (!publishedDate) {
        e.preventDefault();
        return Swal.fire({
            icon: 'error',
            title: 'Missing Date',
            text: 'Please select a published date.'
        });
    }

    e.preventDefault();
    Swal.fire({
        title: 'Confirm Submission',
        text: 'Are you sure you want to add this FAQ?',
        icon: 'question',
        showCancelButton: true,
        confirmButtonText: 'Yes, add it!',
        cancelButtonText: 'Cancel'
    }).then((result) => {
        if (result.isConfirmed) {
            document.getElementById('faqForm').submit();
        }
    });
});
</script>

</body>
</html>