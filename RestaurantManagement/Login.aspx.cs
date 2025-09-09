using System;
using System.Configuration;
using System.Data.SqlClient;
using System.Web.UI;

namespace RestaurantManagement
{
    public partial class Login : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            ValidationSettings.UnobtrusiveValidationMode = UnobtrusiveValidationMode.None;
        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["RestaurantDB"].ConnectionString);
            con.Open();
            SqlCommand cmd = new SqlCommand("SELECT * FROM Users WHERE (Username=@u OR Email=@u) AND Password=@p", con);
            cmd.Parameters.AddWithValue("@u", txtUser.Text);
            cmd.Parameters.AddWithValue("@p", txtPass.Text);
            SqlDataReader dr = cmd.ExecuteReader();

            if (dr.HasRows)
            {
                // Close connection first
                dr.Close();
                con.Close();

                // Login successful - show popup then redirect
                ShowSuccessPopup();
            }
            else
            {
                lblMsg.Text = "Invalid Username or Password!";

                // Close connection
                dr.Close();
                con.Close();

                // Add shake animation for failed login
                ClientScript.RegisterStartupScript(this.GetType(), "shake",
                    "document.querySelector('.login-container').style.animation = 'shake 0.5s ease-in-out';", true);
            }
        }

        private void ShowSuccessPopup()
        {
            string script = @"
                // Show success popup
                if (typeof showLoginSuccess === 'function') {
                    showLoginSuccess();
                    
                    // Redirect after popup animation (3.5 seconds)
                    setTimeout(function() {
                        window.location.href = 'Home.aspx';
                    }, 3500);
                } else {
                    // Fallback if popup function not loaded
                    alert('Login Successful! Redirecting...');
                    setTimeout(function() {
                        window.location.href = 'Home.aspx';
                    }, 1000);
                }
            ";

            ClientScript.RegisterStartupScript(this.GetType(), "loginSuccess", script, true);
        }
    }
}