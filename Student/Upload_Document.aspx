<%@ Page Title="" Language="C#" MasterPageFile="~/Student/StudentMaste.master" AutoEventWireup="true" CodeFile="Upload_Document.aspx.cs" Inherits="Student_Upload_Document" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
     <link href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css" rel="stylesheet" />
    <style>
        body {
            font-family: Arial, sans-serif;
            padding-top: 50px;
        }
        .container {
            max-width: 500px;
            margin: 0 auto;
        }
        .form-group {
            margin-bottom: 1.5rem;
        }
        .message {
            margin-top: 20px;
        }
    </style>

     <div class="container">
        <h2 class="text-center">Upload Document</h2>
       <form runat="server">
            <div class="form-group">
                <!-- Dropdown to choose document type -->
                <label for="ddldocument">Select Document Type:</label>
                <asp:DropDownList ID="ddldocument" runat="server" CssClass="form-control">
                    <asp:ListItem >Select</asp:ListItem>
                    <asp:ListItem Value="PPt">PPt</asp:ListItem>
                    <asp:ListItem Value="certificate">certificate</asp:ListItem>
                    <asp:ListItem Value="Sinopsis">Sinopsis</asp:ListItem>
                    <asp:ListItem Value="Report">Report</asp:ListItem>
                </asp:DropDownList>
            </div>

            <div class="form-group">
                <!-- File Upload control -->
                <label for="fufile" style="color:black" >Choose a document to upload:</label>
                <asp:FileUpload ID="fufile" runat="server" CssClass="form-control" />
            </div>

            <div class="form-group">
                <!-- Upload Button -->
                <asp:Button ID="btnUpload" runat="server" Text="Upload"  OnClick="btnUpload_Click"  ForeColor="White" CssClass="btn btn-primary btn-block" />
            </div>

            <!-- Result message -->
            <div class="message">
                <asp:Label ID="lblMessage" runat="server" CssClass="text-center"></asp:Label>
            </div>
        </form>
    </div>
     <script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.5.2/dist/umd/popper.min.js"></script>
    <script src="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/js/bootstrap.min.js"></script>
</asp:Content>

