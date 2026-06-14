<%@ Page Title="" Language="C#" MasterPageFile="~/Staff/StaffMaster.master" AutoEventWireup="true" CodeFile="SynopsisDone.aspx.cs" Inherits="HOD_ViewStudent" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">

    <form id="form1" runat="server">

  <div class="row clearfix">
            <div class="col-lg-12 col-md-12 col-sm-12 col-xs-12">
                <div class="card">
                    <div class="header" style="height:350px"  >


                               <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" 
                    BackColor="White" BorderColor="#CCCCCC" BorderStyle="None" BorderWidth="1px" 
                    CellPadding="4" DataSourceID="SqlDataDonorData" 
                    ForeColor="Black" GridLines="Horizontal" Width="100%" 
                    onselectedindexchanged="GridView1_SelectedIndexChanged">
                    <Columns>
                        <asp:CommandField ShowSelectButton="True" ButtonType="Button" 
                            SelectText="Download" />
                        <asp:BoundField DataField="fid" HeaderText="File ID" SortExpression="fid" />
                       
                        <asp:BoundField DataField="sname" HeaderText="Student" SortExpression="sname" />
                         <asp:BoundField DataField="email" HeaderText="Email." 
                            SortExpression="email" />
                        <asp:BoundField DataField="fdesc" HeaderText="Desc" SortExpression="fdesc" />
                         
                    </Columns>
                    <FooterStyle BackColor="#CCCC99" ForeColor="Black" />
                    <HeaderStyle BackColor="#333333" Font-Bold="True" ForeColor="White" />
                    <PagerStyle BackColor="White" ForeColor="Black" HorizontalAlign="Right" />
                    <SelectedRowStyle BackColor="#CC3333" Font-Bold="True" ForeColor="White" />
                    <SortedAscendingCellStyle BackColor="#F7F7F7" />
                    <SortedAscendingHeaderStyle BackColor="#4B4B4B" />
                    <SortedDescendingCellStyle BackColor="#E5E5E5" />
                    <SortedDescendingHeaderStyle BackColor="#242121" />
                </asp:GridView>
                <asp:SqlDataSource ID="SqlDataDonorData" runat="server" 
                    ConnectionString="<%$ ConnectionStrings:SynopsisCheckingDBConnectionString %>" 
                    
                    
                    
                    SelectCommand="">
                </asp:SqlDataSource>


                        </div>
                    </div>
                </div>
      </div>


    </form>


</asp:Content>


