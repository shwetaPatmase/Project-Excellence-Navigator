using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Configuration;

public partial class RegistrationSuccess : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {

        string name = Request.QueryString["txtname"].ToString();
        string email = Request.QueryString["txtemail"].ToString();
        string mobile = Request.QueryString["txtMobile"].ToString();
        string dept = Request.QueryString["txtDept"].ToString();
        string username = Request.QueryString["txtUsername"].ToString();
        string pwd = Request.QueryString["txtPassword"].ToString();
        
        SqlConnection con = new SqlConnection(ConfigurationManager.AppSettings["LIS"]);
        SqlCommand cmd = new SqlCommand();
        con.Open();
        cmd.Connection = con;
        cmd.CommandText = "insert into StaffMaster (name,email,mobileno,dept,username,pwd,Status) values(@name,@email,@mobileno,@dept,@username,@pwd,@Status)";
        cmd.Parameters.AddWithValue("@name", name);
        cmd.Parameters.AddWithValue("@email", email);
        cmd.Parameters.AddWithValue("@mobileno", mobile);
        cmd.Parameters.AddWithValue("@dept", dept);
        cmd.Parameters.AddWithValue("@username", username);
        cmd.Parameters.AddWithValue("@pwd", pwd);
        cmd.Parameters.AddWithValue("@Status", "Active");
        int i = cmd.ExecuteNonQuery();
        if (i != null)
        {
            con.Close();
            Response.Write("<script>alert('Staff Registration successful');</script>");
           
            // Response.Redirect("Default.aspx");
        }
        else
        {
            Response.Write("<script>alert('Registration not successful..try again!!');</script>");
            Response.Write("<script>window.location.href='StaffRegistration.aspx';</script>");
        }
    }
}