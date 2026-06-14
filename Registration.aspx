<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Registration.aspx.cs" Inherits="Registration" %>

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

    <!-- Swift Themes. You can choose a theme from css/themes instead of get all themes -->
    <link href="assets/css/themes/all-themes.css" rel="stylesheet" />
</head>

<body class="login-page authentication">

<div class="container">
    <div class="card-top"></div>
    <div class="card">
        <h1 class="title"><span></span>Student Register <div class="msg">Register a new Student</div></h1>
        <div class="col-md-12">
            <form id="sign_up" class="col-xs-12" action="RegistrationSuccess.aspx" method="get">
                <div class="input-group">
                    <span class="input-group-addon">
                        <i class="zmdi zmdi-account"></i>
                    </span>
                    <div class="form-line">
                        <input type="text" class="form-control" name="txtname" placeholder="Enter Name" required="" autofocus>
                    </div>
                </div>

                <div class="input-group">
                    <span class="input-group-addon">
                        <i class="zmdi zmdi-email"></i>
                    </span>
                    <div class="form-line">
                        <input type="email" class="form-control" name="txtemail" placeholder="Email Address" required="">
                    </div>
                </div>

                <div class="input-group">
                    <span class="input-group-addon">
                        <i class="zmdi zmdi-lock"></i>
                    </span>
                    <div class="form-line">
                        <input type="text" class="form-control" name="txtyear" placeholder="Year" required="" autofocus>
                    </div>
                </div>

                <div class="input-group">
                    <span class="input-group-addon">
                        <i class="zmdi zmdi-lock"></i>
                    </span>
                    <div class="form-line">
                        <input type="text" class="form-control" name="txtCollegeID" placeholder="College ID" required="" autofocus>
                    </div>
                </div>

                <div class="input-group">
                    <span class="input-group-addon">
                        <i class="zmdi zmdi-lock"></i>
                    </span>
                    <div class="form-line">
                        <select id="ddlbranch" name="ddlbranch" required>
                            <option value="" disabled selected>Select Branch</option>
                            <option value="CSE">CSE</option>
                            <option value="IT">IT</option>
                            <option value="EXTC">EXTC</option>
                            <option value="MECH">MECH</option>
                        </select>
                    </div>
                </div>

                <div class="input-group">
                    <span class="input-group-addon">
                        <i class="zmdi zmdi-lock"></i>
                    </span>
                    <div class="form-line">
                        <select id="ddlsem" name="ddlsem" required>
                            <option value="" disabled selected>Select Sem</option>
                            <option value="VII">VII</option>
                            <option value="VIII">VIII</option>
                        </select>
                    </div>
                </div>

                <div class="input-group">
                    <span class="input-group-addon">
                        <i class="zmdi zmdi-lock"></i>
                    </span>
                    <div class="form-line">
                        <input type="text" class="form-control" name="txtUsername" placeholder="Username" required="" autofocus>
                    </div>
                </div>

                <div class="input-group">
                    <span class="input-group-addon">
                        <i class="zmdi zmdi-lock"></i>
                    </span>
                    <div class="form-line">
                        <input type="password" class="form-control" name="txtpassword" minlength="6" placeholder="Password" required="">
                    </div>
                </div>

                <div class="text-center">
                    <input type="submit" class="btn btn-raised g-bg-cyan waves-effect" value="SIGN UP"/>
                </div>

                <div class="m-t-10 m-b--5 align-center">
                    <a href="StudentLogin.aspx">You already have a registration?</a>
                </div>
            </form>
        </div>
    </div>  
</div>

<div class="theme-bg"></div>

<!-- Jquery Core Js --> 
<script src="assets/bundles/libscripts.bundle.js"></script> <!-- Lib Scripts Plugin Js --> 
<script src="assets/bundles/vendorscripts.bundle.js"></script> <!-- Lib Scripts Plugin Js --> 

<script src="assets/bundles/mainscripts.bundle.js"></script><!-- Custom Js --> 
<script src="assets/js/pages/examples/sign-in.js"></script>
</body>

</html>
