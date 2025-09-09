<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Signup.aspx.cs" Inherits="RestaurantManagement.Signup" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Signup - Restaurant Management</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
    <meta charset="utf-8"/>
    <link href="css/signup-styles.css" rel="stylesheet" type="text/css" />
</head>
<body>
    <form id="form1" runat="server">
        <h2>Create Account</h2>
        
        <div class="input-group">
            <asp:Label ID="lblUser" runat="server" Text="Username:" AssociatedControlID="txtUser"></asp:Label>
            <asp:TextBox ID="txtUser" runat="server" placeholder="Enter your username"></asp:TextBox>
            <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" 
                ControlToValidate="txtUser" ErrorMessage="Username is required." Display="None"></asp:RequiredFieldValidator>
        </div>
        
        <div class="input-group">
            <asp:Label ID="lblEmail" runat="server" Text="Email:" AssociatedControlID="txtEmail"></asp:Label>
            <asp:TextBox ID="txtEmail" runat="server" placeholder="Enter your email address"></asp:TextBox>
            <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" 
                ControlToValidate="txtEmail" ErrorMessage="Email is required." Display="None"></asp:RequiredFieldValidator>
            <asp:RegularExpressionValidator ID="RegexEmail" runat="server"
                ControlToValidate="txtEmail"
                ErrorMessage="Enter a valid email address."
                ValidationExpression="^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$"
                Display="None"></asp:RegularExpressionValidator>
        </div>
        
        <div class="input-group">
            <asp:Label ID="lblPhone" runat="server" Text="Phone Number:" AssociatedControlID="txtPhone"></asp:Label>
            <asp:TextBox ID="txtPhone" runat="server" placeholder="Enter 10-digit phone number"></asp:TextBox>
            <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" 
                ControlToValidate="txtPhone" ErrorMessage="Phone number is required." Display="None"></asp:RequiredFieldValidator>
            <asp:RegularExpressionValidator ID="RegexPhone" runat="server"
                ControlToValidate="txtPhone"
                ErrorMessage="Enter a valid 10-digit phone number."
                ValidationExpression="^\d{10}$"
                Display="None"></asp:RegularExpressionValidator>
        </div>
        
        <div class="input-group">
            <asp:Label ID="lblPass" runat="server" Text="Password:" AssociatedControlID="txtPass"></asp:Label>
            <asp:TextBox ID="txtPass" runat="server" TextMode="Password" placeholder="Create a strong password"></asp:TextBox>
            <asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server" 
                ControlToValidate="txtPass" ErrorMessage="Password is required." Display="None"></asp:RequiredFieldValidator>
        </div>
        
        <div class="input-group">
            <asp:Label ID="lblConfirm" runat="server" Text="Confirm Password:" AssociatedControlID="txtConfirm"></asp:Label>
            <asp:TextBox ID="txtConfirm" runat="server" TextMode="Password" placeholder="Re-enter your password"></asp:TextBox>
            <asp:CompareValidator ID="CompareValidator1" runat="server" 
                ControlToCompare="txtPass" ControlToValidate="txtConfirm" 
                ErrorMessage="Passwords do not match." Display="None"></asp:CompareValidator>
        </div>
        
        <!-- ValidationSummary appears here, above the button -->
        <asp:ValidationSummary ID="ValidationSummary1" runat="server" 
            HeaderText="Please fix the following errors:" 
            ForeColor="Red" ShowSummary="true" />
            
        <asp:Button ID="btnSignup" runat="server" Text="Create Account" OnClick="btnSignup_Click" />
        
        <asp:Label ID="lblMsg" runat="server" ForeColor="Red"></asp:Label>
        
        <asp:HyperLink ID="lnkLogin" runat="server" NavigateUrl="Login.aspx">
            Already have an account? Login here
        </asp:HyperLink>
    </form>
</body>
</html>