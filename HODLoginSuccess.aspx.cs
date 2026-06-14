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


        
        string username = Request.QueryString["txtUsername"].ToString();
        string pwd = Request.QueryString["txtPassword"].ToString();
        

       
        if (username=="admin" && pwd=="super")
        {
            Session.Add("admin", "admin");
            Response.Write("<script>window.location.href='HOD/HODDefault.aspx';</script>");
            // Response.Redirect("Default.aspx");

        }
        else
        {
            Response.Write("<script>alert('User Name and Password are not Valid!');</script>");
            Response.Write("<script>window.location.href='HODLogin.aspx';</script>");
        }
    }
}