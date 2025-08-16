using System;
using System.Data;
using System.Data.SqlClient;

public partial class Student_MyRegistrations : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack) Bind();
    }

    void Bind()
    {
        var email = Context.User.Identity.Name;
        var sql = @"SELECT r.Id, e.Name AS EventName, e.Type, r.RegisteredAt
                    FROM Registrations r
                    INNER JOIN Students s ON r.StudentId = s.Id
                    INNER JOIN Users u ON s.UserId = u.Id
                    INNER JOIN Events e ON r.EventId = e.Id
                    WHERE u.Email=@e
                    ORDER BY r.RegisteredAt DESC";
        gv.DataSource = Db.Query(sql, new SqlParameter("@e", email));
        gv.DataBind();
    }
}
