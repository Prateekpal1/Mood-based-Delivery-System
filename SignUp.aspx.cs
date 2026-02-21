using System;
using System.Data;
using System.IO;
using System.Web.UI;

public partial class SignUp : System.Web.UI.Page
{
    user u = new user();
    DataObject obj = new DataObject();
    int i;
    string strp;

    protected void Page_Load(object sender, EventArgs e)
    {
        
        if (!IsPostBack)
        {
            // FileUpload requires full postback, no UpdatePanel used
        }
    }

    protected void btnRegister_Click(object sender, EventArgs e)
    {
        // Terms validation
        if (!chkTerms.Checked)
        {
            cvTerms.IsValid = false;
            return;
        }

        strp = string.Empty;

        // File upload
        if (fuProfile.HasFile)
        {
            string folderPath = Server.MapPath("~/UserImages/");
            if (!Directory.Exists(folderPath))
                Directory.CreateDirectory(folderPath);

            string ext = Path.GetExtension(fuProfile.FileName);
            string fileName = Guid.NewGuid().ToString() + ext;
            string savePath = Path.Combine(folderPath, fileName);
            fuProfile.SaveAs(savePath);

            strp = "UserImages/" + fileName;
        }
        else
        {
            ClientScript.RegisterStartupScript(this.GetType(), "toast", "alert('Please upload profile picture');", true);
            return;
        }

        // Assign user data
        u.UserID = 0;
        u.FullName = txtFullName.Text.Trim();
        u.Email = txtEmail.Text.Trim();
        u.Mobile = txtMobile.Text.Trim();
        u.Password = txtPassword.Text.Trim();
        u.DeliveryAddress = txtDeliveryAddress.Text.Trim();
        u.Profile = strp;
        u.ReferralCode = txtReferralCode.Text.Trim();
        u.CreatedBy = "User";
        u.CreatedOn = DateTime.Now.ToString("dd MMM yyyy HH:mm");
        u.QueryString = "I"; // Insert

        i = obj.ManageUser(u);

        if (i > 0)
        {
            ClientScript.RegisterStartupScript(this.GetType(), "toast",
                "alert('User registered successfully'); window.location='Index.aspx';", true);

            ClearFields();
        }

        else
        {
            ClientScript.RegisterStartupScript(this.GetType(), "toast", "alert('Registration failed');", true);
        }
    }

    public void ClearFields()
    {
        txtFullName.Text = txtEmail.Text = txtMobile.Text = txtPassword.Text = txtDeliveryAddress.Text = txtReferralCode.Text = string.Empty;
        chkTerms.Checked = false;
        imgPreview.ImageUrl = string.Empty;
        imgPreview.Style["display"] = "none";
    }
}
