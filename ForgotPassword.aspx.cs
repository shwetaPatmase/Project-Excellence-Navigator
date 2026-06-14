using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Net;
using System.Net.Mail;
using System.Configuration;
using System.Text;
public partial class ForgotPassword : System.Web.UI.Page
{
    private string username;
    private string email;
    protected void Page_Load(object sender, EventArgs e)
    {

    }


    protected void btnSubmit_Click(object sender, EventArgs e)
    {
        username = txtUsername.Text.Trim();
        email = txtEmail.Text.Trim();
        hfuser.Value= txtUsername.Text.Trim();
        hfemail.Value = txtEmail.Text.Trim();

        SqlConnection con = new SqlConnection(ConfigurationManager.AppSettings["LIS"]);
        SqlCommand cmd = new SqlCommand("SELECT * FROM StudentMaster WHERE username = @Username AND email = @Email", con);
        cmd.Parameters.AddWithValue("@Username", username);
        cmd.Parameters.AddWithValue("@Email", email);

        try
        {
            con.Open();
            SqlDataReader dr = cmd.ExecuteReader();

            if (dr.Read())
            {
                // Close the reader and show the password reset form
                dr.Close();
                pnlEnterDetails.Visible = false; // Hide the initial form
                pnlResetPassword.Visible = true; // Show the reset password form
            }
            else
            {
                Response.Write("<script>alert('Username and email do not match.');</script>");
            }
        }
        catch (Exception ex)
        {
            Response.Write("<script>alert('An error occurred: " + ex.Message + "');</script>");
        }
        finally
        {
            con.Close();
        }
    }

    // Second step: Update the password
    protected void btnUpdatePassword_Click(object sender, EventArgs e)
    {
        string newPassword = txtNewPassword.Text.Trim();

        // Update the password in the database
        SqlConnection con = new SqlConnection(ConfigurationManager.AppSettings["LIS"]);
        SqlCommand updateCmd = new SqlCommand("UPDATE StudentMaster SET pwd = @Password WHERE   username = @Username AND email = @Email", con);
        updateCmd.Parameters.AddWithValue("@Password", newPassword);
        updateCmd.Parameters.AddWithValue("@Username", hfuser.Value);
        updateCmd.Parameters.AddWithValue("@Email", hfemail.Value);

        try
        {
            con.Open();
            int rowsAffected = updateCmd.ExecuteNonQuery();

            if (rowsAffected > 0)
            {
                Response.Write("<script>alert('Your password has been successfully updated.');</script>");
                pnlEnterDetails.Visible = true; // Hide the initial form
                pnlResetPassword.Visible = false; // Show the reset password form
                // Optionally, you can redirect to the login page after successful update.
                Response.Redirect("StudentLogin.aspx"); 
            }
            else
            {
                Response.Write("<script>alert('Error updating password. Please try again later.');</script>");
            }
        }
        catch (Exception ex)
        {
            Response.Write("<script>alert('An error occurred: " + ex.Message + "');</script>");
        }
        finally
        {
            con.Close();
        }
    }


}