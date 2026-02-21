using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;

public partial class Index : System.Web.UI.MasterPage
{
    DataObject obj = new DataObject();
    mood a = new mood();
    DataTable dt;

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            BindMoods();
        }
    }

    private void BindMoods()
    {
        dt = obj.ViewMood(a); // Fetch moods from DB
        if (dt != null && dt.Rows.Count > 0)
        {
            rptMoods.DataSource = dt;
            rptMoods.DataBind();
        }
    }
}
