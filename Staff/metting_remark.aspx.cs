using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Configuration;
public partial class Staff_schedule_metting : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
          btnUpdate.Visible = false;
            btndelet.Visible = false;

            showdata.SelectCommand = @"SELECT   pg.Group_name as pgGroup_name , s.schedule_heading  as sc_heading , s.schedule_date as sc_date, s.remark , s.mark ,s.staff_id AS staff ,sc_id as id FROM  schedule s
JOIN Project_group pg ON   s.staff_id = pg.staff_id   where  pg.staff_id ='" + Session["staff_id"] + "'";
        }
    }

    protected void btnvoter_Click(object sender, EventArgs e)
    {
        // Get the button that was clicked
        Button btn = (Button)sender;

        // Retrieve the CommandArgument (which contains account_number and nomineename)
        string[] args = btn.CommandArgument.Split('|');
        
        string remark= args[0];
        string mark= args[1];
        hf_staff.Value = args[2];
        hf_Sc_id.Value = args[3];
        
        txtmeeting_Re.Text = remark;
        txtmetting_mark.Text = mark;
        btnUpdate.Visible = true;
        btndelet.Visible = true;
        




    }

    protected void btnUpdate_Click(object sender, EventArgs e)
    {
        SqlConnection con = new SqlConnection(ConfigurationManager.AppSettings["LIS"]);
        SqlCommand cmd = new SqlCommand();
        con.Open();

        cmd.Connection = con;
        cmd.CommandText = "Update schedule set remark=@remark ,mark=@mark where  sc_id=@sc_id  ";
        cmd.Connection = con;

      
        cmd.Parameters.AddWithValue("@remark", txtmeeting_Re.Text);
        cmd.Parameters.AddWithValue("@mark", txtmetting_mark.Text);
        cmd.Parameters.AddWithValue("@sc_id", hf_Sc_id.Value);

        int n = cmd.ExecuteNonQuery();
        if (n > 0)
        {
            Response.Write("<script>alert('schedule  remark Added   Successfully.....'); </script>");


        }
        else
        {
            Response.Write("<script>alert(Error in schedule.....'); </script>");
        }

        con.Close();

        hf_Sc_id.Value = "";
        txtmeeting_Re.Text = "";
        txtmetting_mark.Text = "";
        btnUpdate.Visible = false;
        btndelet.Visible = false;

        Response.Redirect("StaffDefault.aspx");





    }

    protected void btndelet_Click(object sender, EventArgs e)
    {
        SqlConnection con = new SqlConnection(ConfigurationManager.AppSettings["LIS"]);
        SqlCommand cmd = new SqlCommand();
        con.Open();

        cmd.Connection = con;
        cmd.CommandText = "delete schedule  where  sc_id=@sc_id  ";
        cmd.Connection = con;

        cmd.Parameters.AddWithValue("@sc_id", hf_Sc_id.Value);

        int n = cmd.ExecuteNonQuery();
        if (n > 0)
        {
            Response.Write("<script>alert('schedule  remark Added   Successfully.....'); </script>");


        }
        else
        {
            Response.Write("<script>alert(Error in schedule.....'); </script>");
        }

        con.Close();

        hf_Sc_id.Value = "";
        txtmeeting_Re.Text = "";
        txtmetting_mark.Text = "";
        btnUpdate.Visible = false;
        btndelet.Visible = false;

        Response.Redirect("StaffDefault.aspx");



    }
}