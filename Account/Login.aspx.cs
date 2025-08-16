using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.Security;

public partial class Account_Login : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (User != null && User.Identity != null && User.Identity.IsAuthenticated)
            Response.Redirect("~/Default.aspx");
    }

    protected void Login_Click(object sender, EventArgs e)
    {
        var email = txtEmail.Text.Trim();
        var pass = txtPass.Text.Trim();

        var dt = Db.Query("SELECT * FROM Users WHERE Email=@e AND PasswordHash=@p",
            new SqlParameter("@e", email),
            new SqlParameter("@p", pass));

        if (dt.Rows.Count == 1)
        {
            FormsAuthentication.SetAuthCookie(email, true);
            Response.Redirect("~/Default.aspx");
        }
        else
        {
            litMsg.Text = "<p class='error'>Invalid credentials</p>";
        }
    }
}
