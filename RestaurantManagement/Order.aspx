<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Order.aspx.cs" Inherits="RestaurantManagement.Order" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Place Order - Restaurant Management</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            padding: 0px 0;
        }

        .container {
            max-width: 1200px;
            margin: 0 auto;
            padding: 0 20px;
        }

        .page-header {
            text-align: center;
            margin-bottom: 40px;
            color: white;
        }

        .page-header h1 {
            font-size: 3rem;
            margin-bottom: 10px;
            text-shadow: 2px 2px 4px rgba(0,0,0,0.3);
        }

        .page-header p {
            font-size: 1.2rem;
            opacity: 0.9;
        }

        .menu-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(350px, 1fr));
            gap: 30px;
            margin-bottom: 40px;
        }

        .dish-card {
            background: white;
            border-radius: 20px;
            box-shadow: 0 15px 35px rgba(0,0,0,0.1);
            overflow: hidden;
            transition: all 0.3s ease;
            position: relative;
        }

        .dish-card:hover {
            transform: translateY(-10px);
            box-shadow: 0 25px 50px rgba(0,0,0,0.2);
        }

        .dish-image {
            width: 100%;
            height: 250px;
            object-fit: cover;
            transition: transform 0.3s ease;
        }

        .dish-card:hover .dish-image {
            transform: scale(1.05);
        }

        .dish-info {
            padding: 25px;
        }

        .dish-name {
            font-size: 1.5rem;
            font-weight: bold;
            color: #333;
            margin-bottom: 10px;
        }

        .dish-description {
            color: #666;
            font-size: 0.95rem;
            line-height: 1.5;
            margin-bottom: 15px;
        }

        .dish-price {
            font-size: 1.8rem;
            font-weight: bold;
            color: #e74c3c;
            margin-bottom: 20px;
        }

        .quantity-section {
            display: flex;
            align-items: center;
            margin-bottom: 20px;
            gap: 15px;
        }

        .quantity-label {
            font-weight: 600;
            color: #333;
        }

        .quantity-controls {
            display: flex;
            align-items: center;
            border: 2px solid #e0e0e0;
            border-radius: 8px;
            overflow: hidden;
        }

        .qty-btn {
            background: #f8f9fa;
            border: none;
            width: 40px;
            height: 40px;
            cursor: pointer;
            font-size: 1.2rem;
            transition: background 0.2s;
        }

        .qty-btn:hover {
            background: #e9ecef;
        }

        .qty-input {
            border: none;
            width: 60px;
            height: 40px;
            text-align: center;
            font-size: 1.1rem;
            font-weight: bold;
        }

        .add-to-cart-btn {
            width: 100%;
            background: linear-gradient(45deg, #ff6b6b, #ee5a24);
            color: white;
            border: none;
            padding: 15px 25px;
            border-radius: 10px;
            font-size: 1.1rem;
            font-weight: bold;
            cursor: pointer;
            transition: all 0.3s ease;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 10px;
        }

        .add-to-cart-btn:hover {
            background: linear-gradient(45deg, #ee5a24, #ff6b6b);
            transform: translateY(-2px);
            box-shadow: 0 8px 20px rgba(238, 90, 36, 0.3);
        }

        .cart-summary {
            position: fixed;
            top: 80px;
            right: 20px;
            background: white;
            padding: 20px;
            border-radius: 15px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.2);
            z-index: 1000;
            min-width: 300px;
            max-height: 80vh;
            overflow-y: auto;
        }

        .cart-header {
            display: flex;
            align-items: center;
            justify-content: space-between;
            margin-bottom: 15px;
            padding-bottom: 10px;
            border-bottom: 2px solid #eee;
        }

        .cart-title {
            font-size: 1.2rem;
            font-weight: bold;
            color: #333;
        }

        .cart-count {
            background: #e74c3c;
            color: white;
            border-radius: 50%;
            width: 25px;
            height: 25px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 0.9rem;
            font-weight: bold;
        }

        .cart-items {
            margin-bottom: 15px;
        }

        .cart-item {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 8px 0;
            border-bottom: 1px solid #eee;
        }

        .cart-item-info {
            flex: 1;
        }

        .cart-item-name {
            font-weight: 600;
            color: #333;
            font-size: 0.9rem;
        }

        .cart-item-details {
            font-size: 0.8rem;
            color: #666;
        }

        .cart-item-remove {
            background: #e74c3c;
            color: white;
            border: none;
            border-radius: 50%;
            width: 20px;
            height: 20px;
            cursor: pointer;
            font-size: 0.8rem;
        }

        .cart-total {
            font-size: 1.3rem;
            font-weight: bold;
            color: #27ae60;
            margin-bottom: 15px;
            text-align: center;
        }

        .checkout-btn {
            width: 100%;
            background: linear-gradient(45deg, #27ae60, #2ecc71);
            color: white;
            border: none;
            padding: 12px;
            border-radius: 8px;
            font-size: 1.1rem;
            font-weight: bold;
            cursor: pointer;
            transition: all 0.3s ease;
        }

        .checkout-btn:hover {
            background: linear-gradient(45deg, #2ecc71, #27ae60);
            transform: translateY(-2px);
        }

        .checkout-btn:disabled {
            background: #bdc3c7;
            cursor: not-allowed;
            transform: none;
        }

        .clear-cart-btn {
            width: 100%;
            background: #95a5a6;
            color: white;
            border: none;
            padding: 8px;
            border-radius: 8px;
            font-size: 0.9rem;
            cursor: pointer;
            margin-bottom: 10px;
            transition: background 0.3s;
        }

        .clear-cart-btn:hover {
            background: #7f8c8d;
        }

        .success-message {
            position: fixed;
            top: 50%;
            left: 50%;
            transform: translate(-50%, -50%);
            background: #27ae60;
            color: white;
            padding: 20px 40px;
            border-radius: 10px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.3);
            z-index: 2000;
            display: none;
        }

        @media (max-width: 768px) {
            .menu-grid {
                grid-template-columns: 1fr;
            }
            
            .cart-summary {
                position: relative;
                top: auto;
                right: auto;
                margin: 20px auto;
                max-width: 400px;
            }
            
            .page-header h1 {
                font-size: 2rem;
            }
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <!-- Include Navbar -->
          <iframe src="Navbar.aspx"
style="width:100%; height:60px; border:none;
       position:sticky; top:0; z-index:1000;"
scrolling="no"></iframe>
        
        <div class="container">
            <div class="page-header">
                <h1><i class="fas fa-utensils"></i> Our Menu</h1>
                <p>Delicious dishes crafted with love and fresh ingredients</p>
            </div>

            <div class="menu-grid">
                <!-- Dish 1: Margherita Pizza -->
                <div class="dish-card">
                    <img src="https://images.unsplash.com/photo-1604068549290-dea0e4a305ca?w=400&h=250&fit=crop" alt="Margherita Pizza" class="dish-image">
                    <div class="dish-info">
                        <div class="dish-name">Margherita Pizza</div>
                        <div class="dish-description">Classic Italian pizza with fresh tomatoes, mozzarella cheese, and basil leaves</div>
                        <div class="dish-price">₹299</div>
                        <div class="quantity-section">
                            <span class="quantity-label">Quantity:</span>
                            <div class="quantity-controls">
                                <button type="button" class="qty-btn" onclick="decreaseQty(this)">-</button>
                                <input type="number" class="qty-input" value="1" min="1" readonly>
                                <button type="button" class="qty-btn" onclick="increaseQty(this)">+</button>
                            </div>
                        </div>
                        <button type="button" class="add-to-cart-btn" onclick="addToCart('Margherita Pizza', 299, this)">
                            <i class="fas fa-shopping-cart"></i> Add to Cart
                        </button>
                    </div>
                </div>

                <!-- Dish 2: Chicken Burger -->
                <div class="dish-card">
                    <img src="https://images.unsplash.com/photo-1568901346375-23c9450c58cd?w=400&h=250&fit=crop" alt="Chicken Burger" class="dish-image">
                    <div class="dish-info">
                        <div class="dish-name">Grilled Chicken Burger</div>
                        <div class="dish-description">Juicy grilled chicken breast with lettuce, tomato, and special sauce</div>
                        <div class="dish-price">₹199</div>
                        <div class="quantity-section">
                            <span class="quantity-label">Quantity:</span>
                            <div class="quantity-controls">
                                <button type="button" class="qty-btn" onclick="decreaseQty(this)">-</button>
                                <input type="number" class="qty-input" value="1" min="1" readonly>
                                <button type="button" class="qty-btn" onclick="increaseQty(this)">+</button>
                            </div>
                        </div>
                        <button type="button" class="add-to-cart-btn" onclick="addToCart('Grilled Chicken Burger', 199, this)">
                            <i class="fas fa-shopping-cart"></i> Add to Cart
                        </button>
                    </div>
                </div>

                <!-- Dish 3: Caesar Salad -->
                <div class="dish-card">
                    <img src="https://images.unsplash.com/photo-1551248429-40975aa4de74?w=400&h=250&fit=crop" alt="Caesar Salad" class="dish-image">
                    <div class="dish-info">
                        <div class="dish-name">Caesar Salad</div>
                        <div class="dish-description">Fresh romaine lettuce with Caesar dressing, croutons, and parmesan cheese</div>
                        <div class="dish-price">₹399</div>
                        <div class="quantity-section">
                            <span class="quantity-label">Quantity:</span>
                            <div class="quantity-controls">
                                <button type="button" class="qty-btn" onclick="decreaseQty(this)">-</button>
                                <input type="number" class="qty-input" value="1" min="1" readonly>
                                <button type="button" class="qty-btn" onclick="increaseQty(this)">+</button>
                            </div>
                        </div>
                        <button type="button" class="add-to-cart-btn" onclick="addToCart('Caesar Salad', 399, this)">
                            <i class="fas fa-shopping-cart"></i> Add to Cart
                        </button>
                    </div>
                </div>

                <!-- Dish 4: Fish and Chips -->
                <div class="dish-card">
                    <img src="https://images.unsplash.com/photo-1544982503-9f984c14501a?w=400&h=250&fit=crop" alt="Fish and Chips" class="dish-image">
                    <div class="dish-info">
                        <div class="dish-name">Fish and Chips</div>
                        <div class="dish-description">Crispy battered fish with golden fries and tartar sauce</div>
                        <div class="dish-price">₹199</div>
                        <div class="quantity-section">
                            <span class="quantity-label">Quantity:</span>
                            <div class="quantity-controls">
                                <button type="button" class="qty-btn" onclick="decreaseQty(this)">-</button>
                                <input type="number" class="qty-input" value="1" min="1" readonly>
                                <button type="button" class="qty-btn" onclick="increaseQty(this)">+</button>
                            </div>
                        </div>
                        <button type="button" class="add-to-cart-btn" onclick="addToCart('Fish and Chips', 199, this)">
                            <i class="fas fa-shopping-cart"></i> Add to Cart
                        </button>
                    </div>
                </div>

                <!-- Dish 5: Spaghetti Carbonara -->
                <div class="dish-card">
                    <img src="https://images.unsplash.com/photo-1603133872878-684f208fb84b?w=400&h=250&fit=crop" alt="Spaghetti Carbonara" class="dish-image">
                    <div class="dish-info">
                        <div class="dish-name">Spaghetti Carbonara</div>
                        <div class="dish-description">Creamy spaghetti with pancetta, parmesan, and black pepper</div>
                        <div class="dish-price">₹349</div>
                        <div class="quantity-section">
                            <span class="quantity-label">Quantity:</span>
                            <div class="quantity-controls">
                                <button type="button" class="qty-btn" onclick="decreaseQty(this)">-</button>
                                <input type="number" class="qty-input" value="1" min="1" readonly>
                                <button type="button" class="qty-btn" onclick="increaseQty(this)">+</button>
                            </div>
                        </div>
                        <button type="button" class="add-to-cart-btn" onclick="addToCart('Spaghetti Carbonara', 349, this)">
                            <i class="fas fa-shopping-cart"></i> Add to Cart
                        </button>
                    </div>
                </div>

                <!-- Dish 6: Sushi Platter -->
                <div class="dish-card">
                    <img src="https://images.unsplash.com/photo-1579871494447-9811cf80d66c?w=400&h=250&fit=crop" alt="Sushi Platter" class="dish-image">
                    <div class="dish-info">
                        <div class="dish-name">Sushi Platter</div>
                        <div class="dish-description">Assorted fresh sushi rolls with salmon, tuna, and avocado</div>
                        <div class="dish-price">₹599</div>
                        <div class="quantity-section">
                            <span class="quantity-label">Quantity:</span>
                            <div class="quantity-controls">
                                <button type="button" class="qty-btn" onclick="decreaseQty(this)">-</button>
                                <input type="number" class="qty-input" value="1" min="1" readonly>
                                <button type="button" class="qty-btn" onclick="increaseQty(this)">+</button>
                            </div>
                        </div>
                        <button type="button" class="add-to-cart-btn" onclick="addToCart('Sushi Platter', 599, this)">
                            <i class="fas fa-shopping-cart"></i> Add to Cart
                        </button>
                    </div>
                </div>

                <!-- Dish 7: Chicken Biryani -->
                <div class="dish-card">
                    <img src="/images/biryani.jpeg" alt="Chicken Biryani" class="dish-image">
                    <div class="dish-info">
                        <div class="dish-name">Chicken Biryani</div>
                        <div class="dish-description">Aromatic basmati rice cooked with tender chicken, saffron, and spices</div>
                        <div class="dish-price">₹249</div>
                        <div class="quantity-section">
                            <span class="quantity-label">Quantity:</span>
                            <div class="quantity-controls">
                                <button type="button" class="qty-btn" onclick="decreaseQty(this)">-</button>
                                <input type="number" class="qty-input" value="1" min="1" readonly>
                                <button type="button" class="qty-btn" onclick="increaseQty(this)">+</button>
                            </div>
                        </div>
                        <button type="button" class="add-to-cart-btn" onclick="addToCart('Chicken Biryani', 249, this)">
                            <i class="fas fa-shopping-cart"></i> Add to Cart
                        </button>
                    </div>
                </div>

                <!-- Dish 8: Vada Pav -->
                <div class="dish-card">
                    <img src="https://images.unsplash.com/photo-1603894584373-5ac82b2ae398?w=400&h=250&fit=crop" alt="Vada Pav" class="dish-image">
                    <div class="dish-info">
                        <div class="dish-name">Vada Pav</div>
                        <div class="dish-description">Mumbai's famous street food – spicy potato fritter in a pav bun</div>
                        <div class="dish-price">₹49</div>
                        <div class="quantity-section">
                            <span class="quantity-label">Quantity:</span>
                            <div class="quantity-controls">
                                <button type="button" class="qty-btn" onclick="decreaseQty(this)">-</button>
                                <input type="number" class="qty-input" value="1" min="1" readonly>
                                <button type="button" class="qty-btn" onclick="increaseQty(this)">+</button>
                            </div>
                        </div>
                        <button type="button" class="add-to-cart-btn" onclick="addToCart('Vada Pav', 49, this)">
                            <i class="fas fa-shopping-cart"></i> Add to Cart
                        </button>
                    </div>
                </div>

                <!-- Dish 9: Pav Bhaji -->
                <div class="dish-card">
                    <img src="https://images.unsplash.com/photo-1606491956689-2ea866880c84?w=400&h=250&fit=crop" alt="Pav Bhaji" class="dish-image">
                    <div class="dish-info">
                        <div class="dish-name">Pav Bhaji</div>
                        <div class="dish-description">Spiced mashed vegetable curry served with buttered pav</div>
                        <div class="dish-price">₹129</div>
                        <div class="quantity-section">
                            <span class="quantity-label">Quantity:</span>
                            <div class="quantity-controls">
                                <button type="button" class="qty-btn" onclick="decreaseQty(this)">-</button>
                                <input type="number" class="qty-input" value="1" min="1" readonly>
                                <button type="button" class="qty-btn" onclick="increaseQty(this)">+</button>
                            </div>
                        </div>
                        <button type="button" class="add-to-cart-btn" onclick="addToCart('Pav Bhaji', 129, this)">
                            <i class="fas fa-shopping-cart"></i> Add to Cart
                        </button>
                    </div>
                </div>

                <!-- Dish 10: Ice Cream Brownie -->
                <div class="dish-card">
                    <img src="https://images.unsplash.com/photo-1624353365286-3f8d62daad51?w=400&h=250&fit=crop" alt="Ice Cream Brownie" class="dish-image">
                    <div class="dish-info">
                        <div class="dish-name">Ice Cream Brownie</div>
                        <div class="dish-description">Hot chocolate brownie topped with vanilla ice cream and fudge sauce</div>
                        <div class="dish-price">₹179</div>
                        <div class="quantity-section">
                            <span class="quantity-label">Quantity:</span>
                            <div class="quantity-controls">
                                <button type="button" class="qty-btn" onclick="decreaseQty(this)">-</button>
                                <input type="number" class="qty-input" value="1" min="1" readonly>
                                <button type="button" class="qty-btn" onclick="increaseQty(this)">+</button>
                            </div>
                        </div>
                        <button type="button" class="add-to-cart-btn" onclick="addToCart('Ice Cream Brownie', 179, this)">
                            <i class="fas fa-shopping-cart"></i> Add to Cart
                        </button>
                    </div>
                </div>

                <!-- Dish 11: Mexican Tacos -->
                <div class="dish-card">
                    <img src="https://images.unsplash.com/photo-1505253758473-96b7015fcd40?w=400&h=250&fit=crop" alt="Mexican Tacos" class="dish-image">
                    <div class="dish-info">
                        <div class="dish-name">Mexican Tacos</div>
                        <div class="dish-description">Soft corn tortillas filled with spiced beef, salsa, and guacamole</div>
                        <div class="dish-price">₹299</div>
                        <div class="quantity-section">
                            <span class="quantity-label">Quantity:</span>
                            <div class="quantity-controls">
                                <button type="button" class="qty-btn" onclick="decreaseQty(this)">-</button>
                                <input type="number" class="qty-input" value="1" min="1" readonly>
                                <button type="button" class="qty-btn" onclick="increaseQty(this)">+</button>
                            </div>
                        </div>
                        <button type="button" class="add-to-cart-btn" onclick="addToCart('Mexican Tacos', 299, this)">
                            <i class="fas fa-shopping-cart"></i> Add to Cart
                        </button>
                    </div>
                </div>

                <!-- Dish 12: Chocolate Cake -->
                <div class="dish-card">
                    <img src="https://images.unsplash.com/photo-1606890737304-57a1ca8a5b62?w=400&h=250&fit=crop" alt="Chocolate Cake" class="dish-image">
                    <div class="dish-info">
                        <div class="dish-name">Chocolate Cake</div>
                        <div class="dish-description">Rich and moist chocolate cake with chocolate ganache frosting</div>
                        <div class="dish-price">₹499</div>
                        <div class="quantity-section">
                            <span class="quantity-label">Quantity:</span>
                            <div class="quantity-controls">
                                <button type="button" class="qty-btn" onclick="decreaseQty(this)">-</button>
                                <input type="number" class="qty-input" value="1" min="1" readonly>
                                <button type="button" class="qty-btn" onclick="increaseQty(this)">+</button>
                            </div>
                        </div>
                        <button type="button" class="add-to-cart-btn" onclick="addToCart('Chocolate Cake', 499, this)">
                            <i class="fas fa-shopping-cart"></i> Add to Cart
                        </button>
                    </div>
                </div>
            </div>
        </div>

        <!-- Cart Summary -->
        <div class="cart-summary">
            <div class="cart-header">
                <span class="cart-title"><i class="fas fa-shopping-cart"></i> Cart</span>
                <span class="cart-count">0</span>
            </div>
            <div class="cart-items" id="cartItems">
                <!-- Cart items will be displayed here -->
            </div>
            <div class="cart-total">Total: ₹0.00</div>
            <button type="button" class="clear-cart-btn" onclick="clearCart()">
                <i class="fas fa-trash"></i> Clear Cart
            </button>
            <button type="button" class="checkout-btn" onclick="proceedToBill()" id="checkoutBtn">
                <i class="fas fa-credit-card"></i> Proceed to Bill
            </button>
        </div>

        <!-- Success Message -->
        <div class="success-message" id="successMessage">
            <i class="fas fa-check-circle"></i> Item added to cart!
        </div>

        <!-- Hidden fields for server communication -->
        <asp:HiddenField ID="hdnCartItems" runat="server" />
        <asp:Button ID="btnProceedToBill" runat="server" OnClick="btnProceedToBill_Click" style="display:none;" />
    </form>
   <script src="js/order.js"></script> 
</body></html>