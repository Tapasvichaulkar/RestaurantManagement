<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Menu.aspx.cs" Inherits="RestaurantManagement.Menu" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Menu Management - Restaurant</title>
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
            color: #333;
        }

        .navbar-placeholder {
            height: 80px;
            background: rgba(255, 255, 255, 0.1);
            backdrop-filter: blur(10px);
            border-bottom: 1px solid rgba(255, 255, 255, 0.2);
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            font-size: 18px;
            margin-bottom: 20px;
        }

        .container {
            max-width: 1200px;
            margin: 0 auto;
            padding: 20px;
        }

        .header {
            text-align: center;
            margin-bottom: 40px;
        }

        .header h1 {
            color: white;
            font-size: 3rem;
            margin-bottom: 10px;
            text-shadow: 2px 2px 4px rgba(0,0,0,0.3);
        }

        .header p {
            color: rgba(255, 255, 255, 0.9);
            font-size: 1.2rem;
        }

        .content-grid {
            display: grid;
            grid-template-columns: 2fr 1fr;
            gap: 30px;
            margin-bottom: 40px;
        }

        .menu-section {
            background: rgba(255, 255, 255, 0.95);
            border-radius: 20px;
            padding: 30px;
            box-shadow: 0 15px 35px rgba(0,0,0,0.1);
            backdrop-filter: blur(10px);
        }

        .add-dish-section {
            background: rgba(255, 255, 255, 0.95);
            border-radius: 20px;
            padding: 30px;
            box-shadow: 0 15px 35px rgba(0,0,0,0.1);
            backdrop-filter: blur(10px);
            height: fit-content;
        }

        .section-title {
            font-size: 1.8rem;
            color: #2c3e50;
            margin-bottom: 20px;
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .section-title i {
            color: #e74c3c;
        }

        /* Custom GridView Styling */
        .menu-grid {
            width: 100%;
            border-collapse: collapse;
            border-radius: 10px;
            overflow: hidden;
            box-shadow: 0 5px 15px rgba(0,0,0,0.08);
        }

        .menu-grid th {
            background: linear-gradient(135deg, #667eea, #764ba2);
            color: white;
            padding: 15px;
            text-align: left;
            font-weight: 600;
            font-size: 1.1rem;
        }

        .menu-grid td {
            padding: 15px;
            border-bottom: 1px solid #eee;
            background: white;
        }

        .menu-grid tr:hover td {
            background: #f8f9fa;
            transform: translateY(-2px);
            transition: all 0.3s ease;
        }

        /* Add Dish Form Styling */
        .form-group {
            margin-bottom: 20px;
        }

        .form-group label {
            display: block;
            margin-bottom: 8px;
            color: #2c3e50;
            font-weight: 600;
        }

        .form-control {
            width: 100%;
            padding: 12px 15px;
            border: 2px solid #e1e8ed;
            border-radius: 10px;
            font-size: 1rem;
            transition: all 0.3s ease;
            background: #f8f9fa;
        }

        .form-control:focus {
            outline: none;
            border-color: #667eea;
            background: white;
            box-shadow: 0 0 0 3px rgba(102, 126, 234, 0.1);
        }

        .btn-add {
            background: linear-gradient(135deg, #667eea, #764ba2);
            color: white;
            border: none;
            padding: 12px 30px;
            border-radius: 10px;
            font-size: 1.1rem;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            width: 100%;
            margin-top: 10px;
        }

        .btn-add:hover {
            transform: translateY(-2px);
            box-shadow: 0 10px 25px rgba(102, 126, 234, 0.3);
        }

        .food-images {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(100px, 1fr));
            gap: 15px;
            margin-top: 20px;
        }

        .food-image {
            width: 100%;
            height: 80px;
            object-fit: cover;
            border-radius: 10px;
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
            transition: transform 0.3s ease;
        }

        .food-image:hover {
            transform: scale(1.05);
        }

        .stats-section {
            background: rgba(255, 255, 255, 0.95);
            border-radius: 20px;
            padding: 20px;
            margin-top: 30px;
            box-shadow: 0 15px 35px rgba(0,0,0,0.1);
        }

        .stats-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(150px, 1fr));
            gap: 20px;
        }

        .stat-card {
            text-align: center;
            padding: 20px;
            background: linear-gradient(135deg, #f093fb 0%, #f5576c 100%);
            border-radius: 15px;
            color: white;
        }

        .stat-number {
            font-size: 2rem;
            font-weight: bold;
        }

        .stat-label {
            font-size: 0.9rem;
            opacity: 0.9;
        }

        @media (max-width: 768px) {
            .content-grid {
                grid-template-columns: 1fr;
            }
            
            .header h1 {
                font-size: 2rem;
            }
            
            .container {
                padding: 10px;
            }
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <!-- Navbar Placeholder - Replace this div with your navbar component -->
           <iframe src="Navbar.aspx"
      style="width:100%; height:60px; border:none;
             position:sticky; top:0; z-index:1000;"
      scrolling="no"></iframe>


        <div class="container">
            <!-- Header Section -->
            <div class="header">
                <h1><i class="fas fa-chef-hat"></i> Menu Management</h1>
                <p>Manage your restaurant's delicious offerings</p>
            </div>

            <!-- Main Content Grid -->
            <div class="content-grid">
                <!-- Menu Display Section -->
                <div class="menu-section">
                    <h2 class="section-title">
                        <i class="fas fa-list-ul"></i>
                        Current Menu Items
                    </h2>
                    <asp:GridView ID="GridView1" runat="server" 
                        AutoGenerateColumns="true" 
                        CssClass="menu-grid"
                        HeaderStyle-CssClass="grid-header"
                        RowStyle-CssClass="grid-row">
                    </asp:GridView>
                    
                    <!-- Food Images for Visual Appeal -->
<div class="food-images">
    <img src="https://images.unsplash.com/photo-1568901346375-23c9450c58cd?w=200&h=200&fit=crop" alt="Burger" class="food-image">
    <img src="https://images.unsplash.com/photo-1555939594-58d7cb561ad1?w=200&h=200&fit=crop" alt="Pasta" class="food-image">
    <img src="https://images.unsplash.com/photo-1567620905732-2d1ec7ab7445?w=200&h=200&fit=crop" alt="Pancakes" class="food-image">
    <img src="https://images.unsplash.com/photo-1551782450-a2132b4ba21d?w=200&h=200&fit=crop" alt="Salad" class="food-image">
    <img src="https://images.unsplash.com/photo-1600891964599-f61ba0e24092?w=200&h=200&fit=crop" alt="Steak" class="food-image">
</div>

                </div>

                <!-- Add New Dish Section -->
                <div class="add-dish-section">
                    <h2 class="section-title">
                        <i class="fas fa-plus-circle"></i>
                        Add New Dish
                    </h2>
                    
                    <div class="form-group">
                        <label for="txtDish">
                            <i class="fas fa-utensils"></i> Dish Name
                        </label>
                        <asp:TextBox ID="txtDish" runat="server" 
                            CssClass="form-control"
                            Placeholder="Enter delicious dish name..."></asp:TextBox>
                    </div>

                    <div class="form-group">
                        <label for="txtPrice">
                            <i class="fas fa-dollar-sign"></i> Price
                        </label>
                        <asp:TextBox ID="txtPrice" runat="server" 
                            CssClass="form-control"
                            Placeholder="Enter price (e.g., 12.99)"></asp:TextBox>
                    </div>

                    <asp:Button ID="btnAdd" runat="server" 
                        Text="Add to Menu" 
                        OnClick="btnAdd_Click" 
                        CssClass="btn-add" />

                    <!-- Inspirational Food Image -->
                    <div style="margin-top: 30px; text-align: center;">
                        <img src="https://images.unsplash.com/photo-1414235077428-338989a2e8c0?w=300&h=200&fit=crop" 
                             alt="Restaurant Kitchen" 
                             style="width: 100%; border-radius: 15px; box-shadow: 0 10px 25px rgba(0,0,0,0.15);">
                    </div>
                </div>
            </div>

            <!-- Stats Section -->
            <div class="stats-section">
                <div class="stats-grid">
                    <div class="stat-card">
                        <div class="stat-number">
                            <i class="fas fa-cookie-bite"></i>
                        </div>
                        <div class="stat-label">Delicious Items</div>
                    </div>
                    <div class="stat-card">
                        <div class="stat-number">
                            <i class="fas fa-heart"></i>
                        </div>
                        <div class="stat-label">Customer Favorites</div>
                    </div>
                    <div class="stat-card">
                        <div class="stat-number">
                            <i class="fas fa-star"></i>
                        </div>
                        <div class="stat-label">Quality Assured</div>
                    </div>
                </div>
            </div>
        </div>
    </form>
</body>
</html>