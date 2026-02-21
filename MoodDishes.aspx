<%@ Page Title="" Language="C#" MasterPageFile="~/Index.master" AutoEventWireup="true" CodeFile="MoodDishes.aspx.cs" Inherits="MoodDishes" %>


<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    
     <!-- Start Hero -->
        <section class="bg-half-170 d-table w-100" style="background: url('assets/images/pages.jpg') center center;">
            <div class="bg-overlay opacity-8"></div>
            <div class="container">
                <div class="row mt-5 justify-content-center">
                    <div class="col-12">
                        <div class="title-heading text-center">
                            <h3 class="heading sub-heading fw-semibold mb-0 sub-heading text-white title-dark">Restaurant Menu</h3>
                        </div>
                    </div><!--end col-->
                </div><!--end row-->

                <div class="position-middle-bottom">
                    <nav aria-label="breadcrumb" class="d-block">
                        <ul class="breadcrumb breadcrumb-muted mb-0 p-0">
                            <li class="breadcrumb-item"><a href="index.html">Foodie Feels</a></li>
                            <li class="breadcrumb-item active" aria-current="page">Menu</li>
                        </ul>
                    </nav>
                </div>
            </div><!--end container-->
        </section>
        <!-- End Hero -->
    <!-- Start Products -->
 <section class="section">
    <div class="container">
        <!-- Section Title -->
        <div class="section-title mb-4 pb-2">
            <h3 class="title fw-medium">Dishes Curated for Your Mood</h3>
            <p class="text-muted para-desc mb-0">
                We’ve handpicked meals that match your current mood — fast, fresh, and delivered to your doorstep.
            </p>
        </div>

        <!-- Dishes Grid -->
        <div class="row row-cols-lg-4 row-cols-md-3 row-cols-sm-2 row-cols-1 g-4">
            <asp:Repeater ID="rptDishes" runat="server">
                <ItemTemplate>
                    <div class="col">
                        <div class="restaurant-card position-relative overflow-hidden bg-white shadow rounded-md">
                            <img  src='<%# ResolveUrl("~/" + Eval("FoodImage").ToString()) %>'  class="img-fluid rounded-md dish-img" alt='<%# Eval("FoodName") %>'>
                            <div class="p-3">
                                <span class="badge bg-soft-primary rounded-pill d-inline-flex align-items-center text-8px">
                                    <img src='<%# Eval("MoodImage") %>' alt='<%# Eval("MoodName") %>' 
     class="rounded-circle me-2" style="width:15px; height:15px; object-fit:cover;"><%# Eval("MoodName") %>
                                </span>
                                <div class="mt-2">
                                    <a href="#" class="text-dark fw-bold dish-name"><%# Eval("FoodName") %></a>
                                    <p class="text-muted mb-0 text-xs"><%# Eval("Quantity") %></p>
                                </div>
                                <div class="d-flex justify-content-between align-items-center mt-2">
                                    <p class="text-sm mb-0 text-primary fw-semibold">₹<%# Eval("Price") %></p>
                                    <a href="#" class="btn btn-sm btn-soft-primary">ADD</a>
                                </div>
                            </div>
                        </div>
                    </div>
                </ItemTemplate>
            </asp:Repeater>
        </div>
    </div>
</section>

<!-- End Products -->
</asp:Content>

