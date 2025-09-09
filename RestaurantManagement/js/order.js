// Restaurant Order Page JavaScript
// Global cart array to store cart items
let cart = [];

// Initialize the page when DOM is loaded
document.addEventListener('DOMContentLoaded', function () {
    updateCartDisplay();

    // Add event listeners for quantity inputs
    const qtyInputs = document.querySelectorAll('.qty-input');
    qtyInputs.forEach(input => {
        input.addEventListener('change', function () {
            validateQuantity(this);
        });

        input.addEventListener('blur', function () {
            validateQuantity(this);
        });
    });
});

// Increase quantity function
function increaseQty(button) {
    const qtyInput = button.parentElement.querySelector('.qty-input');
    let currentQty = parseInt(qtyInput.value);
    qtyInput.value = currentQty + 1;
}

// Decrease quantity function
function decreaseQty(button) {
    const qtyInput = button.parentElement.querySelector('.qty-input');
    let currentQty = parseInt(qtyInput.value);
    if (currentQty > 1) {
        qtyInput.value = currentQty - 1;
    }
}

// Add item to cart function
function addToCart(dishName, price, button) {
    const dishCard = button.closest('.dish-card');
    const qtyInput = dishCard.querySelector('.qty-input');
    const quantity = parseInt(qtyInput.value);

    // Check if item already exists in cart
    const existingItemIndex = cart.findIndex(item => item.name === dishName);

    if (existingItemIndex > -1) {
        // Update quantity if item already exists
        cart[existingItemIndex].quantity += quantity;
    } else {
        // Add new item to cart
        cart.push({
            name: dishName,
            price: price,
            quantity: quantity
        });
    }

    // Reset quantity input to 1
    qtyInput.value = 1;

    // Update cart display
    updateCartDisplay();

    // Show success message
    showSuccessMessage();

    // Update hidden field for server-side processing
    updateHiddenField();
}

// Update cart display function
function updateCartDisplay() {
    const cartItems = document.getElementById('cartItems');
    const cartCount = document.querySelector('.cart-count');
    const cartTotal = document.querySelector('.cart-total');
    const checkoutBtn = document.getElementById('checkoutBtn');

    // Clear current cart display
    cartItems.innerHTML = '';

    let totalItems = 0;
    let totalAmount = 0;

    // Display each cart item
    cart.forEach((item, index) => {
        totalItems += item.quantity;
        totalAmount += item.price * item.quantity;

        const cartItemHTML = `
            <div class="cart-item">
                <div class="cart-item-info">
                    <div class="cart-item-name">${item.name}</div>
                    <div class="cart-item-details">₹${item.price} × ${item.quantity} = ₹${(item.price * item.quantity).toFixed(2)}</div>
                </div>
                <button type="button" class="cart-item-remove" onclick="removeFromCart(${index})" title="Remove item">
                    <i class="fas fa-times"></i>
                </button>
            </div>
        `;
        cartItems.innerHTML += cartItemHTML;
    });

    // Update cart count
    cartCount.textContent = totalItems;

    // Update cart total
    cartTotal.textContent = `Total: ₹${totalAmount.toFixed(2)}`;

    // Enable/disable checkout button
    if (cart.length > 0) {
        checkoutBtn.disabled = false;
    } else {
        checkoutBtn.disabled = true;
    }

    // Update hidden field whenever cart changes
    updateHiddenField();
}

// Remove item from cart function
function removeFromCart(index) {
    cart.splice(index, 1);
    updateCartDisplay();
}

// Clear entire cart function
function clearCart() {
    cart = [];
    updateCartDisplay();
}

// Show success message function
function showSuccessMessage() {
    const successMessage = document.getElementById('successMessage');
    successMessage.style.display = 'block';

    // Hide message after 2 seconds
    setTimeout(() => {
        successMessage.style.display = 'none';
    }, 2000);
}

// CORRECTED: Update hidden field for server-side processing
function updateHiddenField() {
    const hiddenField = document.querySelector('input[id*="hdnCartItems"]');
    if (hiddenField) {
        // Convert cart array to pipe-delimited format that C# expects
        // Format: name|price|qty;name|price|qty;...
        let cartString = '';
        cart.forEach((item, index) => {
            if (index > 0) cartString += ';';
            cartString += `${item.name}|${item.price}|${item.quantity}`;
        });
        hiddenField.value = cartString;

        // Debug log
        console.log('Cart data format for C#:', cartString);
    } else {
        console.error('Hidden field not found');
    }
}

// CORRECTED: Proceed to bill function
function proceedToBill() {
    if (cart.length === 0) {
        alert('Your cart is empty. Please add some items before proceeding.');
        return;
    }

    // Ensure hidden field is updated with latest cart data
    updateHiddenField();

    // Find and trigger the server-side button
    const serverButton = document.querySelector('input[id*="btnProceedToBill"]');
    if (serverButton) {
        console.log('Triggering server postback...');
        serverButton.click();
    } else {
        console.error('Server button not found');
        // Alternative: Use __doPostBack if button not found
        try {
            __doPostBack('<%= btnProceedToBill.UniqueID %>', '');
        } catch (e) {
            console.error('PostBack failed:', e);
        }
    }
}

// Calculate cart total function (utility)
function getCartTotal() {
    return cart.reduce((total, item) => total + (item.price * item.quantity), 0);
}

// Get cart item count function (utility)
function getCartItemCount() {
    return cart.reduce((count, item) => count + item.quantity, 0);
}

// Animation for cart updates
function animateCartUpdate() {
    const cartSummary = document.querySelector('.cart-summary');
    if (cartSummary) {
        cartSummary.style.transform = 'scale(1.05)';
        cartSummary.style.transition = 'transform 0.2s ease';

        setTimeout(() => {
            cartSummary.style.transform = 'scale(1)';
        }, 200);
    }
}

// Format currency function (utility)
function formatCurrency(amount) {
    return `₹${amount.toFixed(2)}`;
}

// Validate quantity input
function validateQuantity(input) {
    let value = parseInt(input.value);
    if (isNaN(value) || value < 1) {
        input.value = 1;
    }
}