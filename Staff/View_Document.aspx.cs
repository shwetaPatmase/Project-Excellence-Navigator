using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class Staff_View_Document : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        SqlDataDonorData.SelectCommand = @"SELECT   u.sid,   u.sname,  u.udate,   pg.Group_name,u.uplod_file
FROM[Upload_document] u JOIN[GroupMembers] gm ON u.sid = gm.student_id JOIN[Project_group] pg ON gm.g_id = pg.g_id where  pg.staff_id=" + Session["staff_id"] +"";
    }
}