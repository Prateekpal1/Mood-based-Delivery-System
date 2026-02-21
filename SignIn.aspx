<%@ Page Language="C#" AutoEventWireup="true" CodeFile="SignIn.aspx.cs" Inherits="SignIn" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
     <meta charset="utf-8" />
    <title>Foodie Feels - Mood Based Food Order and Delivery</title>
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
    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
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
                                                       <div class="d-flex justify-content-between align-items-center mb-4">
    <!-- Left: Logo -->
    <div>
        <a href="index.aspx">
            <img src="assets/images/logo (2).png" alt="Logo" style="height:50px;">
        </a>
    </div>

    <!-- Right: Sign Up Heading -->
    <div class="text-end">
        <h4 class="fw-bold text-uppercase mb-0">Sign In</h4>
    </div>
</div>
                            <div class="title-heading  my-4">
                               <asp:ScriptManager ID="ScriptManager1" runat="server" />

<asp:UpdatePanel ID="UpdatePanel1" runat="server">
    <ContentTemplate>
        <fieldset class="p-3 border rounded bg-light">
            <div class="mb-3">
                <label for="txtEmail" class="form-label fw-normal">Your Email:</label>
                <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control rounded border" TextMode="Email" />
                <asp:RequiredFieldValidator ID="rfvEmail" runat="server"
                    ControlToValidate="txtEmail"
                    ErrorMessage="Email is required"
                    CssClass="text-danger small"
                    Display="Dynamic"
                    ValidationGroup="SignInValidation"
                    SetFocusOnError="true" />
            </div>

            <div class="mb-3">
                <label for="txtPassword" class="form-label fw-normal">Password:</label>
                <asp:TextBox ID="txtPassword" runat="server" CssClass="form-control rounded border" TextMode="Password" />
                <asp:RequiredFieldValidator ID="rfvPassword" runat="server"
                    ControlToValidate="txtPassword"
                    ErrorMessage="Password is required"
                    CssClass="text-danger small"
                    Display="Dynamic"
                    ValidationGroup="SignInValidation"
                    SetFocusOnError="true" />
            </div>

            <div class="d-flex justify-content-between mb-3">
                <div class="form-check d-inline-flex align-items-center">
                    <asp:CheckBox ID="chkRemember" runat="server" CssClass="form-check-input me-1" />
                    <label for="chkRemember" class="form-label form-check-label fw-normal text-muted small mb-0">Remember me</label>
                </div>
                <span class="text-muted small mb-0">
                    <a href="ForgotPassword.aspx" class="text-muted">Forgot password?</a>
                </span>
            </div>

            <asp:Button ID="btnSignIn" runat="server" CssClass="btn btn-primary w-100" Text="Sign In" ValidationGroup="SignInValidation" onclick="btnSignIn_Click" />

            <div class="col-12 text-center mt-3">
                <span class="text-muted small me-2">Don't have an account?</span>
                <a href="SignUp.aspx" class="text-dark fw-semibold small">Sign Up</a>
            </div>
        </fieldset>
    </ContentTemplate>
</asp:UpdatePanel>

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
