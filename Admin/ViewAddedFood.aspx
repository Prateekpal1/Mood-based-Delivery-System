<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/Dashboard.master" AutoEventWireup="true" CodeFile="ViewAddedFood.aspx.cs" Inherits="Admin_ViewAddedFood" %>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">

    <div class="content-body">
        <div class="container">
            <!-- Header: Search + View Toggle -->
            <div class="d-flex align-items-center justify-content-between mb-4">

                <!-- Search Bar -->
              <div class="input-group search-area2 style-1">

    <input type="text" class="form-control p-0" placeholder="What do you want to search today...">
                      <span class="input-group-text p-0">
        <a href="javascript:void(0)">
            <i class="fa fa-search" style="color:#FC8019; font-size:18px;"></i>
        </a>
    </span>
</div>



                <!-- View Toggle Buttons -->
<ul class="grid-tab nav nav-pills" id="list-tab" role="tablist">
    <!-- List View Button: Active by default -->
    <li class="nav-item" role="presentation">
        <button class="nav-link active me-3" id="pills-list-tab" data-bs-toggle="pill" data-bs-target="#pills-list" type="button" role="tab" aria-controls="pills-list" aria-selected="true">
           
            <!-- List View SVG Icon -->
            <svg width="22" height="22" viewBox="0 0 22 22" fill="none" xmlns="http://www.w3.org/2000/svg">
                <g clip-path="url(#clip0_730_817)">
                    <path d="M3 5H19V7H3V5ZM3 10H19V12H3V10ZM3 15H19V17H3V15Z" fill="#7E808C"/>
                </g>
                <defs>
                    <clipPath id="clip0_730_817">
                        <rect width="22" height="22" fill="white"/>
                    </clipPath>
                </defs>
            </svg>
        </button>
    </li>

    <!-- Grid View Button -->
    <li class="nav-item" role="presentation">
        <button class="nav-link" id="pills-grid-tab" data-bs-toggle="pill" data-bs-target="#pills-grid" type="button" role="tab" aria-controls="pills-grid" aria-selected="false">
         
            <!-- Grid View SVG Icon -->
            <svg width="22" height="22" viewBox="0 0 22 22" fill="none" xmlns="http://www.w3.org/2000/svg">
                <rect x="3" y="3" width="6" height="6" fill="#FC8019"/>
                <rect x="13" y="3" width="6" height="6" fill="#FC8019"/>
                <rect x="3" y="13" width="6" height="6" fill="#FC8019"/>
                <rect x="13" y="13" width="6" height="6" fill="#FC8019"/>
            </svg>
        </button>
    </li>
</ul>

            </div>

            <!-- Tab Content -->
            <div class="tab-content" id="pills-tabContent">

                <!-- List View -->
             <div class="tab-pane fade show active" id="pills-list" role="tabpanel" aria-labelledby="pills-list-tab">
 
                    <div class="card h-auto">
                        <div class="card-body p-0">
                            <div class="table-responsive">
                                <table class="table table-list i-table style-1 mb-4 border-0" id="guestTable-all3">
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
                                            <th>Uploaded On</th>
                                            <th>Uploaded By</th>
                                        </tr>
                                    </thead>
                                    <tbody class="text-center">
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
                                           
                                        </tr>
                                    </ItemTemplate>
                                </asp:Repeater>
                                    </tbody>
                                </table>
                            </div>
                        </div>
                    </div>
                </div>

             <div class="tab-pane fade" id="pills-grid" role="tabpanel" aria-labelledby="pills-grid-tab">
  
    <div class="row">
        <asp:Repeater ID="rptFoodsGrid" runat="server">
            <ItemTemplate>
                <div class="col-xl-3 col-xxl-4 col-sm-6">
                    <div class="card dishe-bx b-hover style-1">
                        <i class="fa-solid fa-heart ms-auto c-heart c-pointer"></i>
                        <div class="card-body pb-0 pt-3">
                            <div class="text-center mb-2">
                                <img src='<%# ResolveUrl("~/" + Eval("FoodImage").ToString()) %>' alt="" />
                            </div>
                            <div class="border-bottom pb-3">
                                <h4 class="font-w500 mb-1"><%# Eval("FoodName") %></h4>
                                <div class="d-flex align-items-center">
                                    <svg width="16" height="15" viewBox="0 0 16 15" fill="none" xmlns="http://www.w3.org/2000/svg">
                                        <path d="M8 0.500031L9.79611 6.02789H15.6085L10.9062 9.4443L12.7023 14.9722L8 11.5558L3.29772 14.9722L5.09383 9.4443L0.391548 6.02789H6.20389L8 0.500031Z" fill="#FC8019"/>
                                    </svg>
                                    <p class="font-w500 mb-0 px-2">5.0</p>
                                    <svg class="me-2" width="4" height="5" viewBox="0 0 4 5" fill="none" xmlns="http://www.w3.org/2000/svg">
                                        <circle cx="2" cy="2.50003" r="2" fill="#C4C4C4"/>
                                    </svg>
                                    <p class=" font-w500 mb-0">1k+ Reviews</p>
                                    <svg class="mx-2" width="4" height="5" viewBox="0 0 4 5" fill="none" xmlns="http://www.w3.org/2000/svg">
                                        <circle cx="2" cy="2.5" r="2" fill="#C4C4C4"/>
                                    </svg>
                                    <p class="font-w500 mb-0"><%# Eval("Discount") %>km</p>
                                </div>
                            </div>
                        </div>
                        <div class="card-footer border-0 pt-2">
                            <div class="common d-flex align-items-center justify-content-between">
                                <div>
                                    <a href="javascript:void(0);"><h4><%# Eval("MoodName") %></h4></a>
                                    <h3 class="mb-0 text-primary">$<%# Eval("Price") %></h3>
                                </div>
                                <div class="plus c-pointer">
                                    <div class="sub-bx">
                                        <!-- optional buttons/icons -->
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </ItemTemplate>
        </asp:Repeater>
    </div>

    <!-- Pagination -->
    <div class="d-flex align-items-center justify-content-xl-between justify-content-center flex-wrap pagination-bx mt-4">
        <div class="mb-sm-0 mb-3 pagination-title">
            <p class="mb-0">Showing <span><%# Eval("StartItem") %>-<%# Eval("EndItem") %></span> from <span><%# Eval("TotalItems") %></span> data</p>
        </div>
        <nav>
            <ul class="pagination pagination-gutter">
                <li class="page-item page-indicator">
                    <a class="page-link" href="javascript:void(0)"><i class="la la-angle-left"></i></a>
                </li>
                <li class="page-item active"><a class="page-link" href="javascript:void(0)">1</a></li>
                <li class="page-item"><a class="page-link" href="javascript:void(0)">2</a></li>
                <li class="page-item"><a class="page-link" href="javascript:void(0)">3</a></li>
                <li class="page-item page-indicator">
                    <a class="page-link" href="javascript:void(0)"><i class="la la-angle-right"></i></a>
                </li>
            </ul>
        </nav>
    </div>
</div>


            </div>
        </div>
    </div>

</asp:Content>
