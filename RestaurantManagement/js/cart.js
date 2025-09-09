// cart.js - Restaurant Cart Management
let cart = [];

// Initialize cart when page loads
document.addEventListener('DOMContentLoaded', function () {
    updateCartDisplay();
    loadNavbar();
});

// Increase quantity
function increaseQty(button) {
    const input = button.parentElement.querySelector('.qty-input');
    let currentValue = parseInt(input.value);
    input.value = currentValue + 1;
}

// Decrease quantity
function decreaseQty(button) {
    const input = button.parentElement.querySelector('.qty-input');
    let currentValue = parseInt(input.value);
    if (currentValue > 1) {
        input.value = currentValue - 1;
    }
}

// Add item to cart
function addToCart(itemName, price, button) {
    const qtyInput = button.parentElement.querySelector('.qty-input');
    const quantity = parseInt(qtyInput.value);

    // Check if item already exists in cart
    const existingItemIndex = cart.findIndex(item => item.name === itemName);

    if (existingItemIndex !== -1) {
        // Update quantity of existing item
        cart[existingItemIndex].quantity += quantity;
    } else {
        // Add new item to cart
        cart.push({
            name: itemName,
            price: price,
            quantity: quantity
        });
    }

    updateCartDisplay();
    showSuccessMessage();

    // Reset quantity to 1
    qtyInput.value = 1;
}

// Remove item from cart
function removeFromCart(index) {
    cart.splice(index, 1);
    updateCartDisplay();
}

// Clear entire cart
function clearCart() {
    cart = [];
    updateCartDisplay();
}

// Update cart display and hidden field
function updateCartDisplay() {
    const cartItems = document.getElementById('cartItems');
    const cartCount = document.querySelector('.cart-count');
    const cartTotal = document.querySelector('.cart-total');
    const checkoutBtn = document.getElementById('checkoutBtn');

    // Clear existing items
    cartItems.innerHTML = '';

    let total = 0;
    let totalItems = 0;

    // Display each cart item
    cart.forEach((item, index) => {
        const itemTotal = item.price * item.quantity;
        total += itemTotal;
        totalItems += item.quantity;

        const cartItem = document.createElement('div');
        cartItem.className = 'cart-item';
        cartItem.innerHTML = `
            <div class="cart-item-info">
                <div class="cart-item-name">${item.name}</div>
                <div class="cart-item-details">₹${item.price} × ${item.quantity} = ₹${itemTotal}</div>
            </div>
            <button type="button" class="cart-item-remove" onclick="removeFromCart(${index})">×</button>
        `;
        cartItems.appendChild(cartItem);
    });

    // Update cart count
    cartCount.textContent = totalItems;

    // Update total
    cartTotal.textContent = `Total: ₹${total.toFixed(2)}`;

    // Enable/disable checkout button
    if (checkoutBtn) {
        checkoutBtn.disabled = cart.length === 0;
    }

    // Update hidden field with cart data
    updateHiddenField();
}

// Update hidden field with cart data
function updateHiddenField() {
    const hiddenField = document.querySelector('input[id*="hdnCartItems"]');
    if (hiddenField) {
        // Format: name|price|qty;name|price|qty;...
        let cartString = '';
        cart.forEach((item, index) => {
            if (index > 0) cartString += ';';
            cartString += item.name + '|' + item.price + '|' + item.quantity;
        });

        hiddenField.value = cartString;
    }
}

// Show success message
function showSuccessMessage() {
    const successMsg = document.getElementById('successMessage');
    if (successMsg) {
        successMsg.style.display = 'block';
        setTimeout(() => {
            successMsg.style.display = 'none';
        }, 2000);
    }
}

// Proceed to bill
function proceedToBill() {
    if (cart.length === 0) {
        alert('Your cart is empty. Please add items before proceeding.');
        return;
    }

    // Update hidden field with latest cart data
    updateHiddenField();

    // Find and click the server-side button
    const serverButton = document.querySelector('input[id*="btnProceedToBill"]');
    if (serverButton) {
        serverButton.click();
    }
}

// Load navbar
function loadNavbar() {
    const navbarContainer = document.getElementById('navbar-container');
    if (navbarContainer) {
        fetch('navbar.html')
            .then(response => response.text())
            .then(data => {
                navbarContainer.innerHTML = data;
            })
            .catch(error => console.log('Navbar loading error:', error));
    }
}