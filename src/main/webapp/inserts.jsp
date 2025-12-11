<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Enter Order</title>
<style>
    body {
        font-family: 'Segoe UI', sans-serif;
        background-color: #cae9eb;
        margin: 0;
        padding: 0;
        color: #333;
    }

    .form-container {
        max-width: 600px;
        margin: 60px auto;
        background: #ffffff;
        padding: 35px;
        border-radius: 12px;
        box-shadow: 0 8px 20px rgba(0, 0, 0, 0.1);
        border: 1px solid #ddd;
    }

    h2 {
        text-align: center;
        color: #2c2c2c;
        font-size: 30px;
        margin-bottom: 30px;
        font-weight: 600;
    }

    table {
        width: 100%;
    }

    td {
        padding: 12px 0;
        color: #444;
        font-size: 16px;
    }

    input[type="text"],
    input[type="number"] {
        width: 100%;
        padding: 10px 14px;
        border: 1px solid #bbb;
        border-radius: 6px;
        background-color: #fefefe;
        color: #222;
        font-size: 15px;
        transition: border-color 0.3s, box-shadow 0.3s;
    }

    input[type="text"]:focus,
    input[type="number"]:focus {
        border-color: #c084fc;
        box-shadow: 0 0 6px rgba(192, 132, 252, 0.4);
        outline: none;
    }

    input[type="submit"] {
        padding: 12px 25px;
        background: linear-gradient(90deg, #6c63ff, #c084fc);
        color: white;
        font-weight: bold;
        font-size: 16px;
        border: none;
        border-radius: 30px;
        cursor: pointer;
        transition: background 0.3s, transform 0.2s;
    }

    input[type="submit"]:hover {
        background: linear-gradient(90deg, #5f57ff, #b672fc);
        transform: scale(1.05);
    }
</style>
</head>
<body>

<div class="form-container">
    <h2>Enter Order Details</h2>

    <form action="InsertServletS" method="post" onsubmit="return validateForm();">
        <table>
            <tr>
                <td>Product Name:</td>
                <td><input type="text" id="product_name" name="product_name" required></td>
            </tr>
            <tr>
                <td>Shipping Name:</td>
                <td><input type="text" id="shipping_name" name="shipping_name" required></td>
            </tr>
            <tr>
                <td>Shipping Address:</td>
                <td>
                    <input type="text" id="shipping_address" name="shipping_address" required
                           minlength="10"
                           pattern=".{10,}"
                           title="Shipping address must be at least 10 characters long.">
                </td>
            </tr>
            <tr>
                <td>Quantity:</td>
                <td>
                    <input type="number" id="quantity" name="quantity" min="1" required>
                </td>
            </tr>
            <tr>
                <td>Total Price:</td>
                <td><input type="text" id="total_amount" name="total_amount" required></td>
            </tr>
            <tr>
                <td colspan="2" style="text-align: center; padding-top: 20px;">
                    <input type="submit" value="Submit">
                </td>
            </tr>
        </table>
    </form>
</div>

<!-- JavaScript Validation -->
<script>
function validateForm() {
    const productName = document.getElementById('product_name').value.trim();
    const shippingName = document.getElementById('shipping_name').value.trim();
    const shippingAddress = document.getElementById('shipping_address').value.trim();
    const quantity = document.getElementById('quantity').value.trim();
    const totalAmount = document.getElementById('total_amount').value.trim();

    if (productName === '') {
        alert("Please enter the Product Name.");
        return false;
    }

    if (shippingName === '') {
        alert("Please enter the Shipping Name.");
        return false;
    }

    if (shippingAddress.length < 10) {
        alert("Shipping Address must be at least 10 characters long.");
        return false;
    }

    if (quantity === '' || isNaN(quantity) || parseInt(quantity) <= 0) {
        alert("Quantity must be a positive number.");
        return false;
    }

    if (totalAmount === '') {
        alert("Please enter the Total Price.");
        return false;
    }
    
    if (totalAmount === '' || isNaN(totalAmount) || parseFloat(totalAmount) <= 0) {
        alert("Total Price must be a positive number.");
        return false;
    }


    return true;
}
</script>

</body>
</html>
