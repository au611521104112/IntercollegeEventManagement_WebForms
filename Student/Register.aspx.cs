using System;
using System.Data;
using System.Data.SqlClient;

public partial class Student_Register : System.Web.UI.Page
{
    protected void Create_Click(object sender, EventArgs e)
    {
        var email = txtEmail.Text.Trim();
        var pass = txtPass.Text.Trim();
        var name = txtName.Text.Trim();
        var roll = txtRoll.Text.Trim();
        var year = txtYear.Text.Trim();

        var existing = Db.ExecScalar("SELECT COUNT(1) FROM Users WHERE Email=@e", new SqlParameter("@e", email));
        if (Convert.ToInt32(existing) > 0)
        {
            litMsg.Text = "<p class='error'>Email already exists</p>";
            return;
        }

        Db.ExecNonQuery("INSERT INTO Users(Email,PasswordHash,Role) VALUES(@e,@p,'Student')",
            new SqlParameter("@e", email),
            new SqlParameter("@p", pass));

        int userId = Convert.ToInt32(Db.ExecScalar("SELECT Id FROM Users WHERE Email=@e", new SqlParameter("@e", email)));

        Db.ExecNonQuery("INSERT INTO Students(UserId, FullName, RollNo, Year) VALUES(@u,@n,@r,@y)",
            new SqlParameter("@u", userId),
            new SqlParameter("@n", name),
            new SqlParameter("@r", roll),
            new SqlParameter("@y", year));

        litMsg.Text = "<p class='success'>Account created. You can now <a href='../Account/Login.aspx'>login</a>.</p>";
    }
}
