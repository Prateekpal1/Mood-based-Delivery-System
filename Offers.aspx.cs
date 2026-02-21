using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;

public partial class Offers : System.Web.UI.Page
{
    DataObject obj = new DataObject();
    Food f = new Food();
    DataTable dt;

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            BindComboOffers();
        }
    }

    private void BindComboOffers()
    {
        dt = obj.ViewFood(f); // Fetch combos from DB

        if (dt != null && dt.Rows.Count > 0)
        {
            rptCombos.DataSource = dt;
            rptCombos.DataBind();
        }
    }

    // ✅ Keep this OUTSIDE BindComboOffers()
    protected string GetDiscountPercent(object originalPrice, object discountPrice)
    {
        try
        {
            decimal original = Convert.ToDecimal(originalPrice);
            decimal discount = Convert.ToDecimal(discountPrice);

            if (original > 0 && discount < original)
            {
                decimal percent = ((original - discount) / original) * 100;
                return Math.Round(percent, 0) + "%";
            }
            else
            {
                return "0%";
            }
        }
        catch
        {
            return "0%";
        }
    }
}
