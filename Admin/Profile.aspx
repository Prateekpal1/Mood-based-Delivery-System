<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/Dashboard.master" AutoEventWireup="true" CodeFile="Profile.aspx.cs" Inherits="Admin_Profile" %>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server"> 
<!-- CSS -->
<style>
    .position-relative {
        position: relative;
    }
    .eye-toggle {
        position: absolute;
        top: 50%;
        right: 12px;
        transform: translateY(-50%);
        cursor: pointer;
        font-size: 18px;
        color: #555;
    }
</style>
       <div class="content-body">
    <div class="container mt-5">

    <div class="row page-titles">
        <ol class="breadcrumb">
            <div class="d-flex flex-column">
                <li class="breadcrumb-item active">
                    <a href="javascript:void(0)">Admin Profile</a>
                </li>
                <p class="text-muted mb-0">
                    This section displays Admin with their profile details and status.
                </p>
            </div>
        </ol>
    </div>

    <div class="row">
        <!-- LEFT: Change Password -->
        <div class="col-md-4">
            <div class="card text-center p-3 shadow-sm">
                <!-- Profile Image -->
                <asp:Image ID="imgProfile" runat="server" CssClass="rounded-circle mx-auto d-block mb-3"
                    Width="200" Height="200" ImageUrl="images/no-img-avatar.png" />
                <h4><asp:Label ID="lblAdminName" runat="server" Text="Admin Name"></asp:Label></h4>
                <p class="text-muted">Administrator</p>

                <!-- File Upload with Preview -->
                <asp:FileUpload ID="fuProfile" runat="server" CssClass="form-control mb-3"
                    onchange="previewImage(this);" />

                <!-- Change Password Section -->
                <h5 class="mt-3">Change Password</h5>

                <div class="form-group position-relative mb-2">
                    <asp:TextBox ID="txtOldPassword" runat="server" CssClass="form-control"
                        ClientIDMode="Static" TextMode="Password" placeholder="Old Password"></asp:TextBox>
                    <i class="bi bi-eye eye-toggle" onclick="togglePassword('txtOldPassword', this)"></i>
                    <asp:Label ID="lblOldError" runat="server" CssClass="text-danger small d-block"></asp:Label>
                </div>

                <div class="form-group position-relative mb-2">
                    <asp:TextBox ID="txtNewPassword" runat="server" CssClass="form-control"
                        ClientIDMode="Static" TextMode="Password" placeholder="New Password"></asp:TextBox>
                    <i class="bi bi-eye eye-toggle" onclick="togglePassword('txtNewPassword', this)"></i>
                    <asp:Label ID="lblNewError" runat="server" CssClass="text-danger small d-block"></asp:Label>
                </div>

                <div class="form-group position-relative mb-3">
                    <asp:TextBox ID="txtConfirmPassword" runat="server" CssClass="form-control"
                        ClientIDMode="Static" TextMode="Password" placeholder="Confirm Password"></asp:TextBox>
                    <i class="bi bi-eye eye-toggle" onclick="togglePassword('txtConfirmPassword', this)"></i>
                    <asp:Label ID="lblConfirmError" runat="server" CssClass="text-danger small d-block"></asp:Label>
                </div>

                <!-- Independent Button for Password Change -->
                <asp:Button ID="btnChangePassword" runat="server" Text="Change Password"
                    CssClass="btn btn-primary w-100" ValidationGroup="ChangePassword"
                    OnClick="btnChangePassword_Click" />
            </div>
        </div>

        <!-- RIGHT: Update Profile -->
        <div class="col-md-8">
            <div class="card p-4 shadow-sm">
                <h5 class="mb-3">Account Details</h5>

                <div class="row mb-3">
                    <div class="col-md-6">
                        <label class="form-label">Admin Name</label>
                        <asp:TextBox ID="txtAdminName" runat="server" ValidationGroup="ProfileUpdate"
                            CssClass="form-control" />
                    </div>
                    <div class="col-md-6">
                        <label class="form-label">Email</label>
                        <asp:TextBox ID="txtEmail" runat="server" ValidationGroup="ProfileUpdate"
                            CssClass="form-control" TextMode="Email" />
                    </div>
                </div>

                <div class="row mb-3">
                    <div class="col-md-6">
                        <label class="form-label">Mobile No</label>
                        <asp:TextBox ID="txtMobile" runat="server" ValidationGroup="ProfileUpdate"
                            CssClass="form-control" />
                    </div>
                    <div class="col-md-6">
                        <label class="form-label">Password</label>
                        <asp:TextBox ID="txtPassword" runat="server" ValidationGroup="ProfileUpdate"
                            CssClass="form-control" TextMode="Password" />
                    </div>
                </div>

                <div class="mb-3">
                    <label class="form-label">Address</label>
                    <asp:TextBox ID="txtAddress" runat="server" ValidationGroup="ProfileUpdate"
                        CssClass="form-control" TextMode="MultiLine" Rows="2" Style="height:70px;" />
                </div>

            </div>
        </div>
    </div>

