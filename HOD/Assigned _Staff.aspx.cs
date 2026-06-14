using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Configuration;
using System.Data.SqlClient;
using System.IO;
public partial class HOD_Assigned__Staff : System.Web.UI.Page
{
    SqlConnection con;
    SqlCommand cmd;
    protected void Page_Load(object sender, EventArgs e)
    {

    }

    protected void btnsave_Click(object sender, EventArgs e)
    {
        SqlConnection con = new SqlConnection(ConfigurationManager.AppSettings["LIS"]);
        SqlCommand cmd = new SqlCommand();
        con.Open();

        try
        {
            cmd.Connection = con;

            // Check if the record exists and assign the staff_id correctly.
            cmd.CommandText = "UPDATE Project_group SET staff_id = @staff_id WHERE Group_name = @Group_name";
            cmd.Parameters.AddWithValue("@staff_id", ddlstaf.SelectedValue.ToString()); 
            cmd.Parameters.AddWithValue("@Group_name", ddlgroup.SelectedItem.ToString()); 

            int n = cmd.ExecuteNonQuery(); // Execute the update query

            if (n > 0)
            {
                Response.Write("<script>alert('Project_group Assigned Successfully.....');</script>");
            }
            else
            {
                Response.Write("<script>alert('Error in Project.....');</script>");
            }
        }
        catch (Exception ex)
        {
            Response.Write("<script>alert('Error: " + ex.Message + "');</script>");
        }
        finally
        {
            con.Close(); // Ensure the connection is closed
        }


    }


}