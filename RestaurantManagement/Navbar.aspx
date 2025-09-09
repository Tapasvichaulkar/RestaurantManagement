<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Navbar.aspx.cs" Inherits="RestaurantManagement.Navbar" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Restaurant Navbar</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" type="text/css" href="navbar-styles.css">
    <style>
        /* Additional navbar-specific styles */
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: #f5f5f5;
        }

        /* Navbar Styles */
        .navbar {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            padding: 0;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
            position: sticky;
            top: 0;
            z-index: 1000;
            width: 100%;
        }

        .nav-container {
            max-width: 1200px;
            margin: 0 auto;
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 0 20px;
        }

        .nav-brand {
            color: white;
            font-size: 24px;
            font-weight: bold;
            text-decoration: none;
            padding: 15px 0;
            display: flex;
            align-items: center;
        }

        .nav-brand:hover {
            color: #f0f0f0;
            text-decoration: none;
        }

        .nav-brand::before {
            content: "🍽️";
            margin-right: 10px;
            font-size: 28px;
        }

        .nav-menu {
            display: flex;
            list-style: none;
            gap: 0;
            margin: 0;
            padding: 0;
        }

        .nav-item {
            position: relative;
        }

        .nav-link {
            color: white;
            text-decoration: none;
            padding: 20px 25px;
            display: block;
            font-weight: 500;
            transition: all 0.3s ease;
            border-radius: 0;
            position: relative;
            overflow: hidden;
        }

        .nav-link::before {
            content: '';
            position: absolute;
            bottom: 0;
            left: 50%;
            width: 0;
            height: 5px;
            background: #ffeb3b;
            transition: all 0.3s ease;
            transform: translateX(-50%);
        }

        .nav-link:hover {
            background-color: rgba(255,255,255,0.1);
            color: white;
            text-decoration: none;
            transform: translateY(-2px);
        }

        .nav-link:hover::before {
            width: 80%;
        }

        .nav-link.active {
            background-color: rgba(255,255,255,0.2);
        }

        .nav-link.active::before {
            width: 80%;
        }

        /* Mobile Menu Toggle */
        .mobile-menu-toggle {
            display: none;
            background: none;
            border: none;
            color: white;
            font-size: 24px;
            cursor: pointer;
            padding: 10px;
        }

        /* Icons for nav items */
        .nav-link[href*="Home"]::after {
            content: "🏠 ";
            margin-left: 8px;
        }

        .nav-link[href*="Menu"]::after {
            content: "📋 ";
            margin-left: 8px;
        }

        .nav-link[href*="Order"]::after {
            content: "🛒 ";
            margin-left: 8px;
        }

        .nav-link[href*="Bill"]::after {
            content: "💰 ";
            margin-left: 8px;
        }

        /* Responsive Design */
        @media (max-width: 768px) {
            .nav-container {
                flex-direction: column;
                align-items: stretch;
                position: relative;
            }

            .mobile-menu-toggle {
                display: block;
                position: absolute;
                right: 20px;
                top: 50%;
                transform: translateY(-50%);
            }

            .nav-menu {
                display: none;
                flex-direction: column;
                width: 100%;
                background-color: rgba(0,0,0,0.1);
            }

            .nav-menu.active {
                display: flex;
            }

            .nav-link {
                padding: 15px 20px;
                border-bottom: 1px solid rgba(255,255,255,0.1);
            }

            .nav-link:hover {
                transform: none;
                padding-left: 30px;
            }
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <!-- Navigation Bar -->
        <nav class="navbar">
            <div class="nav-container">
                <a href="Home.aspx" class="nav-brand" target="_parent">Restaurant</a>
                
                <button class="mobile-menu-toggle" onclick="toggleMobileMenu()">☰</button>
                
                <ul class="nav-menu" id="navMenu">
                    <li class="nav-item">
                        <a href="Home.aspx" class="nav-link" id="homeLink" target="_parent">Home</a>
                    </li>
                    <li class="nav-item">
                        <a href="Menu.aspx" class="nav-link" id="menuLink" target="_parent">Manage Menu</a>
                    </li>
                    <li class="nav-item">
                        <a href="Order.aspx" class="nav-link" id="orderLink" target="_parent">Place Order</a>
                    </li>
                    <li class="nav-item">
                        <a href="Bill.aspx" class="nav-link" id="billLink" target="_parent">View Bill</a>
                    </li>
                </ul>
            </div>
        </nav>

        <script type="text/javascript">
            function toggleMobileMenu() {
                const navMenu = document.getElementById('navMenu');
                navMenu.classList.toggle('active');
            }

            // Close mobile menu when clicking on a link
            document.querySelectorAll('.nav-link').forEach(link => {
                link.addEventListener('click', () => {
                    document.getElementById('navMenu').classList.remove('active');
                });
            });

            // Highlight active page
            function setActiveNav() {
                const currentPage = window.location.pathname.split('/').pop().toLowerCase();
                const navLinks = document.querySelectorAll('.nav-link');

                navLinks.forEach(link => {
                    link.classList.remove('active');
                    const linkPage = link.getAttribute('href').toLowerCase();

                    if (linkPage === currentPage ||
                        (currentPage === '' && linkPage === 'home.aspx') ||
                        (currentPage === 'default.aspx' && linkPage === 'home.aspx')) {
                        link.classList.add('active');
                    }
                });
            }

            if (document.readyState === 'loading') {
                document.addEventListener('DOMContentLoaded', setActiveNav);
            } else {
                setActiveNav();
            }

            window.addEventListener('load', setActiveNav);
        </script>
    </form>
</body>
</html>
