using System;
using System.Configuration;
using System.Data.SqlClient;
using System.Web.UI;

namespace RestaurantManagement
{
   

    public partial class Signup : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
    {
        ValidationSettings.UnobtrusiveValidationMode = UnobtrusiveValidationMode.None;
    }
        protected void btnSignup_Click(object sender, EventArgs e)
        {
            if (txtPass.Text != txtConfirm.Text)
            {
                lblMsg.Text = "Passwords do not match!";
                return;
            }

            // ✅ Use the same name as in Login (RestaurantDB)
            string cs = ConfigurationManager.ConnectionStrings["RestaurantDB"].ConnectionString;
            using (SqlConnection con = new SqlConnection(cs))
            {
                string query = "INSERT INTO Users (Username, Password, Email, Phone) VALUES (@u, @p, @e, @ph)";
                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@u", txtUser.Text);
                cmd.Parameters.AddWithValue("@p", txtPass.Text);  // 🔒 later use hashing (MD5/SHA)
                cmd.Parameters.AddWithValue("@e", txtEmail.Text);
                cmd.Parameters.AddWithValue("@ph", txtPhone.Text);

                con.Open();
                int result = cmd.ExecuteNonQuery();

                if (result > 0)
                {
                    lblMsg.ForeColor = System.Drawing.Color.Green;
                    lblMsg.Text = "Signup Successful! Redirecting to Login...";
                    Response.AddHeader("REFRESH", "2;URL=Login.aspx");
                }
                else
                {
                    lblMsg.Text = "Something went wrong!";
                }
            }
        }
    }
}
