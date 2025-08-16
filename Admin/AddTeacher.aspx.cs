using System;
using System.Data.SqlClient;

public partial class Admin_AddTeacher : System.Web.UI.Page
{
    protected void Add_Click(object sender, EventArgs e)
    {
        var email = txtEmail.Text.Trim();
        var pass = txtPass.Text.Trim();
        var name = txtName.Text.Trim();
        var dept = txtDept.Text.Trim();

        var existing = Db.ExecScalar("SELECT COUNT(1) FROM Users WHERE Email=@e", new SqlParameter("@e", email));
        if (Convert.ToInt32(existing) > 0)
        {
            litMsg.Text = "<p class='error'>Email already exists</p>";
            return;
        }

        Db.ExecNonQuery("INSERT INTO Users(Email,PasswordHash,Role) VALUES(@e,@p,'Teacher')",
            new SqlParameter("@e", email),
            new SqlParameter("@p", pass));

        int userId = Convert.ToInt32(Db.ExecScalar("SELECT Id FROM Users WHERE Email=@e", new SqlParameter("@e", email)));

        Db.ExecNonQuery("INSERT INTO Teachers(UserId, FullName, Department) VALUES(@u,@n,@d)",
            new SqlParameter("@u", userId),
            new SqlParameter("@n", name),
            new SqlParameter("@d", dept));

        litMsg.Text = "<p class='success'>Teacher added.</p>";
    }
}
