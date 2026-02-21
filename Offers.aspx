<%@ Page Title="" Language="C#" MasterPageFile="~/Index.master" AutoEventWireup="true" CodeFile="Offers.aspx.cs" Inherits="Offers" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">

    <!-- Start Hero -->
        <section class="bg-half-170 d-table w-100" style="background: url('assets/images/pages.jpg') center center;">
            <div class="bg-overlay opacity-8"></div>
            <div class="container">
                <div class="row mt-5 justify-content-center">
                    <div class="col-12">
                        <div class="title-heading text-center">
                            <h3 class="heading sub-heading fw-semibold mb-0 sub-heading text-white title-dark">Latest Offers</h3>
                        </div>
                    </div><!--end col-->
                </div><!--end row-->

                <div class="position-middle-bottom">
                    <nav aria-label="breadcrumb" class="d-block">
                        <ul class="breadcrumb breadcrumb-muted mb-0 p-0">
                            <li class="breadcrumb-item"><a href="index.aspx">Home</a></li>
                            <li class="breadcrumb-item active" aria-current="page">Offers</li>
                        </ul>
                    </nav>
                </div>
            </div><!--end container-->
        </section>
        <!-- End Hero -->

        <!-- Start -->
       <section class="section">
    <div class="container">
        <div class="row">
            <div class="col-12">
                <div class="section-title mb-4 pb-2">
                    <h3 class="title fw-medium">Offer Coupons</h3>
                </div>
            </div>
        </div>

        <div class="row g-4">
            <!-- Coupon Card Example -->
            <div class="col-lg-3 col-md-4 col-sm-6 col-12">
                <div class="p-4 rounded-md bg-white shadow">
                    <div class="d-flex justify-content-between align-items-center">
                        <h5>SAVE49INR</h5>
                        <a href="#" class="text-primary"><i class="ri-file-copy-line"></i></a>
                    </div>
                    <p class="text-muted">Get ₹49 off using Rupay / UPI</p>
                    <a href="#" class="btn btn-soft-success w-100">Apply Now</a>
                </div>
            </div>
            <!-- Repeat similar cards -->
        </div>
    </div>

    <div class="container mt-5">
        <div class="row">
            <div class="col-12">
                <div class="section-title mb-4 pb-2">
                    <h3 class="title fw-medium">Offers on Restaurants</h3>
                </div>
            </div>
        </div>

        <div class="row g-4">
            <!-- Restaurant Offer Card -->
         <div class="row g-4">
    <asp:Repeater ID="rptCombos" runat="server">
        <ItemTemplate>
            <div class="col-lg-4 col-md-6 col-12">
                <div class="restaurant-card position-relative overflow-hidden bg-white shadow rounded-md">
                    <!-- Discount Badge -->
                    <div class="position-absolute top-0 start-0 m-2">
    <span class="badge bg-danger text-white rounded-pill">
        <%# GetDiscountPercent(Eval("Price"), Eval("Discount")) %> OFF
    </span>
</div>


                    <!-- Product Image -->
                    <img src='<%# Eval("FoodImage") %>' class="img-fluid rounded-md dish-img" alt='<%# Eval("FoodName") %>'>

                    <!-- Card Content -->
                    <div class="p-3">
                        <!-- Mood Badge (Optional) -->
                        <span class="badge bg-soft-success rounded-pill d-inline-flex align-items-center text-8px mb-2">
                            <i class='<%# Eval("MoodImage") %> me-1'></i> <%# Eval("MoodName") %>
                        </span>

                        <h5 class="mb-1"><%# Eval("FoodName") %></h5>
                        <p class="text-muted mb-1 text-xs"><%# Eval("Quantity") %></p>

                        <!-- Pricing -->
                        <div class="d-flex justify-content-between align-items-center mt-2">
                            <div>
                                <p class="text-sm mb-0">
                                     <del class="text-muted">₹<%# Eval("Price") %></del>
                                    <span class="text-danger fw-bold">₹<%# Eval("Discount") %></span>
                                </p>
                            </div>
                            <a href="shop-cart.aspx" class="btn btn-sm btn-soft-primary">ADD</a>
                        </div>
                    </div>
                </div>
            </div>
        </ItemTemplate>
    </asp:Repeater>
</div>

          <!-- Repeat similar restaurant cards -->
        </div>
    </div>
</section>

        <!-- End -->

</asp:Content>


