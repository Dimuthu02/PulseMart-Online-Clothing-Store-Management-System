<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Update Order</title>
</head>
<body style="font-family: Arial, sans-serif; background-color: #f4f4f4; margin: 0; padding: 0;">

<%
    String id = request.getParameter("id");
    String product_name = request.getParameter("product_name"); 
    String shipping_name = request.getParameter("shipping_name");
    String shipping_address = request.getParameter("shipping_address");
    String quantity = request.getParameter("quantity");
    String total_amount = request.getParameter("total_amount");
%>

<div style="max-width: 600px; margin: 50px auto; background: #fff; padding: 30px; border-radius: 8px; box-shadow: 0 4px 12px rgba(0,0,0,0.1);">
    <h2 style="text-align: center; color: #333;">Update Order Details</h2>
    <form action="UpdateServlets" method="post" onsubmit="return validateForm();">
        <table style="width: 100%; border-collapse: collapse;">
            <tr>
                <td style="padding: 10px 0;">ID:</td>
                <td><input type="text" name="id" value="<%=id%>" readonly style="width: 100%; padding: 8px; border: 1px solid #ccc; border-radius: 4px;"></td>
            </tr>
            <tr>
                <td style="padding: 10px 0;">Product Name:</td>
                <td><input type="text" id="product_name" name="product_name" value="<%=product_name%>" required style="width: 100%; padding: 8px; border: 1px solid #ccc; border-radius: 4px;"></td>
            </tr>
            <tr>
                <td style="padding: 10px 0;">Shipping Name:</td>
                <td><input type="text" id="shipping_name" name="shipping_name" value="<%=shipping_name%>" required style="width: 100%; padding: 8px; border: 1px solid #ccc; border-radius: 4px;"></td>
            </tr>
            <tr>
                <td style="padding: 10px 0;">Shipping Address:</td>
                <td><input type="text" id="shipping_address" name="shipping_address" value="<%=shipping_address%>" required style="width: 100%; padding: 8px; border: 1px solid #ccc; border-radius: 4px;"></td>
            </tr>
            <tr>
                <td style="padding: 10px 0;">Quantity:</td>
                <td><input type="text" id="quantity" name="quantity" value="<%=quantity%>" required style="width: 100%; padding: 8px; border: 1px solid #ccc; border-radius: 4px;"></td>
            </tr>
            <tr>
                <td style="padding: 10px 0;">Total Price:</td>
                <td><input type="text" name="total_amount" value="<%=total_amount%>" readonly style="width: 100%; padding: 8px; border: 1px solid #ccc; border-radius: 4px;"></td>
            </tr>
            <tr>
                <td colspan="2" style="text-align: center; padding-top: 20px;">
                    <input type="submit" value="Submit" style="padding: 10px 20px; background-color: #28a745; color: white; border: none; border-radius: 4px; cursor: pointer;">
                </td>
            </tr>
        </table>
    </form>
</div>

<!-- JavaScript Validation with Alert Boxes -->
<script>
function validateForm() {
    const productName = document.getElementById('product_name').value.trim();
    const shippingName = document.getElementById('shipping_name').value.trim();
    const shippingAddress = document.getElementById('shipping_address').value.trim();
    const quantity = document.getElementById('quantity').value.trim();

    if (productName === '') {
        alert("Product Name is required.");
        return false;
    }

    if (shippingName === '') {
        alert("Shipping Name is required.");
        return false;
    }

    if (shippingAddress === '') {
        alert("Shipping Address is required.");
        return false;
    }

    if (shippingAddress.length < 10) {
        alert("Shipping Address must be at least 10 characters long.");
        return false;
    }

    if (quantity === '') {
        alert("Quantity is required.");
        return false;
    }

    if (!/^\d+$/.test(quantity) || parseInt(quantity) <= 0) {
        alert("Quantity must be a positive number.");
        return false;
    }

    return true;
}
</script>

</body>
</html>