</div>

           </div>

<!-- JS -->
<script type="text/javascript">
    function togglePassword(fieldId, icon) {
        var field = document.getElementById(fieldId);
        if (field.type === "password") {
            field.type = "text";
            icon.classList.remove("bi-eye");
            icon.classList.add("bi-eye-slash");
        } else {
            field.type = "password";
            icon.classList.remove("bi-eye-slash");
            icon.classList.add("bi-eye");
        }
    }

    function previewImage(input) {
        if (input.files && input.files[0]) {
            var reader = new FileReader();
            reader.onload = function (e) {
                document.getElementById("<%= imgProfile.ClientID %>").src = e.target.result;
            }
            reader.readAsDataURL(input.files[0]);
        }
    }
</script>
 <script>
     // ✅ New Password validation (Old = New नहीं होना चाहिए)
     document.getElementById("txtNewPassword").addEventListener("keyup", function () {
         var oldPass = document.getElementById("txtOldPassword").value;
         var newPass = document.getElementById("txtNewPassword").value;
         var lblNewError = document.getElementById("<%= lblNewError.ClientID %>");

        if (newPass.length > 0 && oldPass === newPass) {
            lblNewError.innerText = "Old and New password cannot be same.";
        } else {
            lblNewError.innerText = "";
        }
    });

    // ✅ Confirm Password validation (Confirm = New होना चाहिए)
    document.getElementById("txtConfirmPassword").addEventListener("keyup", function () {
        var newPass = document.getElementById("txtNewPassword").value;
        var confirmPass = document.getElementById("txtConfirmPassword").value;
        var lblConfirmError = document.getElementById("<%= lblConfirmError.ClientID %>");

        if (confirmPass.length > 0 && newPass !== confirmPass) {
            lblConfirmError.innerText = "Confirm password must match new password.";
        } else {
            lblConfirmError.innerText = "";
        }
    });
 </script>
    <script>
        // Password show/hide toggle
        function togglePassword(fieldId, icon) {
            var field = document.getElementById(fieldId);
            if (field.type === "password") {
                field.type = "text";
                icon.classList.remove("bi-eye");
                icon.classList.add("bi-eye-slash");
            } else {
                field.type = "password";
                icon.classList.remove("bi-eye-slash");
                icon.classList.add("bi-eye");
            }
        }

        // Validation function
        function validatePasswordForm() {
            var oldPass = document.getElementById("txtOldPassword").value.trim();
            var newPass = document.getElementById("txtNewPassword").value.trim();
            var confirmPass = document.getElementById("txtConfirmPassword").value.trim();

            var lblOldError = document.getElementById("<%= lblOldError.ClientID %>");
        var lblNewError = document.getElementById("<%= lblNewError.ClientID %>");
        var lblConfirmError = document.getElementById("<%= lblConfirmError.ClientID %>");

        // Reset error messages
        lblOldError.innerText = "";
        lblNewError.innerText = "";
        lblConfirmError.innerText = "";

        let isValid = true;

        // 1️⃣ Check all fields filled
        if (oldPass === "" || newPass === "" || confirmPass === "") {
            if (oldPass === "") lblOldError.innerText = "Old password is required.";
            if (newPass === "") lblNewError.innerText = "New password is required.";
            if (confirmPass === "") lblConfirmError.innerText = "Confirm password is required.";
            isValid = false;
        }

        // 2️⃣ Old ≠ New
        if (oldPass !== "" && newPass !== "" && oldPass === newPass) {
            lblNewError.innerText = "New password cannot be same as old password.";
            isValid = false;
        }

        // 3️⃣ Confirm = New
        if (newPass !== "" && confirmPass !== "" && newPass !== confirmPass) {
            lblConfirmError.innerText = "Confirm password must match new password.";
            isValid = false;
        }

        return isValid;
    }

    // Attach validation to button click
    document.getElementById("<%= btnChangePassword.ClientID %>").addEventListener("click", function (e) {
            if (!validatePasswordForm()) {
                e.preventDefault(); // stop server postback if validation fails
            }
        });

        // Optional: real-time validation on keyup
        document.getElementById("txtNewPassword").addEventListener("keyup", validatePasswordForm);
        document.getElementById("txtConfirmPassword").addEventListener("keyup", validatePasswordForm);
        document.getElementById("txtOldPassword").addEventListener("keyup", validatePasswordForm);
    </script>

</asp:Content>