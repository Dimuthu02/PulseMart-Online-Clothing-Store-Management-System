<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Review Management System</title>
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.3/css/all.min.css">
<link href="https://fonts.googleapis.com/css2?family=Roboto:wght@300;400;500;700&display=swap" rel="stylesheet">
<style>
    :root {
        --primary-color: #2c3e50;
        --secondary-color: #34495e;
        --accent-color: #3498db;
        --success-color: #27ae60;
        --danger-color: #e74c3c;
        --warning-color: #f39c12;
        --light-color: #f8f9fa;
        --dark-color: #343a40;
        --text-color: #495057;
        --border-color: #dee2e6;
    }
    
    body {
        font-family: 'Roboto', sans-serif;
        background-color: #f5f7fa;
        margin: 0;
        padding: 0;
        color: var(--text-color);
        line-height: 1.6;
    }
    
    .container {
        max-width: 1400px;
        margin: 0 auto;
        padding: 20px;
    }
    
    .header {
        background: linear-gradient(135deg, var(--primary-color), var(--secondary-color));
        color: white;
        padding: 20px 0;
        box-shadow: 0 2px 10px rgba(0,0,0,0.1);
        margin-bottom: 30px;
        position: relative;
    }
    
    .header-content {
        display: flex;
        justify-content: space-between;
        align-items: center;
        max-width: 1400px;
        margin: 0 auto;
        padding: 0 30px;
    }
    
    .page-title {
        font-size: 28px;
        font-weight: 500;
        margin: 0;
        letter-spacing: 0.5px;
    }
    
    .header-actions {
        display: flex;
        gap: 15px;
        align-items: center;
    }
    
    .search-container {
        position: relative;
        width: 300px;
    }
    
    #searchInput {
        width: 100%;
        padding: 12px 15px 12px 45px;
        border: 1px solid rgba(255,255,255,0.2);
        border-radius: 4px;
        font-size: 14px;
        background-color: rgba(255,255,255,0.1);
        color: white;
        transition: all 0.3s ease;
    }
    
    #searchInput::placeholder {
        color: rgba(255,255,255,0.7);
    }
    
    #searchInput:focus {
        outline: none;
        background-color: rgba(255,255,255,0.2);
        box-shadow: 0 0 0 3px rgba(255,255,255,0.2);
    }
    
    .card {
        background-color: white;
        border-radius: 8px;
        box-shadow: 0 4px 20px rgba(0,0,0,0.08);
        margin-bottom: 30px;
        overflow: hidden;
        border: none;
    }
    
    .card-header {
        padding: 20px 25px;
        background-color: white;
        border-bottom: 1px solid var(--border-color);
        display: flex;
        justify-content: space-between;
        align-items: center;
    }
    
    .card-title {
        font-size: 20px;
        font-weight: 500;
        margin: 0;
        color: var(--primary-color);
    }
    
    .table-responsive {
        overflow-x: auto;
        padding: 0 25px;
    }
    
    table {
        width: 100%;
        border-collapse: separate;
        border-spacing: 0;
    }
    
    th, td {
        padding: 16px 12px;
        text-align: left;
        border-bottom: 1px solid var(--border-color);
    }
    
    th {
        background-color: #f8f9fa;
        color: var(--primary-color);
        font-weight: 500;
        font-size: 14px;
        text-transform: uppercase;
        letter-spacing: 0.5px;
        position: sticky;
        top: 0;
    }
    
    tr:hover {
        background-color: #f8f9fa;
    }
    
    .action-cell {
        display: flex;
        gap: 8px;
    }
    
    .btn {
        padding: 8px 16px;
        border-radius: 4px;
        font-size: 14px;
        font-weight: 500;
        cursor: pointer;
        transition: all 0.2s ease;
        display: inline-flex;
        align-items: center;
        justify-content: center;
        text-decoration: none;
        border: none;
        min-width: 80px;
    }
    
    .btn-primary {
        background-color: var(--accent-color);
        color: white;
    }
    
    .btn-primary:hover {
        background-color: #2980b9;
        transform: translateY(-1px);
        box-shadow: 0 2px 8px rgba(41, 128, 185, 0.3);
    }
    
    .btn-danger {
        background-color: var(--danger-color);
        color: white;
    }
    
    .btn-danger:hover {
        background-color: #c0392b;
        transform: translateY(-1px);
        box-shadow: 0 2px 8px rgba(192, 57, 43, 0.3);
    }
    
    .btn-success {
        background-color: var(--success-color);
        color: white;
    }
    
    .btn-success:hover {
        background-color: #219653;
        transform: translateY(-1px);
        box-shadow: 0 2px 8px rgba(33, 150, 83, 0.3);
    }
    
    .btn i {
        margin-right: 8px;
        font-size: 14px;
    }
    
    .star-rating {
        display: inline-flex;
        align-items: center;
    }
    
    .star {
        color: #ddd;
        font-size: 18px;
        margin-right: 2px;
    }
    
    .star.filled {
        color: #f1c40f;
    }
    
    .rating-value {
        margin-left: 8px;
        font-size: 14px;
        color: var(--text-color);
        font-weight: 500;
    }
    
    .no-results {
        text-align: center;
        padding: 40px;
        color: #6c757d;
    }
    
    .no-results i {
        font-size: 48px;
        color: #adb5bd;
        margin-bottom: 15px;
        opacity: 0.7;
    }
    
    .footer-actions {
        display: flex;
        justify-content: flex-end;
        padding: 20px 25px;
        border-top: 1px solid var(--border-color);
        background-color: #f8f9fa;
        border-bottom-left-radius: 8px;
        border-bottom-right-radius: 8px;
    }
    
    /* Notification Styling */
    .notification {
        position: fixed;
        top: 30px;
        right: 30px;
        padding: 18px 25px;
        border-radius: 6px;
        color: white;
        font-weight: 500;
        display: flex;
        align-items: center;
        box-shadow: 0 6px 16px rgba(0,0,0,0.15);
        transform: translateX(150%);
        transition: all 0.4s cubic-bezier(0.68, -0.55, 0.265, 1.55);
        z-index: 1000;
    }
    
    .notification.show {
        transform: translateX(0);
    }
    
    .notification.success {
        background-color: var(--success-color);
    }
    
    .notification.error {
        background-color: var(--danger-color);
    }
    
    .notification.warning {
        background-color: var(--warning-color);
    }
    
    .notification i {
        margin-right: 12px;
        font-size: 22px;
    }
    
    @media (max-width: 992px) {
        .header-content {
            flex-direction: column;
            align-items: flex-start;
            gap: 15px;
        }
        
        .header-actions {
            width: 100%;
            justify-content: space-between;
        }
        
        .search-container {
            width: 100%;
        }
    }
    
    @media (max-width: 768px) {
        .container {
            padding: 15px;
        }
        
        .action-cell {
            flex-direction: column;
            gap: 8px;
        }
        
        .btn {
            width: 100%;
        }
        
        .notification {
            top: 20px;
            right: 20px;
            left: 20px;
            transform: translateY(-150%);
        }
        
        .notification.show {
            transform: translateY(0);
        }
    }
