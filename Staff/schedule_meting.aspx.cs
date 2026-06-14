using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Configuration;

public partial class Staff_schedule_meting : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            btnsave.Visible = false;
            showdata.SelectCommand = "SELECT  pg.Group_name AS pgGroup_name , sm.sname AS leader_name, sf.name AS staff_name ,pg.g_id AS pg_g_id ,sf.staff_id AS  sf_staff_id FROM  Project_group pg JOIN   StudentMaster sm ON pg.leader_id = sm.sid   JOIN  StaffMaster sf ON pg.staff_id = sf.staff_id  where  pg.staff_id='" + Session["staff_id"] + "'";
        }

    }


    protected void btnvoter_Click(object sender, EventArgs e)
    {
        // Get the button that was clicked
        Button btn = (Button)sender;

        // Retrieve the CommandArgument (which contains account_number and nomineename)
        string[] args = btn.CommandArgument.Split('|');
        string Group_name = args[0]; // The first part is account_number
        string staff_name = args[1]; // The second part is nomineename
        hf_g_id.Value = args[2];
        hf_staff_id.Value = args[3];
        txtgroup.Text = Group_name;
        btnsave.Visible = true;

     //   Repeater1.DataBind();
    }






    protected void btnsave_Click(object sender, EventArgs e)
    {

        SqlConnection con = new SqlConnection(ConfigurationManager.AppSettings["LIS"]);
        SqlCommand cmd = new SqlCommand();
        con.Open();

        cmd.Connection = con;
        cmd.CommandText = "insert into schedule(g_id,schedule_heading,schedule_date,remark,mark,staff_id,hod_re)values(@g_id,@schedule_heading,@schedule_date,@remark,@mark,@staff_id,@hod_re)";
        cmd.Connection = con;

        cmd.Parameters.AddWithValue("@g_id", hf_g_id.Value);
        cmd.Parameters.AddWithValue("@schedule_heading", txtschedulheading.Text);
        cmd.Parameters.AddWithValue("@schedule_date",txtschedule_date.Text );
        cmd.Parameters.AddWithValue("@remark", "-");
        cmd.Parameters.AddWithValue("@mark", "_");
        cmd.Parameters.AddWithValue("@staff_id", Session["staff_id"]);
        cmd.Parameters.AddWithValue("@hod_re", "-");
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

        hf_g_id.Value = "";
        txtschedulheading.Text = "";
        txtschedule_date.Text = "";
        btnsave.Visible = false;
        Response.Redirect("StaffDefault.aspx");

    }
}