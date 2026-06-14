<%@ Page Title="" Language="C#" MasterPageFile="~/Student/StudentMaste.master" AutoEventWireup="true" CodeFile="CountAnalysis.aspx.cs" Inherits="Student_Upload" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">

      <form id="form1" runat="server">    
      <div class="row clearfix">
            <div class="col-lg-12 col-md-12 col-sm-12 col-xs-12">
                <div class="card">
                    <div class="header">
                        
                        <table style="width:100%;">
                            <tr>
                                <td style="width: 157px">&nbsp;</td>
                                <td style="width: 220px">&nbsp;</td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                            </tr>
                            <tr>
                                <td style="width: 157px">&nbsp;</td>
                                <td style="width: 220px">&nbsp;</td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                            </tr>
                            <tr>
                                <td style="background-color: #00CC99;" colspan="4">
                                    <asp:Label ID="Label1" runat="server" Font-Bold="True" Font-Size="Large" ForeColor="White" Text="Count Analysis"></asp:Label>
                                </td>
                            </tr>
                            <tr>
                                <td style="width: 157px">&nbsp;</td>
                                <td style="width: 220px">&nbsp;</td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                            </tr>
                            <tr>
                                <td style="width: 157px">&nbsp;</td>
                                <td style="width: 220px">
                                    <asp:Label ID="Label2" runat="server" Font-Bold="True" Font-Size="Large" ForeColor="Black" Text="Plagiarismis Count"></asp:Label>
                                </td>
                                <td>

                                    <asp:Label ID="lblCount" runat="server" Text="-----" Font-Bold="True" 
                Font-Names="Lucida Calligraphy" Font-Size="Medium" ForeColor="#FF3300"></asp:Label>
                    <asp:Label ID="lblCount0" runat="server" Font-Bold="True" 
                        Font-Names="Lucida Bright" Font-Size="14pt" ForeColor="Red" Text="%"></asp:Label>
                                    &nbsp;</td>
                                <td>&nbsp;</td>
                            </tr>
                            <tr>
                                <td style="width: 157px">&nbsp;</td>
                                <td style="width: 220px">&nbsp;</td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                            </tr>
                            <tr>
                                <td style="width: 157px">&nbsp;</td>
                                <td style="width: 220px">
                                    <asp:Label ID="Label3" runat="server" Font-Bold="True" Font-Size="Large" ForeColor="Black" Text="Status"></asp:Label>
                                </td>
                                <td>

                                    <asp:Label ID="lblStatus" runat="server" Text="-----" Font-Bold="True" 
                Font-Names="Lucida Calligraphy" Font-Size="Medium" ForeColor="#FF3300"></asp:Label>
                                    &nbsp;</td>
                                <td>&nbsp;</td>
                            </tr>
                            <tr>
                                <td style="width: 157px">&nbsp;</td>
                                <td style="width: 220px">
                                    &nbsp;</td>
                                <td>

                                    &nbsp;</td>
                                <td>&nbsp;</td>
                            </tr>
                            <tr>
                                <td style="width: 157px">&nbsp;</td>
                                <td style="width: 220px">
                                    <asp:Label ID="Label4" runat="server" Font-Bold="True" Font-Size="Large" ForeColor="Black" Text="Doc Description"></asp:Label>
                                </td>
                                <td>

                                    <asp:TextBox ID="txtDesc" runat="server" Font-Size="Medium" Height="32px" TextMode="MultiLine" Width="283px"></asp:TextBox>
                                    <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ControlToValidate="txtDesc" ErrorMessage="*" Font-Bold="True" Font-Size="16pt" ForeColor="Red"></asp:RequiredFieldValidator>
                                </td>
                                <td>&nbsp;</td>
                            </tr>
                            <tr>
                                <td style="width: 157px">&nbsp;</td>
                                <td style="width: 220px">&nbsp;</td>
                                <td>
                                     
                                    &nbsp;</td>
                                <td>&nbsp;</td>
                            </tr>
                             <tr>
                                <td style="width: 157px">&nbsp;</td>
                                <td style="width: 220px">
                                    <asp:Label ID="Label5" runat="server" Font-Bold="True" Font-Size="Large" ForeColor="Black" Text="Data Copied"></asp:Label>
                                </td>
                                <td>

                                    <asp:TextBox ID="txtDataopy" runat="server" Font-Size="Medium" Height="130px" TextMode="MultiLine" Width="370px" ForeColor="Red"></asp:TextBox>
                                  
                                </td>
                                <td>&nbsp;</td>
                            </tr>
                              <tr>
                                <td style="width: 157px">&nbsp;</td>
                                <td style="width: 220px">&nbsp;</td>
                                <td>
                                     
                                    &nbsp;</td>
                                <td>&nbsp;</td>
                            </tr>
                         
                             <tr>
                                <td style="width: 157px">&nbsp;</td>
                                <td style="width: 220px">
                                    &nbsp;</td>
                                <td>

                                    &nbsp;</td>
                                <td>&nbsp;</td>
                            </tr>
                             <tr>
                                <td style="width: 157px">&nbsp;</td>
                                <td style="width: 220px">
                                    &nbsp;</td>
                                <td>

                                    &nbsp;</td>
                                <td>&nbsp;</td>
                            </tr>
                            <tr>
                                <td style="width: 157px">&nbsp;</td>
                                <td style="width: 220px">
                                    <asp:Label ID="Label6" runat="server" Font-Bold="True" Font-Size="Large" ForeColor="Black" Text="Select Guide"></asp:Label>
                                </td>
                                <td>
                                    <asp:DropDownList ID="ddlStaff" runat="server" Height="33px" Width="204px">
                                        <asp:ListItem>Select</asp:ListItem>
                                        <asp:ListItem>Sagar</asp:ListItem>
                                    </asp:DropDownList>
                                </td>
                                <td>&nbsp;</td>
                            </tr>
                            <tr>
                                <td style="width: 157px">&nbsp;</td>
                                <td style="width: 220px">&nbsp;</td>
                                <td>
                                    <asp:Button ID="btnUpload" class="btn btn-raised g-bg-cyan waves-effect" runat="server" Text="Save File" OnClick="btnUpload_Click"  />
                                </td>
                                <td>&nbsp;</td>
                            </tr>

                             <tr>
                                <td style="width: 157px">&nbsp;</td>
                                <td style="width: 220px">&nbsp;</td>
                                <td>
                                    <asp:Label ID="lblMsg" runat="server" Text="-----" Font-Bold="True" 
                Font-Names="Lucida Calligraphy" Font-Size="Medium" ForeColor="#FF3300"></asp:Label>
                                    &nbsp;</td>
                                <td>&nbsp;</td>
                            </tr>

                             <tr>
                                <td style="width: 157px">&nbsp;</td>
                                <td style="width: 220px">&nbsp;</td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                            </tr>
                            <tr>
                                <td style="width: 157px">&nbsp;</td>
                                <td style="width: 220px">&nbsp;</td>
                                <td>
                                    
                                </td>
                                <td>&nbsp;</td>
                            </tr>
                            <tr>
                                <td style="width: 157px">&nbsp;</td>
                                <td style="width: 220px">&nbsp;</td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                            </tr>
                            <tr>
                                <td style="width: 157px">&nbsp;</td>
                                <td style="width: 220px">&nbsp;</td>
                                <td>
                                    &nbsp;</td>
                                <td>&nbsp;</td>
                            </tr>
                        </table>


                         </div>
                    </div>
                </div>
          </div>
          </form>
</asp:Content>

