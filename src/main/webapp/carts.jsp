<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Cart - Tech2etc E-commerce Tutorial</title>
    <link rel="stylesheet" href="https://pro.fontawesome.com/releases/v5.10.0/css/all.css" />
    <link rel="stylesheet" href="css/style.css">
    <script src="${pageContext.request.contextPath}/script.js"></script>
</head>
<body>

    <section id="header">
        <a href="#"><img src="img/logo.png" class="logo"></a>
        <div>
            <ul id="navbar">
                 <li><a href="GetdisplayServlet">Home</a></li>
                    <li><a href="getshop">Shop</a></li>
                    <li><a href="blog.html">Blog</a></li>
                    <li><a href="about.html">About</a></li>
                    <li><a href="contact.html">Contact</a></li>
                    <li><a  class="active" href="carts.jsp"><i class="fas fa-shopping-bag"></i></a></li>
                    
              <li><a href="UserProfileServlet" class="login-btn"><i class="fas fa-user"></i> My profile</a></li>    
<li><a href="Login.jsp" class="login-btn"><i class="fas fa-sign-in-alt"></i> Login</a></li>

                     </ul>
        </div>
    </section>

    <section id="cart" class="section-p1">
        <table width="100%">
            <thead>
                <tr>
                    <td>Remove</td>
                    <td>Image</td>
                    <td>Product</td>
                    <td>Price</td>
                    <td>Quantity</td>
                    <td>Subtotal</td>
                </tr>
            </thead>
            <tbody id="cartTableBody">
                <!-- Cart items will be dynamically added here -->
            </tbody>
        </table>
    </section>

    <section id="cart-totals" class="section-p1">
        <div class="totals-box">
            <h3>Cart Totals</h3>
            <div>
                <p>Cart Subtotal <span id="cartSubtotal">$0</span></p>
                <p>Shipping <span>Free</span></p>
                <p><strong>Total</strong> <span id="cartTotal">$0</span></p>
            </div>
             <a href="inserts.jsp" style="padding: 10px 20px; background-color: #088178; color: white; border: none; text-decoration: none; font-size: 16px; border-radius: 4px; cursor: pointer;">
    Proceed to Checkout
</a>

                </div>
    </section>

    <script>
        document.addEventListener("DOMContentLoaded", function () {
            const cart = JSON.parse(localStorage.getItem("cart")) || [];
            const cartCount = document.getElementById("cart-count");
            const cartTableBody = document.getElementById("cartTableBody");
            const cartSubtotal = document.getElementById("cartSubtotal");
            const cartTotal = document.getElementById("cartTotal");

            function updateCartCount() {
                const totalItems = cart.reduce((sum, item) => sum + parseInt(item.quantity), 0);
                cartCount.innerText = totalItems;
            }

            function updateCartDisplay() {
                cartTableBody.innerHTML = "";
                let subtotal = 0;

                cart.forEach((item, index) => {
                    const priceNumber = parseFloat(item.price.replace(/[^\d.]/g, ""));
                    const itemSubtotal = priceNumber * item.quantity;

                    let row = document.createElement("tr");
                    row.innerHTML = `
                        <td><button class="remove-btn" data-index="${index}">X</button></td>
                        <td><img src="${item.image}" width="50"></td>
                        <td>${item.name}</td>
                        <td>${item.price}</td>
                        <td><input type="number" class="quantity" data-index="${index}" value="${item.quantity}" min="1"></td>
                        <td>$${itemSubtotal.toFixed(2)}</td>
                    `;
                    cartTableBody.appendChild(row);
                    subtotal += itemSubtotal;
                });

                cartSubtotal.innerText = `$${subtotal.toFixed(2)}`;
                cartTotal.innerText = `$${subtotal.toFixed(2)}`;
            }

            // Remove item
            cartTableBody.addEventListener("click", function (event) {
                if (event.target.classList.contains("remove-btn")) {
                    const index = event.target.getAttribute("data-index");
                    cart.splice(index, 1);
                    localStorage.setItem("cart", JSON.stringify(cart));
                    updateCartDisplay();
                    updateCartCount();
                }
            });

            // Change quantity
            cartTableBody.addEventListener("input", function (event) {
                if (event.target.classList.contains("quantity")) {
                    const index = event.target.getAttribute("data-index");
                    cart[index].quantity = parseInt(event.target.value) || 1;
                    localStorage.setItem("cart", JSON.stringify(cart));
                    updateCartDisplay();
                }
            });

            document.getElementById("checkout-btn").addEventListener("click", function () {
                alert("Proceeding to checkout...");
                // window.location.href = "checkout.html";
            });

            updateCartDisplay();
            updateCartCount();
        });
    </script>
</body>
</html>
