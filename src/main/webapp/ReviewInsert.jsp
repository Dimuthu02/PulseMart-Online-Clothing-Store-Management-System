<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Review Form</title>
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.3/css/all.min.css">
<style>
    /* Main Background with Image */
    body {
        font-family: 'Arial', sans-serif;
        margin: 0;
        padding: 0;
        background: url('img/ReviewInsert.png') center/cover no-repeat fixed;
        min-height: 100vh;
        display: flex;
        justify-content: center;
        align-items: center;
    }

    /* Overlay for better readability */
    body::before {
        content: '';
        position: fixed;
        top: 0;
        left: 0;
        right: 0;
        bottom: 0;
        background: rgba(255, 255, 255, 0.85);
        z-index: -1;
    }

    /* Container Styling */
    .container {
        width: 100%;
        max-width: 600px;
        padding: 20px;
    }

    /* Form Card Styling */
    .form-card {
        background: white;
        border-radius: 8px;
        box-shadow: 0 5px 15px rgba(0, 0, 0, 0.1);
        padding: 30px;
        position: relative;
    }

    h2 {
        color: #333;
        text-align: center;
        margin-bottom: 30px;
        font-size: 28px;
        position: relative;
        padding-bottom: 10px;
    }

    h2:after {
        content: '';
        position: absolute;
        bottom: 0;
        left: 50%;
        transform: translateX(-50%);
        width: 80px;
        height: 2px;
        background: #ddd;
    }

    table {
        width: 100%;
    }

    td {
        padding: 12px 5px;
    }

    input[type="text"],
    input[type="number"] {
        width: 100%;
        padding: 12px;
        border: 1px solid #ddd;
        border-radius: 4px;
        box-sizing: border-box;
        font-size: 16px;
        transition: all 0.3s ease;
    }

    input[type="text"]:focus,
    input[type="number"]:focus {
        border-color: #aaa;
        outline: none;
    }

    input[type="submit"] {
        background: #2c3e50;
        color: white;
        padding: 14px 20px;
        border: none;
        border-radius: 4px;
        cursor: pointer;
        font-size: 16px;
        width: 100%;
        font-weight: 600;
        transition: all 0.3s ease;
        margin-top: 10px;
    }

    input[type="submit"]:hover {
        background: #34495e;
    }

    /* Error Message Styling */
    .error {
        color: #e74c3c;
        font-size: 14px;
        margin-top: 5px;
        text-align: center;
    }

    /* Notification Styling */
    .notification {
        position: fixed;
        top: 20px;
        right: 20px;
        padding: 15px 25px;
        border-radius: 4px;
        color: white;
        font-weight: 500;
        display: flex;
        align-items: center;
        box-shadow: 0 4px 12px rgba(0,0,0,0.15);
        transform: translateX(150%);
        transition: transform 0.3s ease-in-out;
        z-index: 1000;
    }

    .notification.show {
        transform: translateX(0);
    }

    .notification.success {
        background-color: #27ae60;
    }

    .notification.error {
        background-color: #e74c3c;
    }

    .notification i {
        margin-right: 10px;
        font-size: 20px;
    }

    @media (max-width: 768px) {
        .notification {
            top: 10px;
            right: 10px;
            left: 10px;
            transform: translateY(-150%);
        }
        
        .notification.show {
            transform: translateY(0);
        }
    }
</style>
</head>
<body>
<div class="container">
    <div class="form-card">
        <h2>Add New Review</h2>
        <form action="ReviewInsertServlet" method="POST" onsubmit="return validateForm()">
            <table>
                <tr>
                    <td>Item Name:</td>
                    <td><input type="text" name="item_name" required placeholder="Enter item name"></td>
                </tr>
                <tr>
                    <td>Review Text:</td>
                    <td><input type="text" name="review_text" required placeholder="Enter your review"></td>
                </tr>
                <tr>
                    <td>Customer Name:</td>
                    <td><input type="text" name="customer_name" required placeholder="Enter your name"></td>
                </tr>
                <tr>
                    <td>Star Mark (1-5):</td>
                    <td>
                        <input type="number" name="star_mark" min="1" max="5" required placeholder="Enter rating (1-5)">
                        <div id="starError" class="error"></div>
                    </td>
                </tr>
                <tr> 
                    <td colspan="2"><input type="submit" value="Submit Review"></td>
                </tr>
            </table>
        </form>
    </div>
</div>

<!-- Notification Container -->
<div id="notification" class="notification" style="display: none;">
    <i id="notification-icon"></i>
    <span id="notification-message"></span>
</div>

<script>
function validateForm() {
    var starMark = document.querySelector('input[name="star_mark"]');
    if (starMark.value < 1 || starMark.value > 5) {
        document.getElementById("starError").textContent = "Please enter a star rating between 1-5";
        return false;
    }
    document.getElementById("starError").textContent = "";
    return true;
}

// Function to show notification
function showNotification(type, message) {
    const notification = document.getElementById('notification');
    const icon = document.getElementById('notification-icon');
    const msg = document.getElementById('notification-message');
    
    // Reset classes
    notification.className = 'notification';
    
    // Set type and content
    notification.classList.add(type);
    msg.textContent = message;
    
    // Set icon based on type
    if (type === 'success') {
        icon.className = 'fas fa-check-circle';
    } else {
        icon.className = 'fas fa-exclamation-circle';
    }
    
    // Show notification
    notification.style.display = 'flex';
    setTimeout(() => {
        notification.classList.add('show');
    }, 10);
    
    // Hide after 5 seconds
    setTimeout(() => {
        notification.classList.remove('show');
        setTimeout(() => {
            notification.style.display = 'none';
        }, 300);
    }, 5000);
}

// Check for notification in URL parameters
window.onload = function() {
    const urlParams = new URLSearchParams(window.location.search);
    if (urlParams.has('notification')) {
        const type = urlParams.get('notification');
        const message = urlParams.get('message') || 
                      (type === 'success' ? 'Operation completed successfully!' : 'An error occurred!');
        showNotification(type, message);
    }
};
</script>
</body>
</html>