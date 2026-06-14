using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Configuration;
using System.Data.SqlClient;
using System.IO;
public partial class Student_Add_Student_group : System.Web.UI.Page
{
    SqlConnection con;
    SqlCommand cmd;
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
           
        }

    }


   





    protected void btnsave_Click(object sender, EventArgs e)
    {
        SqlConnection con = new SqlConnection(ConfigurationManager.AppSettings["LIS"]);
        SqlCommand cmd = new SqlCommand();
        con.Open();

        try
        {
            cmd.Connection = con;

            // Check if the student is already in a group
            cmd.CommandText = "SELECT COUNT(*) FROM GroupMembers WHERE student_id = @student_id";
            cmd.Parameters.AddWithValue("@student_id", ddlstudent.SelectedValue.ToString());
            int studentGroupCount = (int)cmd.ExecuteScalar(); // Get the count of groups the student is in

            if (studentGroupCount > 0)
            {
                Response.Write("<script>alert('Student is already in a group. A student can only join one group.');</script>");
                return;
            }

            // Check if the group already has 4 members
            cmd.CommandText = "SELECT COUNT(*) FROM GroupMembers WHERE g_id = @g_id";
            cmd.Parameters.AddWithValue("@g_id", ddlgroup.SelectedValue.ToString());
            int groupMemberCount = (int)cmd.ExecuteScalar(); // Get the number of members in the group

            if (groupMemberCount >= 4)
            {
                Response.Write("<script>alert('This group already has 4 members. Cannot add more students.');</script>");
                return;
            }

            // Check if the record exists (student already in the group)
            cmd.CommandText = "SELECT COUNT(*) FROM GroupMembers WHERE student_id = @student_id AND g_id = @g_id";
           

            int recordCount = (int)cmd.ExecuteScalar(); // Get the count of records

            // If record exists, delete it
            if (recordCount > 0)
            {
                cmd.CommandText = "DELETE FROM GroupMembers WHERE student_id = @student_id AND g_id = @g_id";
                showdata.SelectCommand = "SELECT sm.sid, sm.sname, pg.Group_name FROM StudentMaster sm " +
                                         "JOIN GroupMembers gm ON sm.sid = gm.student_id " +
                                         "JOIN Project_group pg ON gm.g_id = pg.g_id " +
                                         "WHERE pg.Group_name = @groupName";
                cmd.Parameters.AddWithValue("@groupName", ddlgroup.SelectedItem.ToString());
                cmd.ExecuteNonQuery(); // Execute the delete
            }

            // Insert the new record
            cmd.CommandText = "INSERT INTO GroupMembers(student_id, g_id) VALUES (@student_id, @g_id)";
            int n = cmd.ExecuteNonQuery(); // Execute the insert

            if (n > 0)
            {
                Response.Write("<script>alert('Student Added Successfully.....');</script>");
                showdata.SelectCommand = "SELECT sm.sid, sm.sname, pg.Group_name FROM StudentMaster sm " +
                                         "JOIN GroupMembers gm ON sm.sid = gm.student_id " +
                                         "JOIN Project_group pg ON gm.g_id = pg.g_id " +
                                         "WHERE pg.Group_name = @groupName";
                showdata.SelectParameters.Add("groupName", ddlgroup.SelectedItem.ToString());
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

    protected void ddlgroup_SelectedIndexChanged(object sender, EventArgs e)
    {
        showdata.SelectCommand = "SELECT sm.sid,  sm.sname, pg.Group_name FROM  StudentMaster sm  JOIN GroupMembers gm ON sm.sid = gm.student_id  JOIN   Project_group pg ON gm.g_id = pg.g_id   where  pg.Group_name='" + ddlgroup.SelectedItem.ToString() + "'  ";

    }
}