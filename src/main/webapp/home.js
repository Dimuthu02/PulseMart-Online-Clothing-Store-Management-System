// Script for navigation bar
// Hero Slider Functionality
let currentSlide = 0;
const slides = document.querySelectorAll('.slide');
const dots = document.querySelectorAll('.dot');
const slider = document.querySelector('.hero-slider');

// Function to show a specific slide
function showSlide(index) {
    if (index >= slides.length) {
        currentSlide = 0;
    } else if (index < 0) {
        currentSlide = slides.length - 1;
    } else {
        currentSlide = index;
    }

    // Move the slider
    slider.style.transform = `translateX(-${currentSlide * 100}%)`;

    // Update dots
    dots.forEach((dot, i) => {
        dot.classList.toggle('active', i === currentSlide);
    });
}

// Auto-slide every 5 seconds
setInterval(() => {
    showSlide(currentSlide + 1);
}, 5000);

// Dot click event
dots.forEach((dot, index) => {
    dot.addEventListener('click', () => {
        showSlide(index);
    });
});



// this is update validationpart


function validateForm() {
    const name = document.forms[0]["name"].value.trim();
    const brand = document.forms[0]["brand"].value.trim();
    const price = document.forms[0]["price"].value.trim();
    const description = document.forms[0]["discription"].value.trim();

    if (name === "" || brand === "" || price === "" || description === "") {
        Swal.fire({
            icon: 'warning',
            title: 'Missing Fields',
            text: 'All fields must be filled out!',
        });
        return false;
    }

    if (isNaN(price) || Number(price) <= 0) {
        Swal.fire({
            icon: 'error',
            title: 'Invalid Price',
            text: 'Price must be a valid positive number.',
        });
        return false;
    }

    return true;
}


//this is index java part

document.getElementById('bookForm').addEventListener('submit', function(e) {
    const name = document.getElementById('name').value.trim();
    const brand = document.getElementById('brand').value.trim();
    const price = document.getElementById('price').value.trim();
    const description = document.getElementById('discription').value.trim();
    const img = document.getElementById('img').files[0];

    // Name validation
    if (name.length < 2) {
        e.preventDefault();
        Swal.fire('Invalid Name', 'Product name must be at least 2 characters.', 'error');
        return;
    }

    // Brand validation
    if (brand.length < 2) {
        e.preventDefault();
        Swal.fire('Invalid Brand', 'Brand name must be at least 2 characters.', 'error');
        return;
    }

    // Price validation (must be numeric and positive)
    if (isNaN(price) || parseFloat(price) <= 0) {
        e.preventDefault();
        Swal.fire('Invalid Price', 'Please enter a valid positive number for price.', 'error');
        return;
    }

    // Description validation
    if (description.length < 10) {
        e.preventDefault();
        Swal.fire('Invalid Description', 'Description must be at least 10 characters.', 'error');
        return;
    }

    // Image size validation (max 2MB)
    if (img && img.size > 2 * 1024 * 1024) {
        e.preventDefault();
        Swal.fire('Image Too Large', 'Please upload an image smaller than 2MB.', 'error');
        return;
    }

    // All validations passed
    console.log('Form validated and submitted');
});