</style>
</head>
<body>
<div class="header">
    <div class="header-content">
        <h1 class="page-title">Review Management System</h1>
        <div class="header-actions">
            <div class="search-container">
                <input type="text" id="searchInput" placeholder="Search reviews...">
            </div>
        </div>
    </div>
</div>

<div class="container">
    <div class="card">
        <div class="card-header">
            <h2 class="card-title">Customer Reviews</h2>
        </div>
        
        <div class="table-responsive">
            <table>
                <thead>
                    <tr>
                        <th>Review ID</th>
                        <th>Item Name</th>
                        <th>Review Text</th>
                        <th>Customer</th>
                        <th>Rating</th>
                        <th>Actions</th>
                    </tr>
                </thead>
                <tbody>
                    <c:choose>
                        <c:when test="${not empty allreviews}">
                            <c:forEach var="review" items="${allreviews}">
                            <tr>
                                <td>${review.review_id}</td>
                                <td>${review.item_name}</td>
                                <td>${review.review_text}</td>
                                <td>${review.customer_name}</td>
                                <td>
                                    <div class="star-rating">
                                        <c:forEach begin="1" end="5" var="i">
                                            <span class="star <c:if test="${i <= review.star_mark}">filled</c:if>">★</span>
                                        </c:forEach>
                                        <span class="rating-value">${review.star_mark}/5</span>
                                    </div>
                                </td>
                                <td class="action-cell">
                                    <a href="ReviewUpdate.jsp?review_id=${review.review_id}&item_name=${review.item_name}&review_text=${review.review_text}&customer_name=${review.customer_name}&star_mark=${review.star_mark}" class="btn btn-primary">
                                        <i class="fas fa-edit"></i> Edit
                                    </a>
                                    <form action="ReviewDeleteServlet" method="post" style="display: inline;">
                                        <input type="hidden" name="review_id" value="${review.review_id}">
                                        <button type="submit" class="btn btn-danger">
                                            <i class="fas fa-trash"></i> Delete
                                        </button>
                                    </form>
                                </td>
                            </tr>
                            </c:forEach>
                        </c:when>
                        <c:otherwise>
                            <tr>
                                <td colspan="6" class="no-results">
                                    <i class="fas fa-search"></i>
                                    <h3>No reviews found</h3>
                                    <p>There are currently no reviews to display</p>
                                </td>
                            </tr>
                        </c:otherwise>
                    </c:choose>
                </tbody>
            </table>
        </div>
        
        <div class="footer-actions">
            <a href="getreview" class="btn btn-success">
                <i class="fas fa-check-circle"></i> Done
            </a>
        </div>
    </div>
