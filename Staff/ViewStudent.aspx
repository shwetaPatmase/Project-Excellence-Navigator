<%@ Page Title="" Language="C#" MasterPageFile="~/Staff/StaffMaster.master" AutoEventWireup="true" CodeFile="ViewStudent.aspx.cs" Inherits="HOD_ViewStudent" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">

    <form id="form1" runat="server">

  <div class="row clearfix">
            <div class="col-lg-12 col-md-12 col-sm-12 col-xs-12">
                <div class="card">
                    <div class="header" style="height:350px"  >


                        <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" BackColor="White" BorderColor="#DEDFDE" BorderStyle="None" BorderWidth="1px" CellPadding="4" DataSourceID="SqlDataSource1" ForeColor="Black" GridLines="Vertical" Width="100%">
                            <AlternatingRowStyle BackColor="White" />
                            <Columns>
                                <asp:BoundField DataField="sname" HeaderText="Student Name" SortExpression="sname" />
                                <asp:BoundField DataField="email" HeaderText="Email ID" SortExpression="email" />
                                <asp:BoundField DataField="year" HeaderText="Year" SortExpression="year" />
                                <asp:BoundField DataField="collegeid" HeaderText="College ID" SortExpression="collegeid" />
                                <asp:BoundField DataField="username" HeaderText="User Name" SortExpression="username" />
                                <asp:BoundField DataField="sem" HeaderText="Sem" SortExpression="sem" />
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



                        <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:SynopsisCheckingDBConnectionString %>" SelectCommand="SELECT [sname], [email], [year], [collegeid], [username], [sem] FROM [StudentMaster]"></asp:SqlDataSource>



                        </div>
                    </div>
                </div>
      </div>


    </form>


</asp:Content>


