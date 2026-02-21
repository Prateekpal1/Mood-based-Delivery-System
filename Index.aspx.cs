using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class Index : System.Web.UI.Page
{
    // Assuming your data access class is called DataObject
    DataObject obj = new DataObject();
    mood a = new mood();
    Food f = new Food();
    DataTable dt, dt1;
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!Page.IsPostBack)
        {
            BindData();
            BindDishes();
        }
    }

    public void BindData()
    {
        dt = obj.ViewMood(a);
        if (dt.Rows.Count > 0)
        {
            rptCategories.DataSource = dt;
            rptCategories.DataBind();
        }

        if (dt.Rows.Count <= 0)
        {
            rptCategories.DataSource = null;
            rptCategories.DataBind();

        }

    }
    private void BindDishes()
    {
        // Example: you can set current mood dynamically
        dt1 = obj.ViewFood(f);

        if (dt1 != null && dt1.Rows.Count > 0)
        {
            rptDishes.DataSource = dt1;
            rptDishes.DataBind();
        }
    }
}
