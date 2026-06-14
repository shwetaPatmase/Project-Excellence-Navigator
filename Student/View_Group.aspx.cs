using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Configuration;
public partial class Student_View_Group : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        SqlConnection con = new SqlConnection(ConfigurationManager.AppSettings["LIS"]);
        SqlCommand cmd = new SqlCommand();
        con.Open();
        cmd.Connection = con;
        cmd.CommandText = "select * from GroupMembers  where student_id='" + Session["sid"] + "'";

        SqlDataReader dr = cmd.ExecuteReader();
        if (dr.Read())
        {
            Label1.Text = dr.GetInt32(2).ToString();
        }
        else
        {
            Response.Write("<script>alert('Session LogOut!');</script>");
            Response.Write("<script>window.location.href='../Default.aspx';</script>");
        }

        con.Close();




        showdata.SelectCommand = "SELECT  sm.sname, pg.Group_name,pg.staff_id,gm.student_id, sm2.name  FROM  GroupMembers gm JOIN  Project_group pg ON gm.g_id = pg.g_id JOIN  StudentMaster sm ON gm.student_id = sm.sid  JOIN  StaffMaster sm2 ON pg.staff_id = sm2.staff_id  where pg.g_id="+ Label1.Text;
    }

    



}