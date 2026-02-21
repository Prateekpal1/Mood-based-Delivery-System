<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/Dashboard.master" AutoEventWireup="true" CodeFile="manageFood.aspx.cs" Inherits="Admin_manageFood" %>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <div class="content-body">
        <div class="container">
            <div class="row">

                <!-- Form Column -->
                <div class="col-xl-8">
                    <div class="card">
                        <div class="card-body">
                            <div class="withdrow-bx">
                                <h3>Manage Food</h3>

                                <!-- Mood Dropdown -->
                                <div class="mb-3">
                                    <label class="form-label fw-semibold">Select Mood</label>
                                    <asp:DropDownList ID="ddlMood" runat="server" CssClass="form-control" ValidationGroup="a">
                                        <asp:ListItem Text="-- Select Mood --" Value=""></asp:ListItem>
                                    </asp:DropDownList>
                                    <asp:RequiredFieldValidator ID="rfvMood" runat="server"
                                        ControlToValidate="ddlMood"
                                        InitialValue=""
                                        ErrorMessage="Please select a mood"
                                        CssClass="text-danger"
                                        ValidationGroup="a"
                                        Display="Dynamic">
                                    </asp:RequiredFieldValidator>
                                </div>

                                <!-- Food Name -->
                                <div class="mb-3">
                                    <label class="form-label fw-semibold">Food Name</label>
                                    <asp:TextBox ID="txtFoodName" runat="server" CssClass="form-control" ValidationGroup="a"
                                        placeholder="e.g., Cheese Pizza, Chocolate Cake..."></asp:TextBox>
                                    <asp:RequiredFieldValidator ID="rfvFoodName" runat="server"
                                        ControlToValidate="txtFoodName"
                                        ErrorMessage="Food name is required"
                                        CssClass="text-danger"
                                        ValidationGroup="a"
                                        Display="Dynamic">
                                    </asp:RequiredFieldValidator>
                                </div>

                                <!-- Food Image -->
                                <div class="mb-3">
                                    <label class="form-label fw-semibold">Food Image</label>
                                    <asp:FileUpload ID="fuFoodImage" runat="server" CssClass="form-control" ValidationGroup="a" accept="image/*" />
                                    <div class="form-text">Upload an image of the food item.</div>
                                    <asp:CustomValidator ID="cvFoodImage" runat="server"
                                        ControlToValidate="fuFoodImage"
                                        ErrorMessage="Food image is required"
                                        CssClass="text-danger"
                                        ValidationGroup="a"
                                        OnServerValidate="cvFoodImage_ServerValidate"
                                        Display="Dynamic">
                                    </asp:CustomValidator>
                                </div>

                                <!-- Time -->
                                <div class="mb-3">
                                    <label class="form-label fw-semibold">Preparation Time</label>
                                    <asp:TextBox ID="txtTime" runat="server" CssClass="form-control" ValidationGroup="a"
                                        placeholder="e.g., 15 mins, 30 mins"></asp:TextBox>
                                </div>

                                <!-- Quantity -->
                                <div class="mb-3">
                                    <label class="form-label fw-semibold">Quantity</label>
                                    <asp:TextBox ID="txtQuantity" runat="server" CssClass="form-control" ValidationGroup="a"
                                        placeholder="e.g., 1 Plate, 500ml"></asp:TextBox>
                                </div>

                                <!-- Price -->
                                <div class="mb-3">
                                    <label class="form-label fw-semibold">Price (₹)</label>
                                    <asp:TextBox ID="txtPrice" runat="server" CssClass="form-control" ValidationGroup="a"
                                        placeholder="Enter price"></asp:TextBox>
                                </div>

                                <!-- Discount -->
                                <div class="mb-3">
                                    <label class="form-label fw-semibold">Discount (%)</label>
                                    <asp:TextBox ID="txtDiscount" runat="server" CssClass="form-control" ValidationGroup="a"
                                        placeholder="Enter discount if any"></asp:TextBox>
                                </div>

                                <!-- Action Buttons -->
                                <div class="d-flex justify-content-between">
                                    <asp:Button ID="btnAdd" runat="server" Text="Add" CssClass="btn btn-primary" ValidationGroup="a" OnClick="btnAdd_Click" />
                                    <asp:Button ID="btnUpdate" runat="server" Text="Update" CssClass="btn btn-primary" ValidationGroup="a" OnClick="btnUpdate_Click" />
                                    <asp:Button ID="btnCancel" runat="server" Text="Cancel" CssClass="btn btn-secondary" OnClick="btnCancel_Click" />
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
                                    <span>Total Foods Added</span>
                                    <h4>
                                        <asp:Label ID="lblTotalFoods" runat="server" Text="0"></asp:Label>
                                    </h4>
                                </div>
                                <div>
                                    <span>Last Added Food</span>
                                    <h6>
                                        <asp:Label ID="lblLastFood" runat="server" Text="-"></asp:Label>
                                    </h6>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>

            </div>

            <!-- Food List -->
            <div class="col-12">
                <div class="card">
                    <div class="card-header">
                        <h2 class="card-title">List Of Foods</h2>
                    </div>
                    <div class="table-responsive">
                        <table class="display nowrap table table-striped" style="min-width: 845px">
                            <thead>
                                <tr>
                                    <th>Sr.No.</th>
                                    <th>Mood Image</th>
                                    <th>Food Image</th>
                                    <th>Food Name</th>
                                    <th>Mood</th>
                                    <th>Time</th>
                                    <th>Quantity</th>
                                    <th>Price (₹)</th>
                                    <th>Discount (%)</th>
                                    <th>Created On</th>
                                    <th>Created By</th>
                                    <th>Action</th>
                                </tr>
                            </thead>
                            <tbody>
                                <asp:Repeater ID="rptFood" runat="server">
                                    <ItemTemplate>
                                        <tr>
                                            <td><%# Container.ItemIndex + 1 %></td>
                                             <td><img class="rounded-circle" width="50" src='<%# ResolveUrl("~/" + Eval("MoodImage").ToString()) %>' /></td>
                                            <td><img class="rounded-circle" width="50" src='<%# ResolveUrl("~/" + Eval("FoodImage").ToString()) %>' /></td>
                                            <td><%# Eval("FoodName") %></td>
                                            <td><%# Eval("MoodName") %></td>
                                            <td><%# Eval("Time") %></td>
                                            <td><%# Eval("Quantity") %></td>
                                            <td><%# Eval("Price") %></td>
                                            <td><%# Eval("Discount") %></td>
                                            <td>
                                                <%# Eval("CreatedOn") == DBNull.Value || Eval("CreatedOn") == null 
                                                    ? "-" 
                                                    : Convert.ToDateTime(Eval("CreatedOn")).ToString("yyyy/MM/dd hh:mm tt") %>
                                            </td>
                                            <td><%# Eval("CreatedBy") %></td>
                                            <td>
                                                <div class="d-flex">
                                                    <asp:LinkButton ID="edit" runat="server" CommandArgument='<%# Eval("FoodId") %>' OnClick="edit_Click" CssClass="text-primary">
                                                        <i class="fa fa-edit"style="font-size:20px;margin-right:15px;"></i>
                                                    </asp:LinkButton>
                                                    <asp:LinkButton ID="lnkDelete" runat="server" CommandArgument='<%# Eval("FoodId") %>' OnClick="btnDelete_Click" CssClass="text-danger" OnClientClick="return confirm('Are you sure you want to delete this food?');">
                                                        <i class="fa fa-trash ms-2"style="font-size:20px;"></i>
                                                    </asp:LinkButton>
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
