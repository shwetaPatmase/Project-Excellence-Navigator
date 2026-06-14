<%@ Page Title="" Language="C#" MasterPageFile="~/Staff/StaffMaster.master" AutoEventWireup="true" CodeFile="PersonalProfile.aspx.cs" Inherits="Student_PersonalProfile" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
      <form id="form1" runat="server">    
      <div class="row clearfix">
            <div class="col-lg-12 col-md-12 col-sm-12 col-xs-12">
                <div class="card">
                    <div class="header">
                        
   <asp:DetailsView ID="DetailsView1" runat="server" Height="50px" Width="100%" AutoGenerateRows="False" BackColor="Black" BorderColor="#DEDFDE" BorderWidth="1px" CellPadding="4" DataKeyNames="staff_id" DataSourceID="SqlDataSource1" Font-Size="Medium" ForeColor="Black" GridLines="Vertical" BorderStyle="None" OnPageIndexChanging="DetailsView1_PageIndexChanging">
                        <AlternatingRowStyle BackColor="White" />
                        <EditRowStyle BackColor="#CE5D5A" ForeColor="Black" Font-Bold="True" />
                        <Fields>
                            <asp:BoundField DataField="staff_id" HeaderText="Guide id" SortExpression="staff_id" InsertVisible="False" ReadOnly="True" />
                            <asp:BoundField DataField="name" HeaderText="name" SortExpression="name" />
                            <asp:BoundField DataField="email" HeaderText="email" SortExpression="email" />
                           
                            <asp:BoundField DataField="mobileno" HeaderText="mobileno" SortExpression="mobileno" />
                            <asp:BoundField DataField="dept" HeaderText="dept" SortExpression="dept" />
                            <asp:BoundField DataField="username" HeaderText="username" SortExpression="username" />
                            <asp:BoundField DataField="pwd" HeaderText="pwd" SortExpression="pwd" />
                        </Fields>
                        <FooterStyle BackColor="#CCCC99" />
                        <HeaderStyle BackColor="#6B696B" Font-Bold="True" ForeColor="White" />
                        <PagerStyle BackColor="#F7F7DE" ForeColor="Black" HorizontalAlign="Right" />
                        <RowStyle BackColor="#F7F7DE" />
                    </asp:DetailsView>
                    <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:SynopsisCheckingDBConnectionString %>" SelectCommand="">
                      
                    </asp:SqlDataSource>
                  


                        </div>
                    </div>
                </div>
          </div>
         </form>
</asp:Content>

