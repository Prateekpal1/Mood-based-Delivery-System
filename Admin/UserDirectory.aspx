<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/Dashboard.master" AutoEventWireup="true" CodeFile="UserDirectory.aspx.cs" Inherits="Admin_UserDirectory" %>


<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
     <div class="content-body">
            <div class="container">
                <div class="row page-titles">
					<ol class="breadcrumb">
				<div class="d-flex flex-column">
    <li class="breadcrumb-item active">
        <a href="javascript:void(0)">Registered Users</a>
    </li>
    <p class="text-muted mb-0 ">
        This section displays the list of all registered users along with their profile details and status.
    </p>
</div>



					</ol>
                </div>
                <!-- row -->
    <div class="col-12">
                        <div class="card">
                            <div class="card-header">
                                <h4 class="card-title"> User Profiles</h4>
                            </div>
                         <div class="table-responsive">
    <table id="example3" class="display nowrap table table-striped " style="min-width: 845px">
        <thead>
            <tr>
                <th>Sr.No.</th>
                <th></th>
                <th>Name</th>
                <th>Email</th>
                <th>Mobile</th>
                <th>Password</th>
                <th>DeliveryAddress</th>
                <th>ReferralCode</th>
                <th>Reg Date</th>
                <th>Created By</th>
                <th>Action</th>
            </tr>
        </thead>
        <tbody>
            <asp:Repeater ID="rptUsers" runat="server">
                <ItemTemplate>
                    <tr>
                        <td><%# Eval("UserID") %></td>
                        <td>
    <img class="rounded-circle" width="50" 
         src='<%# ResolveUrl("~/" + Eval("Profile").ToString()) %>' />
</td>

                        <td><%# Eval("FullName") %></td>
                        <td><%# Eval("Email") %></td>
                        <td><%# Eval("Mobile") %></td>
                        <td><%# Eval("Password") %></td>
                        <td><%# Eval("DeliveryAddress") %></td>
                        <td><%# Eval("ReferralCode") %></td>
                        <td><%# Convert.ToDateTime(Eval("CreatedOn")).ToString("yyyy/MM/dd") %></td>
                        <td><%# Eval("CreatedBy") %></td>
                        <td>
                            <div class="d-flex">
                                <a href='EditUser.aspx?UserID=<%# Eval("UserID") %>' class="btn btn-primary btn-xs me-1"><i class="fas fa-pencil-alt"></i></a>
                                <a href='javascript:void(0);' onclick="DeleteUser(<%# Eval("UserID") %>)" class="btn btn-danger btn-xs"><i class="fa fa-trash"></i></a>
                            </div>
                        </td>
                    </tr>
                </ItemTemplate>
            </asp:Repeater>
        </tbody>
    </table>
</div>



                        </div>
                    </div>

                </div>
         </div>
    
</asp:Content>

