using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;

namespace RestaurantManagement
{
    public partial class Bill : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadOrderData();
            }
        }

        private void LoadOrderData()
        {
            try
            {
                // Get cart data from session
                string cartData = Session["CartData"] as string;
                string orderId = Session["OrderId"] as string;
                DateTime orderDateTime = Session["OrderDateTime"] != null ?
                    (DateTime)Session["OrderDateTime"] : DateTime.Now;

                if (string.IsNullOrEmpty(cartData))
                {
                    // Show empty cart panel
                    pnlOrderSummary.Visible = false;
                    pnlEmptyCart.Visible = true;
                    return;
                }

                // Display order information
                lblOrderId.Text = orderId ?? "N/A";
                lblOrderDate.Text = orderDateTime.ToString("dd MMM yyyy, hh:mm tt");

                // Parse cart data and bind to repeater
                List<OrderItem> orderItems = ParseCartData(cartData);
                rptOrderItems.DataSource = orderItems;
                rptOrderItems.DataBind();

                // Calculate totals
                CalculateAndDisplayTotals(orderItems);

                // Show order summary panel
                pnlOrderSummary.Visible = true;
                pnlEmptyCart.Visible = false;
            }
            catch (Exception ex)
            {
                // Handle error
                Response.Write($"<script>alert('Error loading order data: {ex.Message}');</script>");
                pnlOrderSummary.Visible = false;
                pnlEmptyCart.Visible = true;
            }
        }

        private List<OrderItem> ParseCartData(string cartData)
        {
            List<OrderItem> items = new List<OrderItem>();

            if (string.IsNullOrEmpty(cartData))
                return items;

            // Cart data format: name|price|qty;name|price|qty;...
            string[] itemStrings = cartData.Split(';');

            foreach (string itemString in itemStrings)
            {
                if (string.IsNullOrEmpty(itemString.Trim()))
                    continue;

                string[] parts = itemString.Split('|');
                if (parts.Length == 3)
                {
                    try
                    {
                        string name = parts[0].Trim();
                        decimal price = decimal.Parse(parts[1].Trim());
                        int quantity = int.Parse(parts[2].Trim());

                        items.Add(new OrderItem
                        {
                            Name = name,
                            Price = price,
                            Quantity = quantity,
                            Total = price * quantity
                        });
                    }
                    catch (Exception ex)
                    {
                        // Log parsing error but continue
                        System.Diagnostics.Debug.WriteLine($"Error parsing item: {itemString} - {ex.Message}");
                    }
                }
            }

            return items;
        }

        private void CalculateAndDisplayTotals(List<OrderItem> orderItems)
        {
            decimal subtotal = orderItems.Sum(item => item.Total);
            decimal taxRate = 0.18m; // 18% GST
            decimal tax = subtotal * taxRate;
            decimal deliveryCharges = subtotal > 500 ? 0 : 50; // Free delivery above ₹500
            decimal total = subtotal + tax + deliveryCharges;

            lblSubtotal.Text = subtotal.ToString("F2");
            lblTax.Text = tax.ToString("F2");
            lblDelivery.Text = deliveryCharges.ToString("F2");
            lblTotal.Text = total.ToString("F2");

            // Store totals in session for payment processing
            Session["Subtotal"] = subtotal;
            Session["Tax"] = tax;
            Session["DeliveryCharges"] = deliveryCharges;
            Session["TotalAmount"] = total;
        }

        protected void btnConfirmPayment_Click(object sender, EventArgs e)
        {
            try
            {
                string selectedPayment = hdnSelectedPayment.Value;
                string eventArgument = Request["__EVENTARGUMENT"];

                if (string.IsNullOrEmpty(selectedPayment))
                {
                    ClientScript.RegisterStartupScript(this.GetType(), "alert",
                        "alert('Please select a payment method.');", true);
                    return;
                }

                bool paymentSuccess = false;
                string paymentStatus = "";

                // Handle different payment flows
                if (eventArgument == "CASH_SUCCESS")
                {
                    paymentSuccess = true;
                    paymentStatus = "Cash on Delivery";
                }
                else if (eventArgument == "ONLINE_SUCCESS")
                {
                    paymentSuccess = true;
                    paymentStatus = "Payment Successful";
                }
                else
                {
                    // This shouldn't happen with the new flow, but keep for safety
                    paymentSuccess = ProcessPayment(selectedPayment);
                    paymentStatus = paymentSuccess ? "Payment Successful" : "Payment Failed";
                }

                if (paymentSuccess)
                {
                    // Save order to database
                    SaveOrderToDatabase(paymentStatus);

                    // Set success message details
                    lblConfirmOrderId.Text = Session["OrderId"] as string;

                    // Clear session data
                    ClearOrderSession();

                    // Show success message (already handled by JavaScript for new flow)
                    if (string.IsNullOrEmpty(eventArgument))
                    {
                        ClientScript.RegisterStartupScript(this.GetType(), "success",
                            "showSuccessMessage();", true);
                    }
                }
                else
                {
                    ClientScript.RegisterStartupScript(this.GetType(), "error",
                        "alert('Payment failed. Please try again.');", true);
                }
            }
            catch (Exception ex)
            {
                ClientScript.RegisterStartupScript(this.GetType(), "error",
                    $"alert('Error processing payment: {ex.Message}');", true);
            }
        }

        private bool ProcessPayment(string paymentMethod)
        {
            // Simulate payment processing
            // In a real application, you would integrate with payment gateways

            switch (paymentMethod.ToLower())
            {
                case "cash":
                    // Cash on delivery - always successful
                    return true;

                case "card":
                    // Simulate card payment processing
                    // Here you would integrate with payment gateway like Razorpay, Paytm, etc.
                    return SimulateCardPayment();

                case "upi":
                    // Simulate UPI payment processing
                    return SimulateUPIPayment();

                case "wallet":
                    // Simulate wallet payment processing
                    return SimulateWalletPayment();

                default:
                    return false;
            }
        }

        private bool SimulateCardPayment()
        {
            // Simulate 90% success rate for demonstration
            Random random = new Random();
            return random.NextDouble() > 0.1;
        }

        private bool SimulateUPIPayment()
        {
            // Simulate 95% success rate for demonstration
            Random random = new Random();
            return random.NextDouble() > 0.05;
        }

        private bool SimulateWalletPayment()
        {
            // Simulate 92% success rate for demonstration
            Random random = new Random();
            return random.NextDouble() > 0.08;
        }

        private void SaveOrderToDatabase(string paymentStatus)
        {
            // TODO: Implement database saving logic
            // This is where you would save the order details to your database

            string orderId = Session["OrderId"] as string;
            string cartData = Session["CartData"] as string;
            decimal totalAmount = Session["TotalAmount"] != null ? (decimal)Session["TotalAmount"] : 0;
            string paymentMethod = hdnSelectedPayment.Value;
            DateTime orderDateTime = Session["OrderDateTime"] != null ?
                (DateTime)Session["OrderDateTime"] : DateTime.Now;

            // Parse cart items for detailed saving
            List<OrderItem> orderItems = ParseCartData(cartData);

            // Example database insertion (uncomment and modify as needed):
            /*
            string connectionString = ConfigurationManager.ConnectionStrings["YourConnectionString"].ConnectionString;
            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                // Save main order
                string orderQuery = @"INSERT INTO Orders (OrderId, TotalAmount, PaymentMethod, PaymentStatus, OrderDateTime, Status, DeliveryCharges, Tax, Subtotal) 
                                    VALUES (@OrderId, @TotalAmount, @PaymentMethod, @PaymentStatus, @OrderDateTime, @Status, @DeliveryCharges, @Tax, @Subtotal)";
                
                using (SqlCommand cmd = new SqlCommand(orderQuery, conn))
                {
                    cmd.Parameters.AddWithValue("@OrderId", orderId);
                    cmd.Parameters.AddWithValue("@TotalAmount", totalAmount);
                    cmd.Parameters.AddWithValue("@PaymentMethod", paymentMethod);
                    cmd.Parameters.AddWithValue("@PaymentStatus", paymentStatus);
                    cmd.Parameters.AddWithValue("@OrderDateTime", orderDateTime);
                    cmd.Parameters.AddWithValue("@Status", "Confirmed");
                    cmd.Parameters.AddWithValue("@DeliveryCharges", Session["DeliveryCharges"]);
                    cmd.Parameters.AddWithValue("@Tax", Session["Tax"]);
                    cmd.Parameters.AddWithValue("@Subtotal", Session["Subtotal"]);
                    
                    conn.Open();
                    cmd.ExecuteNonQuery();
                }

                // Save order items
                foreach (OrderItem item in orderItems)
                {
                    string itemQuery = @"INSERT INTO OrderItems (OrderId, ItemName, Price, Quantity, Total) 
                                       VALUES (@OrderId, @ItemName, @Price, @Quantity, @Total)";
                    
                    using (SqlCommand cmd = new SqlCommand(itemQuery, conn))
                    {
                        cmd.Parameters.AddWithValue("@OrderId", orderId);
                        cmd.Parameters.AddWithValue("@ItemName", item.Name);
                        cmd.Parameters.AddWithValue("@Price", item.Price);
                        cmd.Parameters.AddWithValue("@Quantity", item.Quantity);
                        cmd.Parameters.AddWithValue("@Total", item.Total);
                        
                        cmd.ExecuteNonQuery();
                    }
                }
            }
            */

            // For now, just log the order details
            System.Diagnostics.Debug.WriteLine($"Order saved: {orderId}, Amount: {totalAmount}, Payment: {paymentMethod}, Status: {paymentStatus}");

            // Send confirmation email/SMS (implement as needed)
            SendOrderConfirmation(orderId, paymentStatus);
        }

        private void SendOrderConfirmation(string orderId, string paymentStatus)
        {
            // TODO: Implement email/SMS confirmation
            // This is where you would send confirmation to the customer

            try
            {
                // Example email sending logic (implement as needed):
                /*
                string customerEmail = Session["CustomerEmail"] as string;
                if (!string.IsNullOrEmpty(customerEmail))
                {
                    string subject = $"Order Confirmation - {orderId}";
                    string body = $"Your order {orderId} has been confirmed. Payment status: {paymentStatus}";
                    
                    // Use your preferred email service (SMTP, SendGrid, etc.)
                    SendEmail(customerEmail, subject, body);
                }
                */

                System.Diagnostics.Debug.WriteLine($"Confirmation sent for order: {orderId}");
            }
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine($"Error sending confirmation: {ex.Message}");
            }
        }

        private void ClearOrderSession()
        {
            Session.Remove("CartData");
            Session.Remove("OrderId");
            Session.Remove("OrderDateTime");
            Session.Remove("Subtotal");
            Session.Remove("Tax");
            Session.Remove("DeliveryCharges");
            Session.Remove("TotalAmount");
        }

        // Method to get order summary for external use
        public string GetOrderSummary()
        {
            string cartData = Session["CartData"] as string;
            if (string.IsNullOrEmpty(cartData))
                return "No items in cart";

            List<OrderItem> items = ParseCartData(cartData);
            string summary = "";

            foreach (OrderItem item in items)
            {
                summary += $"{item.Name} x{item.Quantity} = ₹{item.Total:F2}\n";
            }

            decimal total = Session["TotalAmount"] != null ? (decimal)Session["TotalAmount"] : 0;
            summary += $"\nTotal Amount: ₹{total:F2}";

            return summary;
        }

        // Method to validate order before payment
        private bool ValidateOrder()
        {
            string cartData = Session["CartData"] as string;
            if (string.IsNullOrEmpty(cartData))
            {
                ClientScript.RegisterStartupScript(this.GetType(), "error",
                    "alert('No items in cart. Please add items first.');", true);
                return false;
            }

            decimal totalAmount = Session["TotalAmount"] != null ? (decimal)Session["TotalAmount"] : 0;
            if (totalAmount <= 0)
            {
                ClientScript.RegisterStartupScript(this.GetType(), "error",
                    "alert('Invalid order amount.');", true);
                return false;
            }

            return true;
        }

        // Generate invoice number
        private string GenerateInvoiceNumber()
        {
            return "INV" + DateTime.Now.ToString("yyyyMMdd") + new Random().Next(1000, 9999);
        }

        // Calculate delivery time
        private string CalculateDeliveryTime()
        {
            DateTime deliveryTime = DateTime.Now.AddMinutes(new Random().Next(30, 45));
            return deliveryTime.ToString("hh:mm tt");
        }
    }

    // Helper class for order items
    public class OrderItem
    {
        public string Name { get; set; }
        public decimal Price { get; set; }
        public int Quantity { get; set; }
        public decimal Total { get; set; }
    }

    // Helper class for order summary
    public class OrderSummary
    {
        public string OrderId { get; set; }
        public DateTime OrderDateTime { get; set; }
        public List<OrderItem> Items { get; set; }
        public decimal Subtotal { get; set; }
        public decimal Tax { get; set; }
        public decimal DeliveryCharges { get; set; }
        public decimal TotalAmount { get; set; }
        public string PaymentMethod { get; set; }
        public string PaymentStatus { get; set; }
        public string InvoiceNumber { get; set; }
        public string EstimatedDeliveryTime { get; set; }

        public OrderSummary()
        {
            Items = new List<OrderItem>();
        }
    }
}