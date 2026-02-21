using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class Admin_UserDirectory : System.Web.UI.Page
{
    DataObject obj = new DataObject();
    user u = new user();
    DataTable dt;

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!Page.IsPostBack)
        {
            // 🔒 Block caching so back button won't reopen the page after logout
            Response.Cache.SetCacheability(HttpCacheability.NoCache);
            Response.Cache.SetExpires(DateTime.UtcNow.AddHours(-1));
            Response.Cache.SetNoStore();

            // ✅ Session check
            if (Session["AdminId"] == null)
            {
                Response.Redirect("~/Admin/Login.aspx");
            }
            BindUsers();
        }
    }
    private void BindUsers()
    {
        dt = obj.ViewUsers(u);
        if (dt.Rows.Count > 0)
        {
            rptUsers.DataSource = dt;
            rptUsers.DataBind();

        }

        if (dt.Rows.Count <= 0)
        {
            rptUsers.DataSource = null;
            rptUsers.DataBind();

        }
    }
}