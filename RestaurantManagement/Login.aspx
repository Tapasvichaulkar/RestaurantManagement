<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="RestaurantManagement.Login" %>
<!DOCTYPE html>
<html>
<head runat="server">
    <title>Login - Restaurant Management</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="css/login-styles.css" />
</head>
<body>
    <!-- Enhanced Bubble Animation Background -->
    <div class="bubbles">
        <div class="bubble"></div>
        <div class="bubble"></div>
        <div class="bubble"></div>
        <div class="bubble"></div>
        <div class="bubble"></div>
        <div class="bubble"></div>
        <div class="bubble"></div>
        <div class="bubble"></div>
        <div class="bubble"></div>
        <div class="bubble"></div>
        <div class="bubble"></div>
        <div class="bubble"></div>
    </div>

    <!-- Floating Particles -->
    <div class="particles">
        <div class="particle"></div>
        <div class="particle"></div>
        <div class="particle"></div>
        <div class="particle"></div>
        <div class="particle"></div>
    </div>

    <div class="login-container">
        <form id="form1" runat="server">
            <h2 class="form-title">Welcome Back</h2>
            <p class="form-subtitle">Sign in to your restaurant account</p>
            
            <div class="form-group">
                <asp:Label ID="lblUser" runat="server" Text="Username" CssClass="form-label"></asp:Label>
                <asp:TextBox ID="txtUser" runat="server" CssClass="form-input" placeholder="Enter your username"></asp:TextBox>
                <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" 
                    ControlToValidate="txtUser" 
                    ErrorMessage="Username is required" 
                    CssClass="error-message"
                    Display="Dynamic"></asp:RequiredFieldValidator>
            </div>

            <div class="form-group">
                <asp:Label ID="lblPass" runat="server" Text="Password" CssClass="form-label"></asp:Label>
                <asp:TextBox ID="txtPass" TextMode="Password" runat="server" CssClass="form-input" placeholder="Enter your password"></asp:TextBox>
                <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" 
                    ControlToValidate="txtPass" 
                    ErrorMessage="Password is required" 
                    CssClass="error-message"
                    Display="Dynamic"></asp:RequiredFieldValidator>
            </div>

            <div class="form-group">
                <asp:Button ID="btnLogin" Text="Sign In" runat="server" OnClick="btnLogin_Click" CssClass="login-btn" />
            </div>

            <asp:Label ID="lblMsg" runat="server" ForeColor="Red" CssClass="error-message"></asp:Label>

            <div class="signup-section">
                <div class="signup-text">
                    <asp:Label ID="lblSignup" runat="server" Text="Don't have an account?"></asp:Label>
                </div>
                <asp:HyperLink ID="lnkSignup" runat="server" NavigateUrl="Signup.aspx" CssClass="signup-link">Create Account</asp:HyperLink>
            </div>
        </form>
    </div>

    <script src="js/login-animations.js"></script>
</body>
</html>