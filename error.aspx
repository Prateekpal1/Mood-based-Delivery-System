<%@ Page Title="" Language="C#" MasterPageFile="~/Index.master" AutoEventWireup="true" CodeFile="error.aspx.cs" Inherits="error" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
     <!-- Start Hero -->
        <section class="bg-home d-flex align-items-center bg-light">
            <div class="container">
                <div class="row justify-content-center text-center">
                    <div class="col-lg-4 col-md-6">
                        <img src="assets/images/svg/falling.svg" class="img-fluid" alt="">
                    </div>

                    <div class="col-12 mt-4">
                        <div class="section-title">
                            <h3 class="mb-3">Oops! That page can't be found.</h3>
                            <p class="text-muted para-desc mx-auto mb-0">We offer flexible delivery options tailored to your needs—whether it's urgent same-day supplies, or specialty products.</p>
                        </div>

                        <div class="subcribe-form mt-4">
                            <form class="mx-auto">
                                <input type="email" id="subemail" name="email" class="border rounded-pill ps-3" placeholder="Enter Your Email :">
                                <button type="submit" class="btn btn-primary rounded-pill">Subscribe <i class="ri-arrow-right-fill"></i></button>
                            </form><!--end form-->
                        </div>
                    </div>
                </div>
            </div>
        </section><!--end section-->
        <!-- End Hero -->
</asp:Content>


