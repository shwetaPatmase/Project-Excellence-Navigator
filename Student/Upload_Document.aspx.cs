using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.IO;
using System.Data.SqlClient;
using System.Configuration;
public partial class Student_Upload_Document : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {

    }

    protected void btnUpload_Click(object sender, EventArgs e)
    {
        if (fufile.HasFile == true)
        {
            string xpath = Server.MapPath("file");
            string path = xpath +"/"+ fufile.FileName;
            fufile.SaveAs(path);


            SqlConnection con = new SqlConnection(ConfigurationManager.AppSettings["LIS"]);
            SqlCommand cmd = new SqlCommand();
            con.Open();
            cmd.Connection = con;
            cmd.CommandText = "insert into Upload_document(uplod_file,sid,sname,udate)values(@uplod_file,@sid,@sname,@udate)";
            cmd.Connection = con;

            cmd.Parameters.AddWithValue("@uplod_file", fufile.FileName);
            cmd.Parameters.AddWithValue("@sid", Session["sid"]);
            cmd.Parameters.AddWithValue("@sname", Session["sname"].ToString());
            cmd.Parameters.AddWithValue("@udate", DateTime.Now.ToString());

            int n = cmd.ExecuteNonQuery();
            if (n > 0)
            {
                Response.Write("<script>alert('Upload Document Successfully.....'); </script>");
                

               

            }
            else
            {
                Response.Write("<script>alert(Error in Document Successfully.....'); </script>");
                
            }

            con.Close();

        }
        else
        {
            Response.Write("<script>alert(Error Upload file.....'); </script>");

        }

    }
}