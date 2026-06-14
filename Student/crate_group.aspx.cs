using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Configuration;
public partial class Student_crate_group : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {

    }

    protected void btnsave_Click(object sender, EventArgs e)
    {
        SqlConnection con = new SqlConnection(ConfigurationManager.AppSettings["LIS"]);
        SqlCommand cmd = new SqlCommand();
        con.Open();

        cmd.Connection = con;
        cmd.CommandText = "insert into Project_group(Group_name,Title,leader_id,Group_status,staff_id)values(@Group_name,@Title,@leader_id,@Group_status,@staff_id)";
        cmd.Connection = con;

        cmd.Parameters.AddWithValue("@Group_name", txtgname.Text);
        cmd.Parameters.AddWithValue("@Title", Txttille.Text);
        
        cmd.Parameters.AddWithValue("@leader_id", Session["sid"]);
        cmd.Parameters.AddWithValue("@Group_status", "Active");
        cmd.Parameters.AddWithValue("@staff_id", "0");

        int n = cmd.ExecuteNonQuery();
        if (n > 0)
        {
            Response.Write("<script>alert('Project Group created  Successfully.....'); </script>");     
        }
        else
        {
            Response.Write("<script>alert(Error in Project.....'); </script>");         
        }

        con.Close();
    }
}