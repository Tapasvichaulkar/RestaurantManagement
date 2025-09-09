<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Home.aspx.cs" Inherits="RestaurantManagement.Home" %>


<!DOCTYPE html>
<html>
<head runat="server">
    <title>Home - Restaurant Management</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <style>
        /* Page-specific styles */
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: #f5f5f5;
            margin: 0;
            padding: 0;
        }

        /* Hero Section */
        .hero-section {
            background: linear-gradient(rgba(0,0,0,0.5), rgba(0,0,0,0.5)), url('https://images.unsplash.com/photo-1517248135467-4c7edcad34c4?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=2070&q=80');
            background-size: cover;
            background-position: center;
            height: 60vh;
            display: flex;
            align-items: center;
            justify-content: center;
            text-align: center;
            color: white;
        }

        .hero-content h1 {
            font-size: 48px;
            margin-bottom: 20px;
            font-weight: 300;
        }

        .hero-content p {
            font-size: 20px;
            margin-bottom: 30px;
            max-width: 600px;
        }

        .cta-button {
            background: #ff6b35;
            color: white;
            padding: 15px 30px;
            border: none;
            border-radius: 50px;
            font-size: 18px;
            cursor: pointer;
            text-decoration: none;
            display: inline-block;
            transition: all 0.3s ease;
        }

        .cta-button:hover {
            background: #e55a2b;
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(255,107,53,0.4);
            text-decoration: none;
            color: white;
        }

        /* Main Content */
        .main-content {
            max-width: 1200px;
            margin: 0 auto;
            padding: 0 20px;
        }

        .welcome-section {
            background: white;
            padding: 40px;
            border-radius: 12px;
            box-shadow: 0 4px 20px rgba(0,0,0,0.1);
            text-align: center;
            margin: 40px 0;
        }

        .welcome-section h2 {
            color: #333;
            font-size: 32px;
            margin-bottom: 20px;
            font-weight: 300;
        }

        .welcome-section p {
            color: #666;
            font-size: 18px;
            line-height: 1.6;
            max-width: 600px;
            margin: 0 auto;
        }

        /* Featured Items Section */
        .featured-section {
            margin: 60px 0;
        }

        .section-title {
            text-align: center;
            font-size: 36px;
            color: #333;
            margin-bottom: 50px;
            font-weight: 300;
        }

        .featured-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
            gap: 30px;
            margin-bottom: 60px;
        }

        .featured-item {
            background: white;
            border-radius: 15px;
            overflow: hidden;
            box-shadow: 0 8px 25px rgba(0,0,0,0.1);
            transition: transform 0.3s ease;
        }

        .featured-item:hover {
            transform: translateY(-10px);
        }

        .featured-item img {
            width: 100%;
            height: 200px;
            object-fit: cover;
            background-color: #f0f0f0;
            border-bottom: 2px solid #eee;
        }

        /* Image loading fallback */
        .featured-item img:not([src]), 
        .featured-item img[src=""] {
            background: linear-gradient(45deg, #ff6b35, #ff8a50);
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            font-weight: bold;
            font-size: 18px;
        }

        .featured-item img:not([src])::before, 
        .featured-item img[src=""]::before {
            content: "🍕";
            font-size: 48px;
        }

        .featured-content {
            padding: 25px;
        }

        .featured-content h3 {
            color: #333;
            font-size: 22px;
            margin-bottom: 10px;
        }

        .featured-content p {
            color: #666;
            line-height: 1.6;
            margin-bottom: 15px;
        }

        .price {
            color: #ff6b35;
            font-size: 20px;
            font-weight: bold;
        }

        /* Services Section */
        .services-section {
            background: white;
            padding: 60px 40px;
            border-radius: 15px;
            box-shadow: 0 4px 20px rgba(0,0,0,0.1);
            margin: 60px 0;
        }

        .services-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 40px;
            margin-top: 40px;
        }

        .service-card {
            text-align: center;
            padding: 30px 20px;
            border-radius: 10px;
            transition: all 0.3s ease;
        }

        .service-card:hover {
            background: #f8f9ff;
            transform: translateY(-5px);
        }

        .service-icon {
            font-size: 48px;
            margin-bottom: 20px;
        }

        .service-card h4 {
            color: #333;
            font-size: 20px;
            margin-bottom: 15px;
        }

        .service-card p {
            color: #666;
            line-height: 1.6;
        }

        /* Stats Section */
        .stats-section {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 60px 40px;
            border-radius: 15px;
            margin: 60px 0;
        }

        .stats-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 40px;
            margin-top: 40px;
        }

        .stat-item {
            text-align: center;
        }

        .stat-number {
            font-size: 48px;
            font-weight: bold;
            display: block;
            margin-bottom: 10px;
        }

        .stat-label {
            font-size: 16px;
            opacity: 0.9;
        }

        /* Footer */
        .footer {
            background: #333;
            color: white;
            text-align: center;
            padding: 40px 20px;
            margin-top: 80px;
        }

        .footer p {
            margin-bottom: 10px;
        }

        .footer-links {
            margin-top: 20px;
        }

        .footer-links a {
            color: #ccc;
            text-decoration: none;
            margin: 0 15px;
            transition: color 0.3s ease;
        }

        .footer-links a:hover {
            color: white;
        }

        @media (max-width: 768px) {
            .hero-content h1 {
                font-size: 32px;
            }

            .hero-content p {
                font-size: 16px;
                padding: 0 20px;
            }

            .welcome-section {
                margin: 20px 10px;
                padding: 30px 20px;
            }

            .welcome-section h2 {
                font-size: 24px;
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


        <!-- Hero Section -->
        <section class="hero-section">
            <div class="hero-content">
                <h1>Delicious Food, Perfect Service</h1>
                <p>Experience the finest dining with our comprehensive restaurant management system that ensures quality, speed, and satisfaction.</p>
                <a href="Menu.aspx" class="cta-button">View Our Menu</a>
            </div>
        </section>

        <!-- Main Content -->
        <div class="main-content">
            <div class="welcome-section">
                <h2>Welcome to Restaurant Management</h2>
                <p>Streamline your restaurant operations with our comprehensive management system. 
                   Easily manage your menu, process orders, and handle billing all in one place.</p>
            </div>

            <!-- Featured Items Section -->
            <section class="featured-section">
                <h2 class="section-title">Today's Special</h2>
                <div class="featured-grid">
                    <div class="featured-item">
                        <img src="https://images.pexels.com/photos/1640777/pexels-photo-1640777.jpeg?auto=compress&cs=tinysrgb&w=500" 
                             alt="Grilled Salmon" 
                             onerror="this.src='https://via.placeholder.com/500x200/ff6b35/white?text=Grilled+Salmon'">
                        <div class="featured-content">
                            <h3>Grilled Salmon</h3>
                            <p>Fresh Atlantic salmon with herbs, served with seasonal vegetables and lemon butter sauce.</p>
                            <div class="price">rs249</div>
                        </div>
                    </div>

                    <div class="featured-item">
                        <img src="https://images.pexels.com/photos/315755/pexels-photo-315755.jpeg?auto=compress&cs=tinysrgb&w=500" 
                             alt="Margherita Pizza" 
                             onerror="this.src='https://via.placeholder.com/500x200/ff6b35/white?text=Margherita+Pizza'">
                        <div class="featured-content">
                            <h3>Margherita Pizza</h3>
                            <p>Classic Italian pizza with fresh mozzarella, basil, and our signature tomato sauce.</p>
                            <div class="price">rs189</div>
                        </div>
                    </div>

                    <div class="featured-item">
                        <img src="https://images.pexels.com/photos/1640772/pexels-photo-1640772.jpeg?auto=compress&cs=tinysrgb&w=500" 
                             alt="Caesar Salad" 
                             onerror="this.src='https://via.placeholder.com/500x200/ff6b35/white?text=Caesar+Salad'">
                        <div class="featured-content">
                            <h3>Caesar Salad</h3>
                            <p>Crisp romaine lettuce, parmesan cheese, croutons, and our house-made Caesar dressing.</p>
                            <div class="price">rs149</div>
                        </div>
                    </div>

                    <div class="featured-item">
                        <img src="https://images.pexels.com/photos/70497/pexels-photo-70497.jpeg?auto=compress&cs=tinysrgb&w=500" 
                             alt="Beef Burger" 
                             onerror="this.src='https://via.placeholder.com/500x200/ff6b35/white?text=Gourmet+Burger'">
                        <div class="featured-content">
                            <h3>Gourmet Burger</h3>
                            <p>Juicy beef patty with aged cheddar, caramelized onions, and truffle aioli on brioche bun.</p>
                            <div class="price">rs199</div>
                        </div>
                    </div>

                    <div class="featured-item">
                        <img src="https://images.pexels.com/photos/1279330/pexels-photo-1279330.jpeg?auto=compress&cs=tinysrgb&w=500" 
                             alt="Pasta Dish" 
                             onerror="this.src='https://via.placeholder.com/500x200/ff6b35/white?text=Truffle+Pasta'">
                        <div class="featured-content">
                            <h3>Truffle Pasta</h3>
                            <p>Handmade fettuccine with wild mushrooms, truffle oil, and fresh parmesan cheese.</p>
                            <div class="price">rs 220</div>
                        </div>
                    </div>

                    <div class="featured-item">
                        <img src="https://images.pexels.com/photos/1109197/pexels-photo-1109197.jpeg?auto=compress&cs=tinysrgb&w=500" 
                             alt="Chocolate Dessert" 
                             onerror="this.src='https://via.placeholder.com/500x200/ff6b35/white?text=Chocolate+Cake'">
                        <div class="featured-content">
                            <h3>Chocolate Lava Cake</h3>
                            <p>Warm chocolate cake with molten center, served with vanilla ice cream and berry compote.</p>
                            <div class="price">rs 129</div>
                        </div>
                    </div>
                </div>
            </section>

            <!-- Services Section -->
            <section class="services-section">
                <h2 class="section-title">Our Services</h2>
                <div class="services-grid">
                    <div class="service-card">
                        <div class="service-icon">🍽️</div>
                        <h4>Menu Management</h4>
                        <p>Easily add, edit, and organize your restaurant menu items with prices, descriptions, and categories.</p>
                    </div>

                    <div class="service-card">
                        <div class="service-icon">📱</div>
                        <h4>Order Processing</h4>
                        <p>Streamlined order taking system with real-time updates and kitchen notifications.</p>
                    </div>

                    <div class="service-card">
                        <div class="service-icon">💳</div>
                        <h4>Billing System</h4>
                        <p>Automated billing with tax calculations, payment processing, and receipt generation.</p>
                    </div>

                    <div class="service-card">
                        <div class="service-icon">📊</div>
                        <h4>Analytics</h4>
                        <p>Track sales, monitor popular items, and analyze customer preferences with detailed reports.</p>
                    </div>
                </div>
            </section>

            <!-- Stats Section -->
            <section class="stats-section">
                <h2 class="section-title">Why Choose Us</h2>
                <div class="stats-grid">
                    <div class="stat-item">
                        <span class="stat-number">500+</span>
                        <span class="stat-label">Happy Customers</span>
                    </div>
                    <div class="stat-item">
                        <span class="stat-number">50+</span>
                        <span class="stat-label">Menu Items</span>
                    </div>
                    <div class="stat-item">
                        <span class="stat-number">99%</span>
                        <span class="stat-label">Customer Satisfaction</span>
                    </div>
                    <div class="stat-item">
                        <span class="stat-number">24/7</span>
                        <span class="stat-label">Support Available</span>
                    </div>
                </div>
            </section>

            <!-- Gallery Section -->
            <section class="featured-section">
                <h2 class="section-title">Our Restaurant Gallery</h2>
                <div class="featured-grid">
                    <div class="featured-item">
                        <img src="https://images.unsplash.com/photo-1414235077428-338989a2e8c0?ixlib=rb-4.0.3&auto=format&fit=crop&w=500&q=80" alt="Restaurant Interior">
                        <div class="featured-content">
                            <h3>Elegant Dining</h3>
                            <p>Experience fine dining in our beautifully designed restaurant with ambient lighting and comfortable seating.</p>
                        </div>
                    </div>

                    <div class="featured-item">
                        <img src="https://images.unsplash.com/photo-1556909114-f6e7ad7d3136?ixlib=rb-4.0.3&auto=format&fit=crop&w=500&q=80" alt="Chef Cooking">
                        <div class="featured-content">
                            <h3>Expert Chefs</h3>
                            <p>Our skilled chefs prepare each dish with passion, using only the finest ingredients.</p>
                        </div>
                    </div>

                    <div class="featured-item">
                        <img src="https://images.unsplash.com/photo-1590947132387-155cc02f3212?ixlib=rb-4.0.3&auto=format&fit=crop&w=500&q=80" alt="Fresh Ingredients">
                        <div class="featured-content">
                            <h3>Fresh Ingredients</h3>
                            <p>We source the freshest local ingredients daily to ensure the highest quality in every dish.</p>
                        </div>
                    </div>
                </div>
            </section>

            <!-- Testimonials Section -->
            <section class="services-section">
                <h2 class="section-title">What Our Customers Say</h2>
                <div class="services-grid">
                    <div class="service-card">
                        <div class="service-icon">⭐</div>
                        <h4>"Amazing Experience!"</h4>
                        <p>"The food quality is exceptional and the service is outstanding. The management system makes ordering so smooth and efficient."</p>
                    </div>

                    <div class="service-card">
                        <div class="service-icon">👨‍🍳</div>
                        <h4>"Best Restaurant in Town"</h4>
                        <p>"Every dish is prepared to perfection. The variety on the menu ensures there's something for everyone in our family."</p>
                    </div>

                    <div class="service-card">
                        <div class="service-icon">🎯</div>
                        <h4>"Highly Recommended"</h4>
                        <p>"Fast service, delicious food, and reasonable prices. The online ordering system is user-friendly and convenient."</p>
                    </div>
                </div>
            </section>
        </div>

        <!-- Footer -->
        <footer class="footer">
            <p>&copy; 2025 Restaurant Management System. All rights reserved.</p>
            <p>Serving quality food with exceptional service since 2020.</p>
           
        </footer>
    </form>
</body>
</html>