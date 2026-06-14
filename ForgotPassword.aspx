<%@ Page Language="C#" AutoEventWireup="true" CodeFile="ForgotPassword.aspx.cs" Inherits="ForgotPassword" %>

<!DOCTYPE html>
<html>


<head>
<meta charset="UTF-8">
<meta http-equiv="X-UA-Compatible" content="IE=Edge">
<meta content="width=device-width, initial-scale=1, maximum-scale=1, user-scalable=no" name="viewport">
<title>Student</title>
<!-- Favicon-->
<link href="https://fonts.googleapis.com/icon?family=Material+Icons" rel="stylesheet" type="text/css">
<link rel="icon" href="favicon.ico" type="image/x-icon">
<!-- Custom Css -->
<link href="assets/css/main.css" rel="stylesheet">
<link href="assets/css/login.css" rel="stylesheet">


<link href="assets/css/themes/all-themes.css" rel="stylesheet" />
</head>

<body class="login-page authentication">
    <form id="form1" runat="server">
        <div class="container">
            <div class="row justify-content-center">
                <div class="col-md-12">
                    <div class="card mt-5">
                        <div class="card-header text-center">
                            <h3>Forgot Password</h3>
                        </div>
                        <div class="card-body">
                            <asp:HiddenField ID="hfuser" runat="server" />
                              <asp:HiddenField ID="hfemail" runat="server" />
                            <asp:Panel ID="pnlEnterDetails" runat="server">
                                <p class="text-center">Enter your username and email to reset your password.</p>
                                <div class="input-group mb-3">
                                    <span class="input-group-addon"><i class="zmdi zmdi-account"></i></span>
                                    <div class="form-line">
                                        <asp:TextBox ID="txtUsername" runat="server" class="form-control" placeholder="Enter your username" Required="True"></asp:TextBox>
                                    </div>
                                </div>
                                <div class="input-group mb-3">
                                    <span class="input-group-addon"><i class="zmdi zmdi-email"></i></span>
                                    <div class="form-line">
                                        <asp:TextBox ID="txtEmail" runat="server" class="form-control" placeholder="Enter your email address" Required="True"></asp:TextBox>
                                    </div>
                                </div>
                                <div class="text-center">
                                    <asp:Button ID="btnSubmit" runat="server" Text="Check Details" CssClass="btn btn-primary" OnClick="btnSubmit_Click" />
                                </div>
                            </asp:Panel>

                            <asp:Panel ID="pnlResetPassword" runat="server" Visible="false">
                                <p class="text-center">Enter your new password.</p>
                                <div class="input-group mb-3">
                                    <span class="input-group-addon"><i class="zmdi zmdi-lock"></i></span>
                                    <div class="form-line">
                                        <asp:TextBox ID="txtNewPassword" runat="server" class="form-control" placeholder="Enter your new password" Required="True" TextMode="Password"></asp:TextBox>
                                    </div>
                                </div>
                                <div class="text-center">
                                    <asp:Button ID="btnUpdatePassword" runat="server" Text="Update Password" CssClass="btn btn-success" OnClick="btnUpdatePassword_Click" />
                                </div>
                            </asp:Panel>

                            <div class="text-center mt-3">
                                <a href="StudentLogin.aspx" class="btn btn-link">Back to Login</a>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </form>
<!-- Jquery Core Js --> 
<script src="assets/bundles/libscripts.bundle.js"></script> <!-- Lib Scripts Plugin Js --> 
<script src="assets/bundles/vendorscripts.bundle.js"></script> <!-- Lib Scripts Plugin Js --> 

<script src="assets/bundles/mainscripts.bundle.js"></script><!-- Custom Js --> 
<script src="assets/js/pages/examples/forgot-password.js"></script>
</body>

<!-- Mirrored from thememakker.com/swift/hospital/forgot-password.html by HTTrack Website Copier/3.x [XR&CO'2014], Sun, 26 Feb 2017 17:11:50 GMT -->
</html>