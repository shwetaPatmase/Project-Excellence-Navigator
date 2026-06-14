<%@ Page Title="" Language="C#" MasterPageFile="~/Student/StudentMaste.master" AutoEventWireup="true" CodeFile="PersonalProfile.aspx.cs" Inherits="Student_PersonalProfile" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
      <form id="form1" runat="server">    
      <div class="row clearfix">
            <div class="col-lg-12 col-md-12 col-sm-12 col-xs-12">
                <div class="card">
                    <div class="header">
                        
   <asp:DetailsView ID="DetailsView1" runat="server" Height="50px" Width="100%" AutoGenerateRows="False" BackColor="Black" BorderColor="#DEDFDE" BorderWidth="1px" CellPadding="4" DataKeyNames="sid" DataSourceID="SqlDataSource1" Font-Size="Medium" ForeColor="Black" GridLines="Vertical" BorderStyle="None"  >
                        <AlternatingRowStyle BackColor="White" />
                        <EditRowStyle BackColor="#CE5D5A" ForeColor="Black" Font-Bold="True" />
                        <Fields>
                            <asp:BoundField DataField="sid" HeaderText="SID" SortExpression="sid" InsertVisible="False" ReadOnly="True" />
                            <asp:BoundField DataField="sname" HeaderText="Student" SortExpression="sname" />
                            <asp:BoundField DataField="email" HeaderText="Email" SortExpression="email" />
                           
                            <asp:BoundField DataField="year" HeaderText="Year" SortExpression="year" />
                            <asp:BoundField DataField="branch" HeaderText="Branch" SortExpression="branch" />
                            <asp:BoundField DataField="username" HeaderText="USer Name" SortExpression="username" />
                            <asp:BoundField DataField="pwd" HeaderText="Password" SortExpression="pwd" />
                            <asp:CommandField ButtonType="Button" ShowEditButton="True" />
                        </Fields>
                        <FooterStyle BackColor="#CCCC99" />
                        <HeaderStyle BackColor="#6B696B" Font-Bold="True" ForeColor="White" />
                        <PagerStyle BackColor="#F7F7DE" ForeColor="Black" HorizontalAlign="Right" />
                        <RowStyle BackColor="#F7F7DE" />
                    </asp:DetailsView>
                    <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:SynopsisCheckingDBConnectionString %>" SelectCommand="SELECT [sid], [sname], [email], [year], [sem], [branch], [username], [pwd] FROM [StudentMaster] WHERE ([sid] = @sid)" DeleteCommand="DELETE FROM [StudentMaster] WHERE [sid] = @sid" InsertCommand="INSERT INTO [StudentMaster] ([sname], [email], [year], [sem], [branch], [username], [pwd]) VALUES (@sname, @email, @year, @sem, @category, @username, @pwd)" UpdateCommand="UPDATE [StudentMaster] SET [sname] = @sname, [email] = @email, [year] = @year, [sem] = @sem, [branch] = @branch, [username] = @username, [pwd] = @pwd WHERE [sid] = @sid">
                        <DeleteParameters>
                            <asp:Parameter Name="sid" Type="Int32" />
                        </DeleteParameters>
                        <InsertParameters>
                            <asp:Parameter Name="sname" Type="String" />
                            <asp:Parameter Name="email" Type="String" />
                            <asp:Parameter Name="year" Type="String" />
                            <asp:Parameter Name="sem" Type="String" />
                                 <asp:Parameter Name="branch" Type="String" />
                            <asp:Parameter Name="username" Type="String" />
                            <asp:Parameter Name="pwd" Type="String" />
                        </InsertParameters>
                        <SelectParameters>
                            <asp:SessionParameter Name="sid" SessionField="sid" Type="Int32" />
                        </SelectParameters>
                        <UpdateParameters>
                            <asp:Parameter Name="sname" Type="String" />
                            <asp:Parameter Name="email" Type="String" />
                            <asp:Parameter Name="year" Type="String" />
                            <asp:Parameter Name="sem" Type="String" />
                                <asp:Parameter Name="branch" Type="String" />
                            <asp:Parameter Name="username" Type="String" />
                            <asp:Parameter Name="pwd" Type="String" />
                            <asp:Parameter Name="sid" Type="Int32" />
                        </UpdateParameters>
                    </asp:SqlDataSource>
                    <asp:SqlDataSource ID="SqlDataSource2" runat="server" ConnectionString="<%$ ConnectionStrings:SynopsisCheckingDBConnectionString %>" SelectCommand="SELECT * FROM [StudentMaster]">
                    </asp:SqlDataSource>


                        </div>
                    </div>
                </div>
          </div>
         </form>
</asp:Content>

