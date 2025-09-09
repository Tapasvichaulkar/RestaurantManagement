using System;
using System.Data.SqlClient;
using System.Data;
using System.Configuration;

namespace RestaurantManagement
{
    public partial class Menu : System.Web.UI.Page
    {
        SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["RestaurantDB"].ConnectionString);

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
                LoadMenu();
        }

        void LoadMenu()
        {
            SqlDataAdapter da = new SqlDataAdapter("SELECT * FROM Menu", con);
            DataTable dt = new DataTable();
            da.Fill(dt);
            GridView1.DataSource = dt;
            GridView1.DataBind();
        }

        protected void btnAdd_Click(object sender, EventArgs e)
        {
            SqlCommand cmd = new SqlCommand("INSERT INTO Menu (DishName, Price) VALUES (@n,@p)", con);
            cmd.Parameters.AddWithValue("@n", txtDish.Text);
            cmd.Parameters.AddWithValue("@p", txtPrice.Text);
            con.Open();
            cmd.ExecuteNonQuery();
            con.Close();
            LoadMenu();
        }
    }
}
