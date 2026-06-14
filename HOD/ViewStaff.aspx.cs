using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class HOD_ViewStudent : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {

    }



    protected void ToggleStatus_Click(object sender, EventArgs e)
    {
        Button btnToggleStatus = (Button)sender;
        string staffId = btnToggleStatus.CommandArgument;

        // Get the current status from the GridView row
        GridViewRow row = (GridViewRow)btnToggleStatus.NamingContainer;
        string currentStatus = row.Cells[6].Text;  // Status is the 7th column, index 6

        // Toggle the status value
        string newStatus = currentStatus == "Active" ? "Deactive" : "Active";

        // Update the status in the database
        SqlDataSource1.UpdateCommand = "UPDATE [StaffMaster] SET [Status] = @Status WHERE [staff_id] = @staff_id";
        SqlDataSource1.UpdateParameters.Clear();
        SqlDataSource1.UpdateParameters.Add("Status", newStatus);
        SqlDataSource1.UpdateParameters.Add("staff_id", staffId);

        // Execute the update
        SqlDataSource1.Update();

        // Rebind the GridView to reflect the change
        GridView1.DataBind();
    }

}