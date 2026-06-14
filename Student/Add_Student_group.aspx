<%@ Page Title="" Language="C#" MasterPageFile="~/Student/StudentMaste.master" AutoEventWireup="true" CodeFile="Add_Student_group.aspx.cs" Inherits="Student_Add_Student_group" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">

    <style  type="text/css" >
        .form-control1 {
    width: 100%;              /* Full width */
    padding: 10px;           /* Padding for inner spacing */
    border: 1px solid #ccc;  /* Light gray border */
    border-radius: 4px;      /* Rounded corners */
    font-size: 16px;         /* Font size */
    color: #333;             /* Text color */
    background-color: #fff;  /* White background */
    transition: border-color 0.3s ease; /* Transition for border color on focus */
}

.form-control1:focus {
    border-color: #007bff;   /* Change border color on focus */
    outline: none;           /* Remove default outline */
    box-shadow: 0 0 5px rgba(0, 123, 255, 0.5); /* Add a shadow on focus */
}

    </style>
    <style>
        body {
            background-color: #e9ecef;
            font-family: 'Arial', sans-serif;
        }
        .container {
            background: #ffffff;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 0 20px rgba(0, 0, 0, 0.1);
            margin-top: 50px;
        }
        h2 {
            margin-bottom: 30px;
            color: #343a40;
        }
        .form-group {
            margin-bottom: 20px;
        }
        .form-control {
            border-radius: 5px;
            border: 1px solid #ced4da;
        }
        .form-control:focus {
            border-color: #80bdff;
            box-shadow: 0 0 0 0.2rem rgba(0, 123, 255, 0.25);
        }
        .btn-primary {
            background-color: #007bff;
            border: none;
            transition: background-color 0.3s ease;
        }
        .btn-primary:hover {
            background-color: #0056b3;
        }
        .error-message {
            color: red;
            font-size: 0.875rem;
        }
        .form-label {
            font-weight: bold;
        }
        @media (max-width: 576px) {
            .container {
                margin: 10px;
            }
        }
    </style>

       <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.7.1/jquery.min.js"></script>
<script type="text/javascript">
    $(document).ready(function () {
        $("#<%= txtName.ClientID %>").on("keyup", function () {
        var value = $(this).val().toLowerCase();
        $("#repeaterTable tbody tr").filter(function () {
            $(this).toggle($(this).text().toLowerCase().indexOf(value) > -1);
        });
    });
});
</script>

      <form id="form1" runat="server">    
      <div class="row clearfix">
            <div class="col-lg-12 col-md-12 col-sm-12 col-xs-12">
                <div class="card">
                    <div class="header">


                         <div class="card-body">
                            <div class="title">
                                <h3>Crate Group</h3>
                                <p></p>
                            </div>
                            <div class="input-head">
                                <div class="row">
                                    <div class="col-lg-4 ">
    <div class="form-control1">
        <asp:Label ID="Label1" runat="server" Text=" Group Name "></asp:Label>
        <asp:DropDownList ID="ddlgroup" runat="server" class="form-control1" DataSourceID="SqlDataSource2" 
                          DataTextField="Group_name" DataValueField="g_id" 
                          OnSelectedIndexChanged="ddlgroup_SelectedIndexChanged"  AutoPostBack="true"
                          AppendDataBoundItems="true">
            <asp:ListItem Text="Select Group" Value="" />
        </asp:DropDownList>

        <asp:SqlDataSource ID="SqlDataSource2" runat="server" 
                           ConnectionString="<%$ ConnectionStrings:SynopsisCheckingDBConnectionString %>" 
                           SelectCommand="SELECT [g_id], [Group_name] FROM [Project_group]">
        </asp:SqlDataSource>
    </div>
</div>

                                     <div class="col-lg-4 ">

                                          <div class="form-control1">
                                            <asp:Label ID="Label2" runat="server" Text="Select Student "></asp:Label>
                                            <asp:DropDownList ID="ddlstudent" runat="server"  class="form-control1" DataSourceID="SqlDataSource1" DataTextField="sname" DataValueField="sid" >

                                            </asp:DropDownList>
                                            
                                              <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:SynopsisCheckingDBConnectionString %>" SelectCommand="SELECT [sid], [sname] FROM [StudentMaster]"></asp:SqlDataSource>
                                            
                                        </div>


                                     </div>
                                    <div class="col-lg-4 col-12">
                                        <div class="form-control1">
                                            <asp:Button ID="btnsave" runat="server" ForeColor="White"  CssClass="btn btn-danger" Text="Add"  OnClick="btnsave_Click" />
                                        </div>




                                        </div>
                                    </div>
                                </div>
                             </div>
                        





                        </div>
                    </div>


                <div class="card">
                    <div class="header">


                         <div class="container">
    <h2 class="mt-4">Group List</h2>
    <div class="row">
        <div class="col-lg-4">
            <div class="form-group">
                
                <asp:TextBox ID="txtName" runat="server" class="form-control" placeholder="Search..."></asp:TextBox>
                
            </div>
        </div>
    </div>
    
    <div class="row">
        <table id="repeaterTable" class="table">
            <thead>
                <tr >
                    <th>S Id</th>
                    <th>Student Name</th>
                    <th>Group Name</th>
                   
                </tr>
            </thead>
            <tbody>
                <asp:Repeater ID="Repeater1" runat="server" DataSourceID="showdata"    >
                  <ItemTemplate>
<tr>

        <td><%# Eval("sid") %></td>
        <td><%# Eval("sname") %></td>
        <td><%# Eval("Group_name") %></td>
       
        
    </tr>
</ItemTemplate>

                </asp:Repeater>

                 <asp:SqlDataSource ID="showdata" runat="server" ConnectionString="<%$ ConnectionStrings:SynopsisCheckingDBConnectionString %>" SelectCommand=" "></asp:SqlDataSource>
            
            </tbody>
        </table>
    </div>
</div>


                        </div>
                    </div>
                




                </div>
          </div>
          </form>




</asp:Content>

