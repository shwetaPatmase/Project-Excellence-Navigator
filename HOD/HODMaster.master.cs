using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Configuration;
public partial class Admin_AdminMasterPage : System.Web.UI.MasterPage
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            if (Session["admin"].ToString() == null)
            {
              
           
            Response.Write("<script>alert('Session LogOut!');</script>");
                Response.Write("<script>window.location.href='../Default.aspx';</script>");
            }
        }

    }
}
