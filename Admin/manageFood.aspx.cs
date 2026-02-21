using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.EnterpriseServices;
using System.IO;
public partial class Admin_manageFood : System.Web.UI.Page
{
    Food f = new Food();
    mood a = new mood();
    DataObject obj = new DataObject();
    DataTable dt;
    int i;
    string strp;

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

            ResetButtons();
            BindMoodDropdown();
            BindFoods();
        }
    }

    // ✅ Add Food
    protected void btnAdd_Click(object sender, EventArgs e)
    {
        if (!Page.IsValid) return;

        string strp = "";
        if (fuFoodImage.HasFile)
        {
            string folderPath = Server.MapPath("~/FoodImages/");
            if (!Directory.Exists(folderPath))
                Directory.CreateDirectory(folderPath);

            string fileName = Path.GetFileName(fuFoodImage.FileName);
            fuFoodImage.SaveAs(Path.Combine(folderPath, fileName));
            strp = "FoodImages/" + fileName;
        }

        f.FoodId = 0;
        f.MoodId = Convert.ToInt32(ddlMood.SelectedValue);
        f.FoodName = txtFoodName.Text.Trim();
        f.FoodImage = strp;
        f.Time = txtTime.Text.Trim();
        f.Quantity = txtQuantity.Text.Trim();
        f.Price = Convert.ToDecimal(txtPrice.Text);
        f.Discount = Convert.ToDecimal(txtDiscount.Text);
        f.CreatedBy = "Admin";
        f.CreatedOn = DateTime.Now.ToString();
        f.QueryType = "I";

        i = obj.ManageFood(f);
        if (i > 0)
        {
            ClientScript.RegisterStartupScript(this.GetType(), "toast", "showToast('success', 'Food Added Successfully')", true);
            ClearFields();
            BindFoods();
        }
        else
        {
            ClientScript.RegisterStartupScript(this.GetType(), "toast", "showToast('error', 'Food Not Added')", true);
        }
    }

    // ✅ Update Food
    protected void btnUpdate_Click(object sender, EventArgs e)
    {
        if (!Page.IsValid) return;

        string strp = "";
        if (fuFoodImage.HasFile)
        {
            string folderPath = Server.MapPath("~/FoodImages/");
            if (!Directory.Exists(folderPath))
                Directory.CreateDirectory(folderPath);

            string fileName = Path.GetFileName(fuFoodImage.FileName);
            fuFoodImage.SaveAs(Path.Combine(folderPath, fileName));
            strp = "FoodImages/" + fileName;
        }
        else
        {
            strp = Session["IMG1"] != null ? Session["IMG1"].ToString() : "";
        }

        f.FoodId = Convert.ToInt32(lblId.Text);
        f.MoodId = Convert.ToInt32(ddlMood.SelectedValue);
        f.FoodName = txtFoodName.Text.Trim();
        f.FoodImage = strp;
        f.Time = txtTime.Text.Trim();
        f.Quantity = txtQuantity.Text.Trim();
        f.Price = Convert.ToDecimal(txtPrice.Text);
        f.Discount = Convert.ToDecimal(txtDiscount.Text);
        f.QueryType = "U";

        i = obj.ManageFood(f);
        if (i > 0)
        {
            ClientScript.RegisterStartupScript(this.GetType(), "toast", "showToast('success', 'Food Updated Successfully')", true);
            ClearFields();
            BindFoods();
            ResetButtons();
        }
        else
        {
            ClientScript.RegisterStartupScript(this.GetType(), "toast", "showToast('error', 'Food Not Updated')", true);
        }
    }

    // ✅ Delete Food
    protected void btnDelete_Click(object sender, EventArgs e)
    {
        LinkButton btn = (LinkButton)sender;
        int FoodId = Convert.ToInt32(btn.CommandArgument);

        f.FoodId = FoodId;
        f.QueryType = "D";

        i = obj.ManageFood(f);
        if (i > 0)
        {
            ClientScript.RegisterStartupScript(this.GetType(), "toast", "showToast('success', 'Food Deleted Successfully')", true);
            ClearFields();
            BindFoods();
        }
        else
        {
            ClientScript.RegisterStartupScript(this.GetType(), "toast", "showToast('error', 'Delete failed ❌')", true);
        }
    }

    // ✅ Cancel Button
    protected void btnCancel_Click(object sender, EventArgs e)
    {
        ClearFields();
        BindFoods();
        ResetButtons();
    }

    // ✅ Bind Mood Dropdown
    private void BindMoodDropdown()
    {
        mood m = new mood();
        DataTable dtMood = obj.ViewMood(a); 
        if (dtMood != null && dtMood.Rows.Count > 0)
        {
            ddlMood.DataSource = dtMood;
            ddlMood.DataTextField = "MoodName";
            ddlMood.DataValueField = "MoodId";
            ddlMood.DataBind();
        }
        ddlMood.Items.Insert(0, new ListItem("-- Select Mood --", ""));
    }

    // ✅ Bind Food List
    private void BindFoods()
    {
        dt = obj.ViewFood(f); // your method to get all foods
        if (dt != null && dt.Rows.Count > 0)
        {
            rptFood.DataSource = dt;
            rptFood.DataBind();

            lblTotalFoods.Text = dt.Rows.Count.ToString();
            lblLastFood.Text = dt.Rows[0]["FoodName"].ToString();
        }
        else
        {
            rptFood.DataSource = null;
            rptFood.DataBind();
            lblTotalFoods.Text = "0";
            lblLastFood.Text = "-";
        }
    }

    // ✅ Clear Form
    public void ClearFields()
    {
        txtFoodName.Text = "";
        txtTime.Text = "";
        txtQuantity.Text = "";
        txtPrice.Text = "";
        txtDiscount.Text = "";
        ddlMood.SelectedIndex = 0;
        lblId.Text = "";
        Session["IMG1"] = null;
    }

    // ✅ Reset Button Visibility
    void ResetButtons()
    {
        btnAdd.Visible = true;
        btnCancel.Visible = false;
        btnUpdate.Visible = false;
    }

    // ✅ JS Function for Delete (optional)
    [System.Web.Services.WebMethod]
    public static string DeleteFood(int FoodId)
    {
        Food f = new Food();
        DataObject obj = new DataObject();
        f.FoodId = FoodId;
        f.QueryType = "D";
        int result = obj.ManageFood(f);
        return result > 0 ? "success" : "error";
    }

    protected void cvFoodImage_ServerValidate(object source, ServerValidateEventArgs args)
    {
        if (fuFoodImage.HasFile || (Session["IMG1"] != null && Session["IMG1"].ToString() != ""))
        {
            args.IsValid = true;
        }
        else
        {
            args.IsValid = false;
        }
    }

    // ✅ Edit Click
    protected void edit_Click(object sender, EventArgs e)
    {
        LinkButton btn = (LinkButton)sender;
        int FoodId = Convert.ToInt32(btn.CommandArgument);

        // Get mood by ID
        DataTable dt = obj.ViewFoodById(FoodId);
    if (dt != null && dt.Rows.Count > 0)
        {
            var row = dt.Rows[0];
            lblId.Text = dt.Rows[0]["FoodId"].ToString();
            txtFoodName.Text = dt.Rows[0]["FoodName"].ToString();
            txtTime.Text = dt.Rows[0]["Time"].ToString();
            txtQuantity.Text = dt.Rows[0]["Quantity"].ToString();
            txtPrice.Text = dt.Rows[0]["Price"].ToString();
            txtDiscount.Text = dt.Rows[0]["Discount"].ToString();
            ddlMood.SelectedValue = dt.Rows[0]["MoodId"].ToString();
            Session["IMG1"] = dt.Rows[0]["FoodImage"].ToString();

            ResetButtons();
            btnAdd.Visible = false;
            btnUpdate.Visible = true;
            btnCancel.Visible = true;
        }
    }
}