</div>

<!-- Notification Container -->
<div id="notification" class="notification" style="display: none;">
    <i id="notification-icon"></i>
    <span id="notification-message"></span>
</div>

<script>
function filterTable() {
    var input, filter, table, tr, td, i, j, txtValue;
    input = document.getElementById("searchInput");
    filter = input.value.toUpperCase();
    table = document.querySelector("table tbody");
    tr = table.getElementsByTagName("tr");
    var noResults = document.querySelector(".no-results");
    var hasResults = false;

    for (i = 0; i < tr.length; i++) {
        var rowMatch = false;
        td = tr[i].getElementsByTagName("td");
        for (j = 0; j < td.length - 1; j++) {
            if (td[j]) {
                txtValue = td[j].textContent || td[j].innerText;
                if (txtValue.toUpperCase().indexOf(filter) > -1) {
                    rowMatch = true;
                    break;
                }
            }
        }
        if (rowMatch) {
            tr[i].style.display = "";
            hasResults = true;
        } else {
            tr[i].style.display = "none";
        }
    }

    if (!hasResults) {
        noResults.style.display = "block";
    } else {
        noResults.style.display = "none";
    }
}

// Function to show notification
function showNotification(type, message) {
    const notification = document.getElementById('notification');
    const icon = document.getElementById('notification-icon');
    const msg = document.getElementById('notification-message');
    
    notification.className = 'notification';
    notification.classList.add(type);
    msg.textContent = message;
    
    if (type === 'success') {
        icon.className = 'fas fa-check-circle';
    } else if (type === 'error') {
        icon.className = 'fas fa-exclamation-circle';
    } else {
        icon.className = 'fas fa-info-circle';
    }
    
    notification.style.display = 'flex';
    setTimeout(() => {
        notification.classList.add('show');
    }, 10);
    
    setTimeout(() => {
        notification.classList.remove('show');
        setTimeout(() => {
            notification.style.display = 'none';
        }, 300);
    }, 5000);
}

// Initialize
window.onload = function() {
    <c:if test="${not empty notification}">
        showNotification('${notification}', '${message}');
    </c:if>
    
    document.getElementById("searchInput").addEventListener("input", filterTable);
};
</script>
</body>
</html>