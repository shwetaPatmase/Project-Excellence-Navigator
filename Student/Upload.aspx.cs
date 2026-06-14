using System;
using System.Configuration;
using System.Data.SqlClient;
using System.IO;
using System.Runtime.InteropServices;
using System.Text;
using System.Web;
using System.Web.UI;
using Microsoft.Office.Interop.Word;

public partial class Student_Upload : System.Web.UI.Page
{
    SqlConnection con;
    SqlCommand cmd;

    protected void Page_Load(object sender, EventArgs e)
    {
        // Any page load logic goes here
    }

    protected void Button1_Click(object sender, EventArgs e)
    {
        
        Response.Redirect("CountAnalysis.aspx");
    }

    protected int generate_ID()
    {
        try
        {
            con = new SqlConnection(ConfigurationManager.AppSettings["LIS"]);
            cmd = new SqlCommand();
            con.Open();
            cmd.CommandText = "select fid from Files order by fid desc";
            cmd.Connection = con;
            object obj = cmd.ExecuteScalar();
            if (obj == null)
            {
                return 2000;
            }
            else
            {
                int n = Convert.ToInt32(obj);
                n = n + 1;
                return n;
            }
        }
        catch (Exception er)
        {
            // Log the error if needed
            return 0;
        }
        finally
        {
            // Ensure the connection is closed
            if (con != null && con.State == System.Data.ConnectionState.Open)
            {
                con.Close();
            }
        }
    }

    protected void btnUpload_Click(object sender, EventArgs e)
    {
        if (FileUploadWord.HasFile)
        {
            try
            {
                int pid = generate_ID();

                // Handle file name and path
                string fileName = FileUploadWord.FileName;
                string extension = Path.GetExtension(fileName);
                string fname = "P_" + pid + extension;
                string upath = Server.MapPath("../Files");
                string ppath = Path.Combine(upath, fname);

                // Save file
                FileUploadWord.SaveAs(ppath);
                Session["pname"] = fname;

                // Open Word Application and extract content
                Microsoft.Office.Interop.Word.Application wordApp = new Microsoft.Office.Interop.Word.Application();
                Document doc = null;

                try
                {
                    object miss = System.Reflection.Missing.Value;
                    object path = ppath;
                    object readOnly = true;
                    doc = wordApp.Documents.Open(ref path, ref miss, ref readOnly, ref miss, ref miss, ref miss, ref miss, ref miss, ref miss, ref miss, ref miss, ref miss, ref miss, ref miss, ref miss, ref miss);

                    StringBuilder textWord = new StringBuilder();

                    // Extract text from Word document
                    foreach (Paragraph para in doc.Paragraphs)
                    {
                        textWord.AppendLine(para.Range.Text);
                    }

                    // Save extracted text to a TextBox
                    TextBox1.Text = textWord.ToString();

                    // Write content to a text file
                    string path1 = Server.MapPath("~/Files/AllPaper.txt");
                    File.WriteAllText(path1, textWord.ToString().Trim());

                    lblMsg.Text = "Synopsis Data Save Successfully...";
                    lblMsg.Visible = true;
                }
                catch (Exception ex)
                {
                    // Handle errors during file processing
                    lblMsg.Text = "Error: " + ex.Message;
                    lblMsg.Visible = true;
                }
                finally
                {
                    // Ensure to release COM objects
                    if (doc != null)
                    {
                        doc.Close();
                        Marshal.ReleaseComObject(doc);
                    }

                    if (wordApp != null)
                    {
                        wordApp.Quit();
                        Marshal.ReleaseComObject(wordApp);
                    }
                }
            }
            catch (Exception ex)
            {
                lblMsg.Text = "Error: " + ex.Message;
                lblMsg.Visible = true;
            }
        }
        else
        {
            lblMsg.Text = "Please select a file to upload.";
            lblMsg.Visible = true;
        }
    }
}
