<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Product Table</title>
<style>
    body {
        font-family: 'Segoe UI', sans-serif;
        background-color: #fffefe;
        margin: 0;
        padding: 0;
        color: #333;
    }

    header {
        background-color: #6c63ff;
        padding: 10px 20px;
    }

    nav {
        display: flex;
        justify-content: space-between;
        align-items: center;
        max-width: 1100px;
        margin: auto;
    }

    .logo-text {
        font-size: 22px;
        font-weight: bold;
        color: #ffffff;
    }

    ul.nav-links {
        list-style: none;
        display: flex;
        gap: 20px;
        margin: 0;
        padding: 0;
    }

    ul.nav-links li a {
        color: #ffffff;
        text-decoration: none;
        font-size: 16px;
        padding: 8px 16px;
        border-radius: 6px;
        background-color: transparent;
        transition: background 0.3s ease, color 0.3s ease;
        border: 1px solid transparent;
    }

    ul.nav-links li a:hover {
        background-color: rgba(255, 255, 255, 0.15);
        border: 1px solid #ffffff44;
        color: #ffffff;
    }

    h2 {
        text-align: center;
        color: #6c63ff;
        font-size: 32px;
        margin-top: 30px;
    }

    /* Styled search input */
    #searchInput {
        display: block;
        margin: 20px auto;
        padding: 10px 15px;
        font-size: 16px;
        width: 300px;
        border: 1px solid #ccc;
        border-radius: 8px;
        box-shadow: 0 4px 12px rgba(0, 0, 0, 0.05);
        transition: 0.3s;
    }

    #searchInput:focus {
        outline: none;
        border-color: #6c63ff;
        box-shadow: 0 0 10px rgba(108, 99, 255, 0.3);
    }

    table {
        width: 100%;
        max-width: 1100px;
        margin: 30px auto;
        border-collapse: collapse;
        background-color: #ffffff;
        border-radius: 12px;
        box-shadow: 0 8px 20px rgba(0, 0, 0, 0.15);
        overflow: hidden;
    }

    th {
        background-color: #6c63ff;
        color: #fff;
        padding: 14px;
        font-size: 16px;
        border-bottom: 1px solid #ccc;
    }

    td {
        padding: 12px;
        text-align: center;
        font-size: 15px;
        border-bottom: 1px solid #eee;
    }

    tr:nth-child(even) {
        background-color: #f8f8f8;
    }

    tr:hover {
        background-color: #f0ebf5;
    }

    button {
        padding: 6px 14px;
        font-size: 14px;
        border: none;
        border-radius: 6px;
        cursor: pointer;
        transition: transform 0.2s, background 0.3s;
    }

    button:hover {
        transform: scale(1.05);
    }

    .update-btn {
        background-color: #28a745;
        color: #fff;
    }

    .delete-btn {
        background-color: #dc3545;
        color: #fff;
    }

    a {
        text-decoration: none;
    }

    form {
        display: inline;
    }
</style>
</head>
<body>

<!-- Navigation Bar -->
<header>
    <nav>
        <div class="logo-text">Pulsemart Clothes Store</div>
        <ul class="nav-links">
            <li><a href="GetdisplayServlet">Home</a></li>
            <li><a href="getshop">Shop</a></li>
        </ul>
    </nav>
</header>

<!-- Title -->
<h2>Product Table</h2>

<!-- Search Input -->
<input type="text" id="searchInput" placeholder="Search by product name...">

<!-- Product Table -->
<table>
    <thead>
        <tr>
            <th>ID</th>
            <th>Product Name</th>
            <th>Shipping Name</th>
            <th>Shipping Address</th>
            <th>Quantity</th>
            <th>Total Price</th>
            <th>Action</th>
        </tr>
    </thead>
    <tbody id="productTable">
        <c:forEach var="order1" items="${allOrders}">
        <tr>
            <td>${order1.id}</td>
            <td>${order1.product_name}</td>
            <td>${order1.shipping_name}</td>
            <td>${order1.shipping_address}</td>
            <td>${order1.quantity}</td>
            <td>${order1.total_amount}</td>
            <td>
                <a href="updates.jsp?id=${order1.id}&product_name=${order1.product_name}&shipping_name=${order1.shipping_name}&shipping_address=${order1.shipping_address}&quantity=${order1.quantity}&total_amount=${order1.total_amount}">
                    <button class="update-btn">Update</button>
                </a>
                <form action="DeleteServlets" method="post">
                    <input type="hidden" name="id" value="${order1.id}"/>
                    <button class="delete-btn">Delete</button>
                </form>
            </td>
        </tr>
        </c:forEach>
    </tbody>
</table>

<!-- JavaScript for filtering -->
<script>
function filterTable() {
    const input = document.getElementById("searchInput");
    const filter = input.value.toUpperCase();
    const table = document.getElementById("productTable");
    const rows = table.getElementsByTagName("tr");

    for (let i = 0; i < rows.length; i++) {
        const productNameCell = rows[i].getElementsByTagName("td")[1];
        if (productNameCell) {
            const txtValue = productNameCell.textContent || productNameCell.innerText;
            if (txtValue.toUpperCase().indexOf(filter) > -1) {
                rows[i].style.display = "";
            } else {
                rows[i].style.display = "none";
            }
        }
    }
}

document.getElementById("searchInput").addEventListener("input", filterTable);
</script>

</body>
</html>




