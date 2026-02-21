using System;
using System.Data;
using System.IO;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Web;

public partial class Admin_manage_moods : System.Web.UI.Page
{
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
                Response.Redirect("~/SignIn.aspx");
            }

            ResetButtons();
            BindMoods();
        }
    }

    // ✅ Add Mood
    protected void btnAdd_Click(object sender, EventArgs e)
    {
        if (!Page.IsValid) return; // ✅ Add this line

        string strp = "";
        if (fuMoodImage.HasFile)
        {
            string folderPath = Server.MapPath("~/MoodImages/");
            if (!Directory.Exists(folderPath))
                Directory.CreateDirectory(folderPath);

            string fileName = Path.GetFileName(fuMoodImage.FileName);
            fuMoodImage.SaveAs(Path.Combine(folderPath, fileName));
            strp = "MoodImages/" + fileName;
        }

        a.MoodId = 0;
        a.MoodName = txtMoodName.Text.Trim();
        a.MoodImage = strp;
        a.Status = "Active";
        a.CreatedBy = "Admin";
        a.CreatedOn = DateTime.Now.ToString();
        a.QueryString = "I"; // Insert

        int i = obj.ManageMood(a);
        if (i > 0)
        {
            ClientScript.RegisterStartupScript(this.GetType(), "toast", "showToast('success', 'Mood Added Successfully')", true);
            ClearFields();
            BindMoods();
        }
        else
        {
            ClientScript.RegisterStartupScript(this.GetType(), "toast", "showToast('error', 'Mood Not Added')", true);
        }
    }

    // ✅ Update Mood
    protected void btnUpdate_Click(object sender, EventArgs e)
    {
        if (!Page.IsValid) return;

        string strp = "";
        if (fuMoodImage.HasFile)
        {
            string folderPath = Server.MapPath("~/MoodImages/");
            if (!Directory.Exists(folderPath))
                Directory.CreateDirectory(folderPath);

            string fileName = Path.GetFileName(fuMoodImage.FileName);
            fuMoodImage.SaveAs(Path.Combine(folderPath, fileName));
            strp = "MoodImages/" + fileName;
        }
        else
        {
            strp = Session["IMG1"] != null ? Session["IMG1"].ToString() : "";
        }

        a.MoodId = Convert.ToInt32(lblId.Text);
        a.MoodName = txtMoodName.Text.Trim();
        a.MoodImage = strp;
        a.QueryString = "U";

        i = obj.ManageMood(a);
        if (i > 0)
        {
            ClientScript.RegisterStartupScript(this.GetType(), "toast", "showToast('success', 'Food Updated Successfully')", true);
            ClearFields();
            BindMoods();
            ResetButtons();
        }
        else
        {
            ClientScript.RegisterStartupScript(this.GetType(), "toast", "showToast('error', 'Food Not Updated')", true);
        }
    }
    // ✅ Delete Mood
    protected void btnDelete_Click(object sender, EventArgs e)
    {
        LinkButton btn = (LinkButton)sender;
        int MoodId = Convert.ToInt32(btn.CommandArgument);
        a.MoodId = MoodId;
        a.QueryString = "D"; // Delete

        i = obj.ManageMood(a);
        if (i > 0)
        {
            ClientScript.RegisterStartupScript(this.GetType(), "toast", "showToast('success', 'Mood Deleted Successfully')", true);
            ClearFields();
            BindMoods();
        }
        else
        {
            ClientScript.RegisterStartupScript(this.GetType(), "toast", "showToast('error', 'Delete failed ❌')", true);
        }
    }

    // ✅ Cancel Button
    protected void btnCancel_Click(object sender, EventArgs e)
    {
        ClearFields();
        BindMoods();
        ResetButtons();
    }

    // ✅ Bind Mood List
    private void BindMoods()
    {
        dt = obj.ViewMood(a);
        if (dt != null && dt.Rows.Count > 0)
        {
            rptMood.DataSource = dt;
            rptMood.DataBind();

            // Update side info
            lblTotalMoods.Text = dt.Rows.Count.ToString();
            lblLastMood.Text = dt.Rows[0]["MoodName"].ToString();

        }
        else
        {
            rptMood.DataSource = null;
            rptMood.DataBind();
            lblTotalMoods.Text = "0";
            lblLastMood.Text = "-";
        }
    }

    // ✅ Clear Form
    public void ClearFields()
    {
        txtMoodName.Text = "";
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

    // ✅ JS Function for Edit or Delete (Called from Repeater)
    [System.Web.Services.WebMethod]
    public static string DeleteMood(int MoodId)
    {
        mood a = new mood();
        DataObject obj = new DataObject();
        a.MoodId = MoodId;
        a.Status = "InActive";
        a.QueryString = "D";
        int result = obj.ManageMood(a);
        return result > 0 ? "success" : "error";
    }

    protected void cvMoodImage_ServerValidate(object source, ServerValidateEventArgs args)
    {
        if (fuMoodImage.HasFile || !string.IsNullOrEmpty(Session["IMG1"].ToString()))
        {
            // Valid if file uploaded OR editing existing mood with image
            args.IsValid = true;
        }
        else
        {
            args.IsValid = false;
        }
    }


   protected void edit_Click(object sender, EventArgs e)
{
    LinkButton btn = (LinkButton)sender;
    int moodId = Convert.ToInt32(btn.CommandArgument);

    // Get mood by ID
    DataTable dt = obj.ViewMoodById(moodId);
    if (dt != null && dt.Rows.Count > 0)
    {
        var row = dt.Rows[0];
        lblId.Text = moodId.ToString();
        txtMoodName.Text = row["MoodName"].ToString();
        Session["IMG1"] = row["MoodImage"].ToString(); // store existing image if needed

        // Toggle buttons
        btnAdd.Visible = false;
        btnUpdate.Visible = true;
        btnCancel.Visible = true;
    }
}

}
