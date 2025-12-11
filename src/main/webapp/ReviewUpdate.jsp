<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Update Review</title>
<style>
    body {
        font-family: 'Arial', sans-serif;
        background-color: #f5f5f5;
        margin: 0;
        padding: 20px;
    }
    h2 {
        color: #333;
        text-align: center;
        margin-bottom: 30px;
    }
    form {
        max-width: 500px;
        margin: 0 auto;
        background: white;
        padding: 30px;
        border-radius: 8px;
        box-shadow: 0 0 15px rgba(0,0,0,0.1);
    }
    table {
        width: 100%;
    }
    td {
        padding: 10px;
    }
    input[type="text"], input[type="number"] {
        width: 100%;
        padding: 8px;
        border: 1px solid #ddd;
        border-radius: 4px;
        box-sizing: border-box;
    }
    input[readonly] {
        background-color: #f0f0f0;
    }
    input[type="submit"] {
        background-color: #2196F3;
        color: white;
        padding: 10px 15px;
        border: none;
        border-radius: 4px;
        cursor: pointer;
        font-size: 16px;
        width: 100%;
    }
    input[type="submit"]:hover {
        background-color: #0b7dda;
    }
    .error {
        color: red;
        font-size: 12px;
        margin-top: 5px;
        display: none;
    }
</style>
</head>
<body>
<h2>Update Review</h2>
<%
String review_id = request.getParameter("review_id");
String item_name = request.getParameter("item_name");
String review_text = request.getParameter("review_text");
String customer_name = request.getParameter("customer_name");
String star_mark = request.getParameter("star_mark");
%>
<form action="ReviewUpdateServlet" method="POST" onsubmit="return validateForm()">
<table>
    <tr>
        <td>Review ID:</td>
        <td><input type="text" name="review_id" value="<%=review_id%>" readonly></td>
    </tr>
    <tr>
        <td>Item Name:</td>
        <td>
            <input type="text" name="item_name" id="item_name" value="<%=item_name%>" required>
            <div id="item_name_error" class="error">Item name must be between 2 and 100 characters</div>
        </td>
    </tr>
    <tr>
        <td>Review Text:</td>
        <td>
            <input type="text" name="review_text" id="review_text" value="<%=review_text%>" required>
            <div id="review_text_error" class="error">Review text must be between 10 and 500 characters</div>
        </td>
    </tr>
    <tr>
        <td>Customer Name:</td>
        <td>
            <input type="text" name="customer_name" id="customer_name" value="<%=customer_name%>" required>
            <div id="customer_name_error" class="error">Customer name must be between 2 and 50 characters</div>
        </td>
    </tr>
    <tr>
        <td>Star Mark (1-5):</td>
        <td>
            <input type="number" name="star_mark" id="star_mark" min="1" max="5" value="<%=star_mark%>" required>
            <div id="star_mark_error" class="error">Rating must be between 1 and 5</div>
        </td>
    </tr>
    <tr> 
        <td colspan="2"><input type="submit" value="Update"></td>
    </tr>
</table>
</form>

<script>
function validateForm() {
    let isValid = true;
    
    // Validate item name (2-100 characters)
    const itemName = document.getElementById('item_name').value.trim();
    if (itemName.length < 2 || itemName.length > 100) {
        document.getElementById('item_name_error').style.display = 'block';
        isValid = false;
    } else {
        document.getElementById('item_name_error').style.display = 'none';
    }
    
    
    // Validate customer name (2-50 characters)
    const customerName = document.getElementById('customer_name').value.trim();
    if (customerName.length < 2 || customerName.length > 50) {
        document.getElementById('customer_name_error').style.display = 'block';
        isValid = false;
    } else {
        document.getElementById('customer_name_error').style.display = 'none';
    }
    
    // Validate star mark (1-5)
    const starMark = parseInt(document.getElementById('star_mark').value);
    if (isNaN(starMark)) {
        document.getElementById('star_mark_error').style.display = 'block';
        isValid = false;
    } else if (starMark < 1 || starMark > 5) {
        document.getElementById('star_mark_error').style.display = 'block';
        isValid = false;
    } else {
        document.getElementById('star_mark_error').style.display = 'none';
    }
    
    return isValid;
}

// Real-time validation for star marks
document.getElementById('star_mark').addEventListener('change', function() {
    const value = parseInt(this.value);
    if (isNaN(value) || value < 1 || value > 5) {
        document.getElementById('star_mark_error').style.display = 'block';
    } else {
        document.getElementById('star_mark_error').style.display = 'none';
    }
});

// Real-time validation for other fields
document.getElementById('item_name').addEventListener('input', function() {
    const value = this.value.trim();
    if (value.length < 2 || value.length > 100) {
        document.getElementById('item_name_error').style.display = 'block';
    } else {
        document.getElementById('item_name_error').style.display = 'none';
    }
});

 

document.getElementById('customer_name').addEventListener('input', function() {
    const value = this.value.trim();
    if (value.length < 2 || value.length > 50) {
        document.getElementById('customer_name_error').style.display = 'block';
    } else {
        document.getElementById('customer_name_error').style.display = 'none';
    }
});
</script>
</body>
</html>