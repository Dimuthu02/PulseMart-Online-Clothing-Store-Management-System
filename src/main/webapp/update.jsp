<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Update Product Details</title>
<style>
    * {
        box-sizing: border-box;
        margin: 0;
        padding: 0;
    }

    body {
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        background: linear-gradient(135deg, #e0eafc, #cfdef3);
        min-height: 100vh;
        display: flex;
        justify-content: center;
        align-items: center;
        padding: 20px;
    }

    .container {
        background: #ffffff;
        padding: 40px 45px;
        border-radius: 16px;
        box-shadow: 0 12px 30px rgba(0, 0, 0, 0.15);
        max-width: 520px;
        width: 100%;
        transition: all 0.3s ease;
    }

    h2 {
        text-align: center;
        color: #2c3e50;
        font-size: 28px;
        margin-bottom: 30px;
        letter-spacing: 1px;
    }

    form table {
        width: 100%;
        border-spacing: 0 18px;
    }

    form td:first-child {
        font-weight: 600;
        color: #34495e;
        width: 30%;
        vertical-align: middle;
    }

    form input[type="text"] {
        width: 100%;
        padding: 12px 15px;
        border: 1.5px solid #ccc;
        border-radius: 10px;
        font-size: 1rem;
        transition: 0.3s;
        outline: none;
        background-color: #fefefe;
    }

    form input[type="text"]:focus {
        border-color: #3498db;
        box-shadow: 0 0 8px rgba(52, 152, 219, 0.3);
    }

    form input[readonly] {
        background-color: #f4f6f8;
        color: #999;
        cursor: not-allowed;
        border-color: #ddd;
    }

    form input[type="submit"] {
        width: 100%;
        padding: 14px;
        background: #3498db;
        color: white;
        font-weight: bold;
        font-size: 1.1rem;
        border: none;
        border-radius: 10px;
        cursor: pointer;
        margin-top: 25px;
        transition: background 0.3s ease, transform 0.2s;
    }

    form input[type="submit"]:hover {
        background: #2980b9;
        transform: translateY(-1px);
    }

    @media (max-width: 600px) {
        .container {
            padding: 25px;
        }

        h2 {
            font-size: 24px;
        }

        form td:first-child {
            font-size: 0.95rem;
        }
    }
</style>

<script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
</head>
<body>

<div class="container">
<%
    String id = request.getParameter("id");    
    String name = request.getParameter("name");
    String brand = request.getParameter("brand");
    String price = request.getParameter("price");
    String discription = request.getParameter("discription");
    String imagePath = request.getParameter("imagePath");
%>

<h2>Update Product Details</h2>
<form id="updateForm" action="UpdateServlet" method="post">
    <table>
        <tr>
            <td>ID:</td>
            <td><input type="text" name="id" value="<%=id%>" readonly></td>
        </tr>
        <tr>
            <td>Name:</td>
            <td><input type="text" id="name" name="name" value="<%=name%>" required></td>
        </tr>
        <tr>
            <td>Brand:</td>
            <td><input type="text" id="brand" name="brand" value="<%=brand%>" required></td>
        </tr>
        <tr>
            <td>Price:</td>
            <td><input type="text" id="price" name="price" value="<%=price%>" required></td>
        </tr>
        <tr>
            <td>Description:</td>
            <td><input type="text" id="description" name="discription" value="<%=discription%>" required></td>
        </tr>
        <tr>
            <td>Image URL:</td>
            <td><input type="text" name="imagePath" value="<%=imagePath%>" readonly></td>
        </tr>
        <tr>
            <td colspan="2"><input type="submit" value="Update Product"></td>
        </tr>
    </table>
</form>
</div>

<script>
document.getElementById("updateForm").addEventListener("submit", function(e) {
    const name = document.getElementById("name").value.trim();
    const brand = document.getElementById("brand").value.trim();
    const price = document.getElementById("price").value.trim();
    const description = document.getElementById("description").value.trim();

    // Validate Name
    if (name.length < 2) {
        e.preventDefault();
        Swal.fire("Invalid Name", "Name must be at least 2 characters long.", "error");
        return;
    }

    // Validate Brand
    if (brand.length < 2) {
        e.preventDefault();
        Swal.fire("Invalid Brand", "Brand must be at least 2 characters long.", "error");
        return;
    }

    // Validate Price
    if (isNaN(price) || parseFloat(price) <= 0) {
        e.preventDefault();
        Swal.fire("Invalid Price", "Price must be a valid positive number.", "error");
        return;
    }

    // Validate Description
    if (description.length < 10) {
        e.preventDefault();
        Swal.fire("Invalid Description", "Description must be at least 10 characters.", "error");
        return;
    }
});
</script>

</body>
</html>
