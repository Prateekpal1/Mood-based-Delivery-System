using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;

public partial class Admin_Profile : System.Web.UI.Page
{
    Admin a = new Admin();
    DataObject obj = new DataObject();
    DataTable dt;
    int i;
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!Page.IsPostBack)
        {
            // 🔒 Block caching so back button won't reopen the page after logout
            Response.Cache.SetCacheability(HttpCacheability.NoCache);
            Response.Cache.SetExpires(DateTime.UtcNow.AddHours(-1));
            Response.Cache.SetNoStore();
            if (Session["AdminId"] != null)
            {
                int AdminId = Convert.ToInt32(Session["AdminId"]);
                LoadAdminDetails(AdminId);
            }
            else
            {
                // If session expired → redirect to login page
                Response.Redirect("~/Admin/Login.aspx");
            }
        }

    }

    private void LoadAdminDetails(int AdminId)
    {
        dt = obj.GetAdminByID(AdminId);  // call your DataObject method

        if (dt != null && dt.Rows.Count > 0)
        {
            txtAdminName.Text = dt.Rows[0]["AdminName"].ToString();
            txtEmail.Text = dt.Rows[0]["EmailId"].ToString();
            txtMobile.Text = dt.Rows[0]["MobileNo"].ToString();
            txtPassword.Text = dt.Rows[0]["Password"].ToString();
            txtAddress.Text = dt.Rows[0]["Address"].ToString();
        }
    }


    protected void btnChangePassword_Click(object sender, EventArgs e)
    {
        if (Session["AdminId"] == null)
        {
            Response.Write("<script>alert('Session expired. Please login again.')</script>");
            return;
        }

        a.AdminId = Convert.ToInt32(Session["AdminId"]);
        a.Password = txtConfirmPassword.Text;
        i = obj.ChangeAdminPassword(a);

        if (i > 0)
        {
            Session.Abandon();
            string script = @"
        const Toast = Swal.mixin({
            toast: true,
            position: 'top-end',
            showConfirmButton: false,
            timer: 3000,
            timerProgressBar: true,
            didOpen: (toast) => {
                toast.addEventListener('mouseenter', Swal.stopTimer);
                toast.addEventListener('mouseleave', Swal.resumeTimer);
            }
        });
        Toast.fire({
            icon: 'success',
            title: 'Password Updated Successfully'
        }).then(()=>{ window.location='../Admin/SignIn.aspx'; });
    ";

            ClientScript.RegisterStartupScript(this.GetType(), "toast", script, true);
        }
        else
        {
            string script = @"
        const Toast = Swal.mixin({
            toast: true,
            position: 'top-end',
            showConfirmButton: false,
            timer: 3000,
            timerProgressBar: true,
            didOpen: (toast) => {
                toast.addEventListener('mouseenter', Swal.stopTimer);
                toast.addEventListener('mouseleave', Swal.resumeTimer);
            }
        });
        Toast.fire({
            icon: 'error',
            title: 'Password Not Updated'
        });
    ";
            ClientScript.RegisterStartupScript(this.GetType(), "toast", script, true);
        }

    }



}