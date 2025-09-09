using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace RestaurantManagement
{
    public partial class Order : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // Initialize any default values if needed
            }
        }

        protected void btnProceedToBill_Click(object sender, EventArgs e)
        {
            try
            {
                // Get cart data from hidden field
                string cartData = hdnCartItems.Value;

                if (string.IsNullOrEmpty(cartData))
                {
                    // Handle empty cart
                    ClientScript.RegisterStartupScript(this.GetType(), "alert",
                        "alert('Your cart is empty. Please add items to proceed.');", true);
                    return;
                }

                // Store cart data in session for the bill page
                Session["CartData"] = cartData;
                Session["OrderDateTime"] = DateTime.Now;
                Session["OrderId"] = GenerateOrderId();

                // Redirect to bill page
                Response.Redirect("Bill.aspx");
            }
            catch (Exception ex)
            {
                // Handle any errors
                ClientScript.RegisterStartupScript(this.GetType(), "error",
                    $"alert('Error processing order: {ex.Message}');", true);
            }
        }

        private string GenerateOrderId()
        {
            // Generate a unique order ID
            return "ORD" + DateTime.Now.ToString("yyyyMMddHHmmss") + new Random().Next(100, 999);
        }
    }
}1