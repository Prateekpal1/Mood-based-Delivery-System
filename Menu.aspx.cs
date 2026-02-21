using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class Menu : System.Web.UI.Page
{
    DataObject obj = new DataObject();
    Food f = new Food();
    mood a = new mood();
    DataTable dt, dt1;
    protected void Page_Load(object sender, EventArgs e)
    {
        BindDishes();
        MoodCategory();
    }
    private void BindDishes()
    {
        // Example: you can set current mood dynamically
        dt = obj.ViewFood(f);

        if (dt != null && dt.Rows.Count > 0)
        {
            rptDishes.DataSource = dt;
            rptDishes.DataBind();
        }
    }
  private void MoodCategory()
{
    // Example: you can set current mood dynamically
    dt1 = obj.ViewMood(a);

    if (dt1 != null && dt1.Rows.Count > 0)
    {
        rptCategory.DataSource = dt1;
        rptCategory.DataBind();

    }
}
  protected void rptCategory_ItemDataBound(object sender, RepeaterItemEventArgs e)
  {
      // Only process data rows, not header/footer
      if (e.Item.ItemType == ListItemType.Item || e.Item.ItemType == ListItemType.AlternatingItem)
      {
          // Find the label inside this item
          Label lblFoodCount = (Label)e.Item.FindControl("lblFoodCount");

          // Get MoodId from the current DataItem
          DataRowView row = (DataRowView)e.Item.DataItem;
          int moodId = Convert.ToInt32(row["MoodId"]);

          // Call method to get food count for this mood
          int count = obj.ViewFoodByMoodId(moodId); // <-- you need to create this method

          // Set label text
          lblFoodCount.Text = count.ToString();
      }
  }



}