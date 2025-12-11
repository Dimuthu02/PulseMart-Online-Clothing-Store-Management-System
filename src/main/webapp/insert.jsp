<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Product Management | Add New Product</title>
<link rel="stylesheet"
	href="${pageContext.request.contextPath}/css/insertProduct.css">
<link rel="stylesheet"
	href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">


<link
	href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap"
	rel="stylesheet">


</head>
<body>
<!-- SweetAlert2 CDN -->
<script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>



	<div class="container">

		<div class="sidebar">
			<div class="sidebar-header">
				<h3>
					<i class="fas fa-book"></i> <span>Product_Store</span>
				</h3>
			</div>

			<div class="sidebar-menu">
				<ul>
					<li><a href="#"> <i class="fas fa-tachometer-alt"></i> <span>Dashboard</span>
					</a></li>
					<li><a href="#" class="active"> <i class="fas fa-book"></i>
							<span>Products</span>
					</a></li>

					<li><a href="#"> <i class="fas fa-receipt"></i> <span>Orders</span>
					</a></li>
					<li><a href="#"> <i class="fas fa-cog"></i> <span>Settings</span>
					</a></li>
				</ul>
			</div>
		</div>


		<div class="main-content">
			<div class="form-header">
				<h2>Add New Product</h2>
				<a href="insert.jsp" class="back-btn"> <i
					class="fas fa-arrow-left"></i> Back to List
				</a>
			</div>

			<div class="form-card">
				<form action="InsertServlet" method="post"
					enctype="multipart/form-data" id="bookForm">
					<div class="form-group">
						<label for="name">Product Name</label> <input type="text"
							id="name" name="name" class="form-control"
							placeholder="Enter Product name" required>
					</div>

					<div class="form-group">
						<label for="brand">Brand</label> <input type="text" id="brand"
							name="brand" class="form-control" placeholder="Enter Brand name"
							required>
					</div>

					<div class="form-group">
						<label for="price">Price</label> <input type="text" id="price"
							name="price" class="form-control" placeholder="Enter price"
							required>
					</div>

					<div class="form-group">
						<label for="discription">Description</label>
						<textarea id="discription" name="discription" class="form-control"
							rows="4" placeholder="Enter book description" required></textarea>
					</div>

					<div class="form-group">
						<label>Order Image</label>
						<div class="file-upload">
							<div class="file-upload-btn">
								<div class="file-upload-text">
									<i class="fas fa-cloud-upload-alt"></i> <span>Click to
										upload or drag and drop</span> <small>JPG, PNG (Max 2MB)</small>
								</div>
								<input type="file" class="file-upload-input" name="img" id="img"
									accept="image/*" required>
							</div>
						</div>
					</div>

					<div class="preview-section">
						<div class="preview-title">Image Preview</div>
						<img id="imagePreview" class="image-preview"
							alt="Book cover preview">
					</div>

					<button type="submit" class="submit-btn">
						<i class="fas fa-save"></i> Add Product
					</button>
				</form>
			</div>
		</div>
	</div>

<script>
document.getElementById('img').addEventListener('change', function(e) {
    const file = e.target.files[0];
    if (file) {
        const reader = new FileReader();
        reader.onload = function(event) {
            const preview = document.getElementById('imagePreview');
            preview.src = event.target.result;
            preview.style.display = 'block';
        };
        reader.readAsDataURL(file);
    }
});

document.getElementById('bookForm').addEventListener('submit', function(e) {
    const name = document.getElementById('name').value.trim();
    const brand = document.getElementById('brand').value.trim();
    const price = document.getElementById('price').value.trim();
    const description = document.getElementById('discription').value.trim();
    const img = document.getElementById('img').files[0];

    // Validation part 
    
    
    if (name.length < 2) {
        e.preventDefault();
        return Swal.fire({
            icon: 'error',
            title: 'Invalid Name',
            text: 'Product name must be at least 2 characters.'
        });
    }

    if (brand.length < 2) {
        e.preventDefault();
        return Swal.fire({
            icon: 'error',
            title: 'Invalid Brand',
            text: 'Brand name must be at least 2 characters.'
        });
    }

    if (isNaN(price) || parseFloat(price) <= 0) {
        e.preventDefault();
        return Swal.fire({
            icon: 'error',
            title: 'Invalid Price',
            text: 'Please enter a valid positive number for price.'
        });
    }

    if (description.length < 10) {
        e.preventDefault();
        return Swal.fire({
            icon: 'error',
            title: 'Invalid Description',
            text: 'Description must be at least 10 characters.'
        });
    }

    if (img && img.size > 2 * 1024 * 1024) {
        e.preventDefault();
        return Swal.fire({
            icon: 'error',
            title: 'Image Too Large',
            text: 'Please upload an image smaller than 2MB.'
        });
    }

    // Optional: Confirmation before submission
    e.preventDefault();
    Swal.fire({
        title: 'Confirm Submission',
        text: 'Are you sure you want to submit the product?',
        icon: 'question',
        showCancelButton: true,
        confirmButtonText: 'Yes, submit it!',
        cancelButtonText: 'Cancel'
    }).then((result) => {
        if (result.isConfirmed) {
            document.getElementById('bookForm').submit();
        }
    });
});
</script>


</body>

</html>