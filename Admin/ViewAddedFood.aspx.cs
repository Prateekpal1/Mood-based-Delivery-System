using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;

public partial class Admin_ViewAddedFood : System.Web.UI.Page
{
    DataObject obj = new DataObject();
    Food f = new Food();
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
            BindTableFoods();
            BindGridFoods();

                }
    }
    private void BindTableFoods()
    {
        dt = obj.ViewFood(f); // your method to get all foods
        if (dt != null && dt.Rows.Count > 0)
        {
            rptFood.DataSource = dt;
            rptFood.DataBind();

        }
        else
        {
            rptFood.DataSource = null;
            rptFood.DataBind();
        }
    }
    private void BindGridFoods()
    {
        dt = obj.ViewFood(f); // your method to get all foods
        if (dt != null && dt.Rows.Count > 0)
        {
            rptFoodsGrid.DataSource = dt;
            rptFoodsGrid.DataBind();

        }
        else
        {
            rptFoodsGrid.DataSource = null;
            rptFoodsGrid.DataBind();
        }
    }
}