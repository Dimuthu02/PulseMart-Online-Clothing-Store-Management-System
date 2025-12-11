// Script for navigation bar
document.querySelectorAll(".pro").forEach((product, index) => {
    product.addEventListener("click", function () {
        let image = product.querySelector("img").src;
        let brand = product.querySelector(".des span").innerText;
        let name = product.querySelector(".des h5").innerText;
        let price = product.querySelector(".des h4").innerText;

        // Save product data to localStorage
        localStorage.setItem("productImage", image);
        localStorage.setItem("productBrand", brand);
        localStorage.setItem("productName", name);
        localStorage.setItem("productPrice", price);

        // Redirect to product page
        window.location.href = "sproduct.html";
    });
});
