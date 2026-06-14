<%@ Page Title="" Language="C#" MasterPageFile="~/Student/StudentMaste.master" AutoEventWireup="true" CodeFile="Upload.aspx.cs" Inherits="Student_Upload" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">

      <form id="form1" runat="server">    
      <div class="row clearfix">
            <div class="col-lg-12 col-md-12 col-sm-12 col-xs-12">
                <div class="card">
                    <div class="header">
                        
                        <table style="width:100%;">
                            <tr>
                                <td style="width: 157px">&nbsp;</td>
                                <td style="width: 178px">&nbsp;</td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                            </tr>
                            <tr>
                                <td style="width: 157px">&nbsp;</td>
                                <td style="width: 178px">&nbsp;</td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                            </tr>
                            <tr>
                                <td style="background-color: #00CC99;" colspan="4">
                                    <asp:Label ID="Label1" runat="server" Font-Bold="True" Font-Size="Large" ForeColor="White" Text="Upload File"></asp:Label>
                                </td>
                            </tr>
                            <tr>
                                <td style="width: 157px">&nbsp;</td>
                                <td style="width: 178px">&nbsp;</td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                            </tr>
                            <tr>
                                <td style="width: 157px">&nbsp;</td>
                                <td style="width: 178px">
                                    <asp:Label ID="Label2" runat="server" Font-Bold="True" Font-Size="Large" ForeColor="Black" Text=" Title Names"></asp:Label>
                                </td>
                                <td>
                                    <asp:TextBox ID="txtFileNames" runat="server" Width="355px"></asp:TextBox>
                                </td>
                                <td>&nbsp;</td>
                            </tr>
                            <tr>
                                <td style="width: 157px">&nbsp;</td>
                                <td style="width: 178px">&nbsp;</td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                            </tr>
                            <tr>
                                <td style="width: 157px">&nbsp;</td>
                                <td style="width: 178px">
                                    <asp:Label ID="Label3" runat="server" Font-Bold="True" Font-Size="Large" ForeColor="Black" Text="Upload File"></asp:Label>
                                </td>
                                <td>
                                    <asp:FileUpload ID="FileUploadWord" runat="server" />
                                </td>
                                <td>&nbsp;</td>
                            </tr>
                            <tr>
                                <td style="width: 157px">&nbsp;</td>
                                <td style="width: 178px">&nbsp;</td>
                                <td>
                                     
                                    &nbsp;</td>
                                <td>&nbsp;</td>
                            </tr>
                            <tr>
                                <td style="width: 157px">&nbsp;</td>
                                <td style="width: 178px">&nbsp;</td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                            </tr>
                            <tr>
                                <td style="width: 157px">&nbsp;</td>
                                <td style="width: 178px">&nbsp;</td>
                                <td>
                                    <asp:Button ID="btnUpload" class="btn btn-raised" runat="server" Text="Upload File" OnClick="btnUpload_Click"  />
                                </td>
                                <td>&nbsp;</td>
                            </tr>

                             <tr>
                                <td style="width: 157px">&nbsp;</td>
                                <td style="width: 178px">&nbsp;</td>
                                <td>
                                    <asp:Label ID="lblMsg" runat="server" Text="-----" Font-Bold="True" 
                Font-Names="Lucida Calligraphy" Font-Size="Medium" ForeColor="#FF3300"></asp:Label>
                                    &nbsp;</td>
                                <td>&nbsp;</td>
                            </tr>

                             <tr>
                                <td style="width: 157px">&nbsp;</td>
                                <td style="width: 178px">&nbsp;</td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                            </tr>
                            <tr>
                                <td style="width: 157px">&nbsp;</td>
                                <td style="width: 178px">&nbsp;</td>
                                <td>
                                    <asp:Button ID="Button2" class="btn btn-raised " runat="server" Text="Count Recognition" OnClick="Button1_Click" />
                                </td>
                                <td>&nbsp;</td>
                            </tr>
                            <tr>
                                <td style="width: 157px">&nbsp;</td>
                                <td style="width: 178px">&nbsp;</td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                            </tr>
                            <tr>
                                <td style="width: 157px">&nbsp;</td>
                                <td style="width: 178px">&nbsp;</td>
                                <td>
                                    <asp:TextBox ID="TextBox1" runat="server"></asp:TextBox>
                                </td>
                                <td>&nbsp;</td>
                            </tr>
                        </table>


                         </div>
                    </div>
                </div>
          </div>
          </form>
</asp:Content>

