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

    SqlConnection con;
    SqlCommand cmd;
    protected void Page_Load(object sender, EventArgs e)
    {


        
        string username = Request.QueryString["txtUsername"].ToString();
        string pwd = Request.QueryString["txtPassword"].ToString();
        

        SqlConnection con = new SqlConnection(ConfigurationManager.AppSettings["LIS"]);
        SqlCommand cmd = new SqlCommand();
        con.Open();
        cmd.Connection = con;
        cmd.CommandText = "select staff_id,name,email from StaffMaster  where username='" + username + "' and pwd='" + pwd + "' and Status='Active' ";
       
        SqlDataReader dr = cmd.ExecuteReader();
        if (dr.Read())
        {
            Session.Add("staff_id", dr.GetInt32(0));
            Session.Add("sfname", dr.GetString(1));
            Response.Write("<script>window.location.href='Staff/StaffDefault.aspx';</script>");
            // Response.Redirect("Default.aspx");
        }
        else
        {
            Response.Write("<script>alert('User Name and Password are not Valid!');</script>");
            Response.Write("<script>window.location.href='StaffLogin.aspx';</script>");
        }
    }
}