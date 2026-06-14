<%@ Page Title="" Language="C#" MasterPageFile="~/Staff/StaffMaster.master" AutoEventWireup="true" CodeFile="View_Document.aspx.cs" Inherits="Staff_View_Document" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css" />

  <asp:Repeater ID="rptDocuments" runat="server" DataSourceID="SqlDataDonorData" >
    <HeaderTemplate>
        <table class="table table-striped table-bordered">
            <thead>
                <tr>
                    <th>SID</th>
                    <th>Name</th>
                    <th>Update Date</th>
                    <th>Group Name</th>
                    <th>Uploaded File</th>
                </tr>
            </thead>
            <tbody>
    </HeaderTemplate>
    <ItemTemplate>
        <tr>
            <td><%# Eval("sid") %></td>
            <td><%# Eval("sname") %></td>
            <td><%# Eval("udate", "{0:MM/dd/yyyy}") %></td>
            <td><%# Eval("Group_name") %></td>
            <td><a href="../Student/file/<%# Eval("uplod_file") %>" target="_blank" class="btn btn-info btn-sm">View File</a>
            </td>
        </tr>
    </ItemTemplate>
    <FooterTemplate>
            </tbody>
        </table>
    </FooterTemplate>
</asp:Repeater>
    <asp:SqlDataSource ID="SqlDataDonorData" runat="server" 
                    ConnectionString="<%$ ConnectionStrings:SynopsisCheckingDBConnectionString %>" 
                    
                    
                    
                    SelectCommand="">
                </asp:SqlDataSource>
    <!-- Bootstrap JS (optional for more functionality) -->
<script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
<script src="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/js/bootstrap.bundle.min.js"></script>

</asp:Content>

