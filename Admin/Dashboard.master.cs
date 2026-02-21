using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class Admin_Dashboard : System.Web.UI.MasterPage
{
    Admin a = new Admin();
    DataObject obj = new DataObject();
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!Page.IsPostBack)
        {
            if (Session["AdminId"] != null)
            {
                int adminID = Convert.ToInt32(Session["AdminId"]);
                DataTable dtAdmin = obj.GetAdminByID(adminID);

                if (dtAdmin.Rows.Count > 0)
                {
                    lblAdmin.InnerText = dtAdmin.Rows[0]["EmailId"].ToString();

                    string profilePath = dtAdmin.Rows[0]["Profile"].ToString();// e.g., images/banner-img/pic-2.jpg

                    // Check if path is not empty
                    if (!string.IsNullOrEmpty(profilePath))
                    {
                        imgAdmin.Src = ResolveUrl("~/Admin/" + profilePath); // sets the <img src="...">
                    }
                    else
                    {
                        imgAdmin.Src = ResolveUrl("~/Admin/images/no-img-avatar.png");
                    }
                }
            }
            else
            {
                Response.Redirect("~/Signin.aspx");
                return;
            }
        }
    }


    protected void lnkLogout_Click(object sender, EventArgs e)
    {
        // Clear session
        Session.Clear();
        Session.Abandon();

        // Optional: clear authentication cookie
        if (Request.Cookies["AdminId"] != null)
        {
            HttpCookie cookie = new HttpCookie("AdminId", "");
            cookie.Expires = DateTime.Now.AddDays(-1);
            Response.Cookies.Add(cookie);
        }

        // Redirect to login page
        Response.Redirect("~/SignIn.aspx");
    }
}
