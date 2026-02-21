<%@ Page Language="C#" AutoEventWireup="true" CodeFile="ForgotPassword.aspx.cs" Inherits="ForgotPassword" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
      <meta charset="utf-8" />
    <title>Foodie Feels 🍜 - Mood Based Food Order and Delivery</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <meta name="description" content="Order food based on your mood! Discover personalized meal recommendations and get them delivered fast and fresh." />
    <meta name="keywords" content="Mood Based Food, Food Delivery, Emotion Based Order, Personalized Meals, Online Food Ordering, Mood Meals" />
    <meta name="Prateek" content="Foodie Feels" />
    <meta name="email" content="prateekpal591@gmail.com" />
    <meta name="website" content="https://foodiefeels.in/" />
    <meta name="Version" content="v1.0.0" />
    <!-- favicon -->
    <link rel="shortcut icon" href="assets/images/favicon.ico" />

    <link href="https://cdn.materialdesignicons.com/5.4.55/css/materialdesignicons.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" rel="stylesheet" />
    <!-- Css -->
    <link href="assets/libs/tiny-slider/tiny-slider.css" rel="stylesheet">
    <!-- Bootstrap Css -->
    <link href="https://cdnjs.cloudflare.com/ajax/libs/tiny-slider/2.9.4/tiny-slider.css" rel="stylesheet" />
<script src="https://cdnjs.cloudflare.com/ajax/libs/tiny-slider/2.9.4/min/tiny-slider.js"></script>

   <link href="assets/css/bootstrap.min.css" rel="stylesheet" type="text/css" />
<link href="assets/libs/remixicon/fonts/remixicon.css" rel="stylesheet" type="text/css" />
<link href="assets/css/style.min.css" rel="stylesheet" type="text/css" />
    <link href="https://cdn.jsdelivr.net/npm/remixicon@3.5.0/fonts/remixicon.css" rel="stylesheet">
</head>
<body>
    <form id="form1" runat="server">
        <div>
             <!-- Start Hero -->
        <section class="bg-home d-flex align-items-center" style="background: url('assets/images/pages.jpg') center center;">
            <div class="container">
                <div class="row">
                    <div class="col-lg-4 col-md-6 col-12">
                        <div class="bg-white justify-content-center rounded p-4">
                            <div class="text-center">
                                <a href="index.html"><img src="assets/images/logo-dark.png" alt=""></a>
                            </div>
                            <div class="title-heading text-center my-4">
                                <form class="text-start">
                                    <h5 class="mb-3 text-uppercase fw-medium">Forgot password</h5>
                                
                                    <p class="text-muted">Please enter your email address. You will receive a link to create a new password via email.</p>

                                    <div class="mb-3">
                                        <label class="form-label fw-normal">Your Email:</label>
                                        <i class="fas fa-envelope"></i>
                                        <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" placeholder="Enter your Email" />
                                    </div>

                                    <asp:Button ID="btnSendOTP" runat="server" CssClass="btn btn-primary btn-custom w-100 mb-3" Text="Send OTP" OnClick="" />

                                    <div class="mb-3" runat="server" id="otpSection" visible="false">
                                        <label class="form-label fw-normal">Your OTP:</label>
                                        <i class="fas fa-key"></i>
                                        <asp:TextBox ID="txtOTP" runat="server" CssClass="form-control" placeholder="Enter OTP" />
                                    </div>
                                      <div class="mb-3"  runat="server" id="newPassSection" visible="false">
      <label class="form-label fw-normal">New Password:</label>
                                      <i class="fas fa-lock"></i>
                    <asp:TextBox ID="txtNewPassword" runat="server" CssClass="form-control" TextMode="Password" placeholder="New Password" />
                                          </div>

                                      <asp:Button ID="btnResetPassword" runat="server" CssClass="btn btn-success btn-custom w-100" Text="Reset Password" OnClick="" Visible="false" />

                                <asp:Label ID="lblMessage" runat="server" CssClass="text-success label-message d-block mt-3" />

                                    <div class="col-12 text-center mt-3">
                                        <span class="text-muted small me-2">Remember your password ? </span> <a href="SignIn.aspx" class="text-dark fw-semibold small">Sign in</a>
                                    </div><!--end col-->
                                </form>
                            </div>
                          
                        </div>
                    </div><!--end col-->
                </div>
            </div>
        </section>
        <!-- End Hero -->

        </div>
    </form>
</body>
</html>
