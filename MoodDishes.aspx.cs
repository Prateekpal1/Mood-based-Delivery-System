using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
public partial class MoodDishes : System.Web.UI.Page
{
    // Assuming your data access class is called DataObject
    DataObject obj = new DataObject();
    mood a = new mood();
    DataTable dt1;
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!Page.IsPostBack)
        {
            BindDishes();
        }
    }
    private void BindDishes()
    {
        int MoodId = Convert.ToInt32(Request.QueryString["Dishes"]);
        // Example: you can set current mood dynamically
        dt1 = obj.ViewFoodByMoodId(MoodId);

        if (dt1 != null && dt1.Rows.Count > 0)
        {
            rptDishes.DataSource = dt1;
            rptDishes.DataBind();
        }
    }
}