<%@ Page Title="" Language="C#" MasterPageFile="~/Student/StudentMaste.master" AutoEventWireup="true" CodeFile="StudentDefault.aspx.cs" Inherits="Student_StudentMaster" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
            <div class="row clearfix">
            <div class="col-lg-12 col-md-12 col-sm-12 col-xs-12">
                <div class="card">
                    <div class="header">
                        
                        
                           
                            <!-- Start WOWSlider.com BODY section --> <!-- add to the <body> of your page -->
	<div id="wowslider-container1">
	<div class="ws_images"><ul>
			
        <li><img src="../data1/images/slide1.JPG" alt="3" title="3" id="wows1_0"/></li>
		<li><img src="../data1/images/slide3.jpg" alt="1" title="1" id="wows1_1"/></li>
		<li><img src="../data1/images/slide7.png" alt="bootstrap carousel" title="4" id="wows1_2"/></li>
	
        </div>

	<div class="ws_shadow"></div>
	</div>	
	<script type="text/javascript" src="../engine1/wowslider.js"></script>
	<script type="text/javascript" src="../engine1/script.js"></script>



                        </ul>
                    </div>
                    <div class="body">
                        <canvas id="line_chart" height="70"></canvas>
                    </div>
                </div>
            </div>
        </div>

</asp:Content>

