using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class Admin_ViewMoods : System.Web.UI.Page
{
    DataObject obj = new DataObject();
    mood a = new mood();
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
            BindMoodTable();
        }
    }
    private void BindMoodTable()
    {
        DataTable dt = obj.ViewMood(a); // Make sure your obj/ViewMood returns MoodName, MoodImage, Status
        if (dt != null && dt.Rows.Count > 0)
        {
            rptMoodTable.DataSource = dt;
            rptMoodTable.DataBind();

            lblTotalMoods.Text = dt.Rows.Count.ToString();
            lblLastMood.Text = dt.Rows[0]["MoodName"].ToString();
        }
        else
        {
            rptMoodTable.DataSource = null;
            rptMoodTable.DataBind();
            lblTotalMoods.Text = "0";
            lblLastMood.Text = "-";
        }
    }

}