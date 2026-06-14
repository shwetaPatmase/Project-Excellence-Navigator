using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class HOD_ViewStudent : System.Web.UI.Page
{

    SqlConnection con;
    SqlCommand cmd;
    protected void Page_Load(object sender, EventArgs e)
    {

        if (!IsPostBack)
        {
            SqlDataDonorData.SelectCommand = "select * from StudentMaster inner join  Files on StudentMaster.sid=Files.uid  where staff='" + Session["sfname"] + "'";
        }
    }

    protected void GridView1_SelectedIndexChanged(object sender, EventArgs e)
    {
        string str = GridView1.SelectedRow.Cells[1].Text.ToString();
        // Response.Write("Value="+ GridView1.SelectedRow.Cells[1].Text.ToString()+"sagar");
        if (str.Equals("&nbsp;"))
        {


        }
        else
        {
            int pid = Convert.ToInt32(GridView1.SelectedRow.Cells[1].Text.ToString());

            con = new SqlConnection(ConfigurationManager.AppSettings["LIS"]);
            cmd = new SqlCommand();
            con.Open();
            cmd.CommandText = "select fname from Files where fid=" + pid;
            cmd.Connection = con;
            SqlDataReader obj = cmd.ExecuteReader();
            if (obj.Read())
            {
                if (obj.GetString(0) == "")
                {

                }
                else
                {

                    Response.ContentType = "Application/octect-stream";
                    Response.AppendHeader("Content-Disposition", "filename=" + obj.GetString(0) + "");
                    Response.TransmitFile(Server.MapPath("../Files/" + obj.GetString(0) + ""));
                    Response.End();
                }
            }
            con.Close();

        }
    }
}