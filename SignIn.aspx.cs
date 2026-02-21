using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using AjaxControlToolkit.HTMLEditor.ToolbarButton;

public partial class SignIn : System.Web.UI.Page
{
    DataObject obj = new DataObject();
    Admin a = new Admin();
    DataTable dt;

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            // Check if cookies exist → auto-fill login
            if (Request.Cookies["EmailId"] != null && Request.Cookies["Password"] != null)
            {
                txtEmail.Text = Request.Cookies["EmailId"].Value;
                txtPassword.Attributes["value"] = Request.Cookies["Password"].Value; // Password field
                chkRemember.Checked = true;
            }
        }
    }

    protected void btnSignIn_Click(object sender, EventArgs e)
    {
        // Use local variables from TextBoxes
        string email = txtEmail.Text.Trim();
        string password = txtPassword.Text.Trim();

        // Your login check (example)
        DataTable dt = obj.AdminLogin(new Admin { EmailId = email, Password = password });

        if (dt.Rows.Count > 0)
        {
            // Login success → set session
            Session["AdminId"] = dt.Rows[0]["AdminId"].ToString();

            // Handle Remember Me
            if (chkRemember.Checked)
            {
                // Create cookies for email + password
                HttpCookie emailCookie = new HttpCookie("EmailId", email);
                HttpCookie passCookie = new HttpCookie("Password", password);

                // Set expiry 2 days
                emailCookie.Expires = DateTime.Now.AddDays(2);
                passCookie.Expires = DateTime.Now.AddDays(2);

                Response.Cookies.Add(emailCookie);
                Response.Cookies.Add(passCookie);
            }
            else
            {
                // Delete cookies if unchecked
                if (Request.Cookies["EmailId"] != null)
                {
                    Response.Cookies["EmailId"].Expires = DateTime.Now.AddDays(-1);
                }
                if (Request.Cookies["Password"] != null)
                {
                    Response.Cookies["Password"].Expires = DateTime.Now.AddDays(-1);
                }
            }

            string successScript = @"
Swal.fire({
    icon: 'success',                     // Success icon
    iconColor: '#27ae60',                // Green color for success
    title: 'Welcome Back!',              // Heading/title
    text: 'You have successfully logged in. Redirecting to your dashboard...', // Text below heading
    background: '#fff8f0',               // Light cream background (food theme)
    color: '#333',                        // Text color
    showConfirmButton: false,             // No confirm button
    timer: 2000,                          // Auto close after 2 seconds
    timerProgressBar: true,
    backdrop: `
        rgba(0,0,0,0.3)
        left top
        no-repeat
    `
}).then(() => {
    window.location='Admin/Dashboard.aspx';  // Redirect to dashboard after alert
});
";
            ScriptManager.RegisterStartupScript(UpdatePanel1, UpdatePanel1.GetType(), "LoginSuccess", successScript, true);
        }
        else
        {
            // SweetAlert2 error
            string script = @"
Swal.fire({
    title: 'Oops! Login Failed',
    text: 'Email or Password is incorrect. Please check and try again.',
    icon: 'error',
    iconColor: '#e74c3c',
    confirmButtonText: 'Try Again',
    confirmButtonColor: '#ff6f61',
    background: '#fff8f5',
    color: '#333',
    showCloseButton: true,
    showCancelButton: false,
    timer: 5000,
    timerProgressBar: true,
    backdrop: `
        rgba(0,0,0,0.4)
        left top
        no-repeat
    `
});
";

            ScriptManager.RegisterStartupScript(UpdatePanel1, UpdatePanel1.GetType(), "LoginFailed", script, true);
        }
    }
}
