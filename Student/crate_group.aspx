<%@ Page Title="" Language="C#" MasterPageFile="~/Student/StudentMaste.master" AutoEventWireup="true" CodeFile="crate_group.aspx.cs" Inherits="Student_crate_group" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    
      <form id="form1" runat="server">    
      <div class="row clearfix">
            <div class="col-lg-12 col-md-12 col-sm-12 col-xs-12">
                <div class="card">
                    <div class="header">


                         <div class="card-body">
                            <div class="title">
                                <h3>Create Group</h3>
                                <p></p>
                            </div>
                            <div class="input-head">
                                <div class="row">
                                    <div class="col-lg-4 ">
                                        <div class="form-group input-group">
                                            <asp:Label ID="Label1" runat="server" Text=" Group Name "></asp:Label>
                                           
                                            <asp:TextBox ID="txtgname" runat="server" class="form-control" placeholder="Group" ></asp:TextBox>
                                         <asp:RequiredFieldValidator ID="RequiredFieldValidator5" runat="server" ErrorMessage="*" ControlToValidate="txtgname" SetFocusOnError="True"></asp:RequiredFieldValidator>  
                                
                                        </div>
                                    </div>
                                    <div class="col-lg-4 ">
                                        <div class="form-group input-group">
                                            <asp:Label ID="Label2" runat="server" Text=" Title Name "></asp:Label>
                                           
                                            <asp:TextBox ID="Txttille" runat="server" class="form-control" placeholder="Group" ></asp:TextBox>
                                         <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ErrorMessage="*" ControlToValidate="txtgname" SetFocusOnError="True"></asp:RequiredFieldValidator>  
                                
                                        </div>
                                    </div>
                                     <div class="col-lg-4 col-12"></div>
                                    <div class="col-lg-4 col-12">
                                        <div class="form-group input-group">
                                            <asp:Button ID="btnsave" runat="server" ForeColor="White"  CssClass="btn btn-danger" Text="Create" OnClick="btnsave_Click" />
                                        </div>




                                        </div>
                                    </div>
                                </div>
                             </div>
                        





                        </div>
                    </div>
                </div>
          </div>
          </form>


</asp:Content>

