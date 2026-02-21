<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/Dashboard.master" AutoEventWireup="true" CodeFile="ViewMoods.aspx.cs" Inherits="Admin_ViewMoods" %>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <div class="content-body">
    <div class="container">
        <!-- Page Title & Description -->
        <div class="row page-titles mb-3">
            <div class="col-12">
                <ol class="breadcrumb d-flex flex-column">
                    <li class="breadcrumb-item active">
                        <a href="javascript:void(0)">Moods</a>
                    </li>
                    <p class="text-muted mb-0">
                        This section displays the list of all moods along with their images.
                    </p>
                </ol>
            </div>
        </div>

        <!-- Moods Table -->
        <div class="row">
            <div class="col-12">
                <div class="card">
                    <div class="card-header">
    <h2 class="card-title">List Of Moods</h2>
</div>
                    <div class="card-body table-responsive">
                        <asp:Repeater ID="rptMoodTable" runat="server">
                            <HeaderTemplate>
                             <table  class="display nowrap table text-center " style="min-width: 845px">
                                    <thead>
                                        <tr>
                                            <th>Sr.No</th>
                                            <th>Mood Name</th>
                                            <th>Image</th>
                                            <th>Created On</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                            </HeaderTemplate>

                            <ItemTemplate>
                                <tr>
                                    <td><%# Container.ItemIndex + 1 %></td>
                                    <td><%# Eval("MoodName") %></td>
                                    <td>
                                       <img class="rounded-circle" width="50"
    src='<%# ResolveUrl("~/" + Eval("MoodImage").ToString()) %>' />
                                    </td>
                                                           <td> <%# Eval("CreatedOn") == DBNull.Value || Eval("CreatedOn") == null 
        ? "-" 
        : Convert.ToDateTime(Eval("CreatedOn")).ToString("yyyy/MM/dd hh:mm tt") %>
</td>
                                </tr>
                            </ItemTemplate>

                            <FooterTemplate>
                                    </tbody>
                                </table>
                            </FooterTemplate>
                        </asp:Repeater>

                        <!-- Optional: Total and Last Mood Info -->
                        <div class="mt-2">
                            <span>Total Moods: <asp:Label ID="lblTotalMoods" runat="server" Text="0"></asp:Label></span>
                            <span class="ms-3">Last Mood: <asp:Label ID="lblLastMood" runat="server" Text="-"></asp:Label></span>
                        </div>

                    </div>
                </div>
            </div>
        </div>
        <!-- End Row -->
    </div>
</div>


</asp:Content>

