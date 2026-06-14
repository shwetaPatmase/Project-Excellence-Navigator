<%@ Page Title="" Language="C#" MasterPageFile="~/HOD/HODMaster.master" AutoEventWireup="true" CodeFile="ViewStaff.aspx.cs" Inherits="HOD_ViewStudent" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">

    <form id="form1" runat="server">
    <div class="row clearfix">
        <div class="col-lg-12 col-md-12 col-sm-12 col-xs-12">
            <div class="card">
                <div class="header" style="height:350px">
                    <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" BackColor="White" BorderColor="#DEDFDE" BorderStyle="None" BorderWidth="1px" CellPadding="4" DataSourceID="SqlDataSource1" ForeColor="Black" GridLines="Vertical" Width="100%" DataKeyNames="staff_id">
                        <AlternatingRowStyle BackColor="White" />
                        <Columns>
                            <asp:BoundField DataField="staff_id" HeaderText="Guide ID" SortExpression="staff_id" ReadOnly="True" />
                            <asp:BoundField DataField="name" HeaderText="Guide Name" SortExpression="name" />
                            <asp:BoundField DataField="email" HeaderText="Email ID" SortExpression="email" />
                            <asp:BoundField DataField="mobileno" HeaderText="Mobile No" SortExpression="mobileno" />
                            <asp:BoundField DataField="dept" HeaderText="Dept" SortExpression="dept" />
                            <asp:BoundField DataField="username" HeaderText="User Name" SortExpression="username" />
                            <asp:BoundField DataField="Status" HeaderText="Status" SortExpression="Status" />
                            
                            
                            <asp:TemplateField>
                                <ItemTemplate>
                                    <asp:Button ID="btnToggleStatus" runat="server" Text="Toggle Status" CommandName="ToggleStatus" CommandArgument='<%# Eval("staff_id") %>' OnClick="ToggleStatus_Click" />
                                </ItemTemplate>
                            </asp:TemplateField>
                        </Columns>
                        <FooterStyle BackColor="#CCCC99" />
                        <HeaderStyle BackColor="#6B696B" Font-Bold="True" ForeColor="White" />
                        <PagerStyle BackColor="#F7F7DE" ForeColor="Black" HorizontalAlign="Right" />
                        <RowStyle BackColor="#F7F7DE" />
                        <SelectedRowStyle BackColor="#CE5D5A" Font-Bold="True" ForeColor="White" />
                        <SortedAscendingCellStyle BackColor="#FBFBF2" />
                        <SortedAscendingHeaderStyle BackColor="#848384" />
                        <SortedDescendingCellStyle BackColor="#EAEAD3" />
                        <SortedDescendingHeaderStyle BackColor="#575357" />
                    </asp:GridView>

                    <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:SynopsisCheckingDBConnectionString %>" SelectCommand="SELECT [staff_id], [name], [email], [mobileno], [dept], [username], Status FROM [StaffMaster]" DeleteCommand="DELETE FROM [StaffMaster] WHERE [staff_id] = @staff_id" InsertCommand="INSERT INTO [StaffMaster] ([staff_id], [name], [email], [mobileno], [dept], [username]) VALUES (@staff_id, @name, @email, @mobileno, @dept, @username)" UpdateCommand="UPDATE [StaffMaster] SET [name] = @name, [email] = @email, [mobileno] = @mobileno, [dept] = @dept, [username] = @username, [Status] = @Status WHERE [staff_id] = @staff_id">
                        <DeleteParameters>
                            <asp:Parameter Name="staff_id" Type="Int32" />
                        </DeleteParameters>
                        <InsertParameters>
                            <asp:Parameter Name="staff_id" Type="Int32" />
                            <asp:Parameter Name="name" Type="String" />
                            <asp:Parameter Name="email" Type="String" />
                            <asp:Parameter Name="mobileno" Type="String" />
                            <asp:Parameter Name="dept" Type="String" />
                            <asp:Parameter Name="username" Type="String" />
                        </InsertParameters>
                        <UpdateParameters>
                            <asp:Parameter Name="name" Type="String" />
                            <asp:Parameter Name="email" Type="String" />
                            <asp:Parameter Name="mobileno" Type="String" />
                            <asp:Parameter Name="dept" Type="String" />
                            <asp:Parameter Name="username" Type="String" />
                            <asp:Parameter Name="Status" Type="String" />
                            <asp:Parameter Name="staff_id" Type="Int32" />
                        </UpdateParameters>
                    </asp:SqlDataSource>
                </div>
            </div>
        </div>
    </div>
</form>



</asp:Content>


