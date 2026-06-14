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
        string year = Request.QueryString["txtYear"].ToString();
        string collegeID = Request.QueryString["txtCollegeID"].ToString();
        string username = Request.QueryString["txtUsername"].ToString();
        string pwd = Request.QueryString["txtPassword"].ToString();
        string branch = Request.QueryString["ddlbranch"].ToString();
        string sem= Request.QueryString["ddlsem"].ToString();

        
      

        SqlConnection con = new SqlConnection(ConfigurationManager.AppSettings["LIS"]);
        SqlCommand cmd = new SqlCommand();
        con.Open();

        // Check if user with the same sname, email, or username already exists
        cmd.Connection = con;
        cmd.CommandText = "SELECT COUNT(*) FROM StudentMaster WHERE sname = @name OR email = @email OR username = @username";
        cmd.Parameters.AddWithValue("@name", name);
        cmd.Parameters.AddWithValue("@email", email);
        cmd.Parameters.AddWithValue("@username", username);

        int userExists = (int)cmd.ExecuteScalar();  // ExecuteScalar returns the count

        if (userExists > 0)
        {
            Response.Write("<script>alert('User with the same name, email, or username already exists!');</script>");
            Response.Write("<script>window.location.href='Registration.aspx';</script>");
        }
        else
        {
            // Proceed with the insert if no user exists
            cmd.CommandText = "INSERT INTO StudentMaster (sname, email, year, collegeid, sem, branch, username, pwd) " +
                              "VALUES (@name, @email, @year, @collegeid, @sem, @branch, @username, @pwd)";
            cmd.Parameters.AddWithValue("@year", year);
            cmd.Parameters.AddWithValue("@collegeid", collegeID);
            cmd.Parameters.AddWithValue("@sem", sem);
            cmd.Parameters.AddWithValue("@branch", branch);
            cmd.Parameters.AddWithValue("@pwd", pwd);

            int i = cmd.ExecuteNonQuery();

            if (i > 0)
            {
                Response.Write("<script>alert('Registration successful');</script>");
                Response.Write("<script>window.location.href='StudentLogin.aspx';</script>");
            }
            else
            {
                Response.Write("<script>alert('Registration not successful..try again!!');</script>");
                Response.Write("<script>window.location.href='Registration.aspx';</script>");
            }
        }

        con.Close();




    }
}