   <%@ Page Title="" Language="C#" MasterPageFile="~/Admin/Dashboard.master" AutoEventWireup="true" CodeFile="manage moods.aspx.cs" Inherits="Admin_manage_moods" %>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <div class="content-body">
        <div class="container">
            <div class="row">
                <!-- Form Column -->
                <div class="col-xl-8">
                    <div class="card">
                        <div class="card-body">
                            <div class="withdrow-bx">
                                <h3>Manage Mood</h3>
                                    <!-- Mood Name -->
                                   <div class="mb-3">
    <label class="form-label fw-semibold">Mood Name</label>
    <asp:TextBox ID="txtMoodName" runat="server" CssClass="form-control" 
        ValidationGroup="a" placeholder="Happy, Sad, Excited..."></asp:TextBox>

    <!-- Required Validator for Mood Name -->
    <asp:RequiredFieldValidator ID="rfvMoodName" runat="server"
        ControlToValidate="txtMoodName"
        ErrorMessage="Mood Name is required"
        CssClass="text-danger"
        ValidationGroup="a"
        Display="Dynamic">
    </asp:RequiredFieldValidator>
</div>

<!-- Mood Image -->
<div class="mb-3">
    <label class="form-label fw-semibold">Mood Image</label>
    <asp:FileUpload ID="fuMoodImage" runat="server" CssClass="form-control" 
        ValidationGroup="a" accept="image/*" />
    <div class="form-text">Upload an image representing this mood.</div>

    <!-- Custom Validator for FileUpload -->
    <asp:CustomValidator ID="cvMoodImage" runat="server"
        ControlToValidate="fuMoodImage"
        ErrorMessage="Mood Image is required"
        CssClass="text-danger"
        ValidationGroup="a"
        OnServerValidate="cvMoodImage_ServerValidate"
        Display="Dynamic">
    </asp:CustomValidator>
</div>


                                    <!-- Action Buttons -->
                                    <div class="d-flex justify-content-between">
                                        <asp:Button ID="btnAdd" runat="server" Text="Add" CssClass="btn btn-primary" ValidationGroup="a" OnClick="btnAdd_Click" />
                                        <asp:Button ID="btnUpdate" runat="server" Text="Update" CssClass="btn btn-primary" ValidationGroup="a" OnClick="btnUpdate_Click" />
                                        <asp:Button ID="btnCancel" runat="server" Text="Cancel" CssClass="btn btn-secondary" ValidationGroup="a" OnClick="btnCancel_Click" />
                                    </div>
                                    <asp:Label runat="server" ID="lblId" Visible="false"></asp:Label>
                                </div>
                           
                        </div>
                    </div>
                </div>

                <!-- Side Info Column -->
                <div class="col-xl-4">
                    <div class="card h-auto">
                        <div class="card-body">
                            <div class="widhdrow-side mt-xl-0 mt-4 shadow-sm">
                                <div>
                                    <span>Total Moods Added</span>
                                    <h4>
                                        <asp:Label ID="lblTotalMoods" runat="server" Text="0"></asp:Label>
                                    </h4>
                                </div>
                                <div>
                                    <span>Last Added Mood</span>
                                    <h6>
                                        <asp:Label ID="lblLastMood" runat="server" Text="-"></asp:Label>
                                    </h6>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>

            </div>

            <div class="col-12">
                <div class="card">
                    <div class="card-header">
                        <h2 class="card-title">List Of Moods</h2>
                    </div>
                    <div class="table-responsive">
                        <table id="" class="display nowrap table table-striped " style="min-width: 845px">
                            <thead>
                                <tr>
                                    <th>Sr.No.</th>
                                    <th>Image</th>
                                    <th>Name</th>
                                    <th>Created On</th>
                                    <th>Created By</th>
                                    <th>Action</th>
                                </tr>
                            </thead>
                            <tbody>
                                <asp:Repeater ID="rptMood" runat="server">
                                    <itemtemplate>
                                        <tr>
                                            <td><%# Container.ItemIndex + 1 %></td>

                                            <td>
                                                <img class="rounded-circle" width="50"
                                                    src='<%# ResolveUrl("~/" + Eval("MoodImage").ToString()) %>' />
                                            </td>

                                            <td><%# Eval("MoodName") %></td>
                                           
                       <td> <%# Eval("CreatedOn") == DBNull.Value || Eval("CreatedOn") == null 
        ? "-" 
        : Convert.ToDateTime(Eval("CreatedOn")).ToString("yyyy/MM/dd hh:mm tt") %>
</td>

                                            </td>

                                            <td><%# Eval("CreatedBy") %></td>
                                            <td>
                                                <div class="d-flex">
<asp:LinkButton ID="edit" runat="server" CommandArgument='<%# Eval("MoodId") %>' OnClick="edit_Click" CssClass="text-primary">
                                                        <i class="fa fa-edit" style="font-size:20px;margin-right:15px;"></i>
                                                    </asp:LinkButton>
                                                    <asp:LinkButton ID="lnkDelete" runat="server" CommandArgument='<%# Eval("MoodId") %>' OnClick="btnDelete_Click" CssClass="text-danger"  OnClientClick="return confirm('Are you sure you want to delete this Mood?');"> <i class="fa fa-trash" style="font-size:20px;"></i></asp:LinkButton>

                                                </div>
                                            </td>
                                        </tr>
                                    </itemtemplate>
                                </asp:Repeater>
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>
        </div>
    </div>

</asp:Content>
