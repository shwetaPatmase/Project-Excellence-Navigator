using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class Student_View_Schedule : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        SqlDataSource1.SelectCommand = @"SELECT  sm.[name], s.[schedule_heading],s.[schedule_date],pg.[Group_name] FROM [StaffMaster] sm JOIN   [schedule] s ON sm.[staff_id] = s.[staff_id] JOIN [GroupMembers] gm ON s.[g_id] = gm.[g_id]  JOIN  [Project_group] pg ON gm.[g_id] = pg.[g_id]  group by  sm.[name], s.[schedule_heading],s.[schedule_date],pg.[Group_name]   ";
    }
}