using System;
using System.Web.UI;

namespace RestaurantManagement
{
    public partial class Navbar : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // Set page title
            Page.Title = "Restaurant Navbar";

            // You can add any server-side logic here if needed
            // For example, checking user permissions, highlighting active menu items, etc.
        }

        // Method to highlight active menu item based on current page
        public void SetActiveMenuItem(string currentPage)
        {
            // This method can be called from other pages to set active menu
            // Currently handled by JavaScript for better performance

            switch (currentPage.ToLower())
            {
                case "home.aspx":
                case "default.aspx":
                    // Set Home as active
                    ClientScript.RegisterStartupScript(this.GetType(), "setActive",
                        "document.getElementById('homeLink').classList.add('active');", true);
                    break;
                case "menu.aspx":
                    // Set Menu as active
                    ClientScript.RegisterStartupScript(this.GetType(), "setActive",
                        "document.getElementById('menuLink').classList.add('active');", true);
                    break;
                case "order.aspx":
                    // Set Order as active
                    ClientScript.RegisterStartupScript(this.GetType(), "setActive",
                        "document.getElementById('orderLink').classList.add('active');", true);
                    break;
                case "bill.aspx":
                    // Set Bill as active
                    ClientScript.RegisterStartupScript(this.GetType(), "setActive",
                        "document.getElementById('billLink').classList.add('active');", true);
                    break;
            }
        }

        // Property to get/set the restaurant name
        public string RestaurantName { get; set; } = "RestaurantPro";

        // Method to check if user has access to certain menu items
        public bool HasMenuAccess()
        {
            // Add your authorization logic here
            // For example, check user roles, permissions, etc.
            // You can check Session variables or user authentication
            return true; // Default: allow access
        }

        public bool HasOrderAccess()
        {
            // Add your authorization logic here
            return true; // Default: allow access
        }

        public bool HasBillAccess()
        {
            // Add your authorization logic here
            return true; // Default: allow access
        }

        // Method to get user role (example)
        private string GetUserRole()
        {
            // Example: return Session["UserRole"]?.ToString() ?? "Guest";
            return "Admin"; // Default for demo
        }

        // Method to customize navbar based on user role
        protected void CustomizeNavbarForUser()
        {
            string userRole = GetUserRole();

            // Example: Hide certain menu items based on user role
            switch (userRole.ToLower())
            {
                case "guest":
                    // Hide admin features
                    ClientScript.RegisterStartupScript(this.GetType(), "hideAdmin",
                        "document.getElementById('menuLink').style.display = 'none';", true);
                    break;
                case "staff":
                    // Show order and bill, hide menu management
                    break;
                case "admin":
                    // Show all menu items
                    break;
            }
        }
    }
}