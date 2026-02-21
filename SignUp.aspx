<%@ Page Language="C#" AutoEventWireup="true" CodeFile="SignUp.aspx.cs" Inherits="SignUp" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="utf-8" />
    <title>Foodie Feels 🍜 - Sign Up</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link href="assets/css/bootstrap.min.css" rel="stylesheet" />
    <style>
        body {
            background: url('assets/images/pages.jpg') no-repeat center center fixed;
            background-size: cover;
        }
        .signup-container {
            background: #fffaf5;
            border-radius: 12px;
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.2);
            padding: 30px;
            width: 100%;
            max-width: 500px;
        }
        .validator { 
            color: red; 
            font-size: 0.8rem; 
            display: block; 
            margin-top: 2px; 
        }
        #imgPreview { 
            width: 120px; 
            height: 120px; 
            object-fit: cover; 
            display: none; 
            border-radius: 8px; 
            border: 1px solid #ccc; 
        }
        .main-wrapper {
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: flex-start; /* Form left */
            padding-left: 5%;
        }
    </style>
</head>
<body>
  <form id="form1" runat="server" enctype="multipart/form-data">
        <div class="main-wrapper">
            <div class="signup-container">
                <!-- Logo + Heading -->
                <div class="d-flex justify-content-between align-items-center mb-4">
                    <div>
                        <a href="index.aspx">
                            <img src="assets/images/logo (2).png" alt="Logo" style="height:50px;">
                        </a>
                    </div>
                    <div class="text-center">
                        <h4 class="fw-bold text-uppercase mb-0">Sign Up</h4>
                    </div>
                </div>

                <div class="row g-3">
                    <!-- Full Name -->
                    <div class="col-md-6">
                        <label class="form-label fw-semibold">Full Name</label>
                        <asp:TextBox ID="txtFullName" runat="server" CssClass="form-control" placeholder="Full Name"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvFullName" runat="server" ControlToValidate="txtFullName"
                            ErrorMessage="Full Name is required" CssClass="validator" ValidationGroup="RegisterUser"></asp:RequiredFieldValidator>
                    </div>

                    <!-- Email -->
                    <div class="col-md-6">
                        <label class="form-label fw-semibold">Email</label>
                        <asp:TextBox ID="txtEmail" runat="server" TextMode="Email" CssClass="form-control" placeholder="Email"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvEmail" runat="server" ControlToValidate="txtEmail"
                            ErrorMessage="Email is required" CssClass="validator" ValidationGroup="RegisterUser"></asp:RequiredFieldValidator>
                        <asp:RegularExpressionValidator ID="revEmail" runat="server" ControlToValidate="txtEmail"
                            ValidationExpression="^[a-zA-Z0-9._%+-]+@gmail\.com$"
                            ErrorMessage="Only Gmail addresses allowed" CssClass="validator" ValidationGroup="RegisterUser"></asp:RegularExpressionValidator>
                    </div>

                    <!-- Mobile -->
                    <div class="col-md-6">
                        <label class="form-label fw-semibold">Mobile No.</label>
                        <asp:TextBox ID="txtMobile" runat="server" CssClass="form-control" placeholder="Mobile" MaxLength="10"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvMobile" runat="server" ControlToValidate="txtMobile"
                            ErrorMessage="Mobile is required" CssClass="validator" ValidationGroup="RegisterUser"></asp:RequiredFieldValidator>
                        <asp:RegularExpressionValidator ID="revMobile" runat="server" ControlToValidate="txtMobile"
                            ValidationExpression="^[0-9]{10}$"
                            ErrorMessage="Enter valid 10-digit number" CssClass="validator" ValidationGroup="RegisterUser"></asp:RegularExpressionValidator>
                    </div>

                    <!-- Password -->
                    <div class="col-md-6">
                        <label class="form-label fw-semibold">Password</label>
                        <asp:TextBox ID="txtPassword" runat="server" TextMode="Password" CssClass="form-control" placeholder="Password"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvPassword" runat="server" ControlToValidate="txtPassword"
                            ErrorMessage="Password is required" CssClass="validator" ValidationGroup="RegisterUser"></asp:RequiredFieldValidator>
                        <asp:RegularExpressionValidator ID="revPassword" runat="server" ControlToValidate="txtPassword"
                            ValidationExpression="^(?=.*[A-Z])(?=.*\d)(?=.*[!@#$%^&*]).{8,}$"
                            ErrorMessage="Password must have 1 capital, 1 number, 1 special char, min 8 chars"
                            CssClass="validator" ValidationGroup="RegisterUser"></asp:RegularExpressionValidator>
                    </div>

                    <!-- Delivery Address -->
                    <div class="col-md-12">
                        <label class="form-label fw-semibold">Delivery Address</label>
                        <asp:TextBox ID="txtDeliveryAddress" runat="server" TextMode="MultiLine" Rows="2" CssClass="form-control" placeholder="Delivery Address"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvDelivery" runat="server" ControlToValidate="txtDeliveryAddress"
                            ErrorMessage="Delivery Address is required" CssClass="validator" ValidationGroup="RegisterUser"></asp:RequiredFieldValidator>
                    </div>

                    <!-- Profile Image -->
                    <div class="col-md-6">
                        <label class="form-label fw-semibold">Profile Picture</label>
                        <asp:FileUpload ID="fuProfile" runat="server" CssClass="form-control" onchange="previewImage(this)" />
                        <asp:RequiredFieldValidator ID="rfvProfile" runat="server" ControlToValidate="fuProfile"
                            ErrorMessage="Profile Picture is required" CssClass="validator" ValidationGroup="RegisterUser"></asp:RequiredFieldValidator>

                        <label class="form-label mt-2">Referral Code (optional)</label>
                        <asp:TextBox ID="txtReferralCode" runat="server" CssClass="form-control" placeholder="Referral Code"></asp:TextBox>
                    </div>

                    <div class="col-md-6">
                        <label class="form-label fw-semibold">Preview</label>
                        <asp:Image ID="imgPreview" runat="server" />
                    </div>

                    <!-- Terms -->
                <div class="col-md-12">
                    <div class="form-check">
                        <asp:CheckBox ID="chkTerms" runat="server" CssClass="form-check-input" />
                        <label class="form-check-label">I accept the Terms and Conditions</label>
                        <asp:CustomValidator ID="cvTerms" runat="server" ErrorMessage="You must accept Terms"
                            ValidationGroup="RegisterUser" ClientValidationFunction="validateTerms" CssClass="validator"></asp:CustomValidator>
                    </div>
                </div>
                       
                    </div>

                    <!-- Submit -->
                    <div class="col-md-12">
                        <asp:Button ID="btnRegister" runat="server" Text="Register" CssClass="btn btn-primary w-100"
                            OnClick="btnRegister_Click" ValidationGroup="RegisterUser" />
                    </div>
                        <div class="col-12 text-center mt-3">
    <span class="text-muted small me-2">Already have an account?</span>
    <a href="SignIn.aspx" class="text-dark fw-semibold small">Sign In</a>
</div>
                </div>

            </div>
    </form>

    <script type="text/javascript">
        function previewImage(input) {
            if (input.files && input.files[0]) {
                var img = document.getElementById('<%= imgPreview.ClientID %>');
                img.src = URL.createObjectURL(input.files[0]);
                img.style.display = 'block';
            }
        }

        function validateTerms(sender, args) {
            args.IsValid = document.getElementById('<%= chkTerms.ClientID %>').checked;
        }
    </script>
</body>
</html>
