using System;
public partial class Admin_ViewRegistrations : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            gv.DataSource = Db.Query(@"SELECT r.Id, e.Name AS EventName, s.FullName, r.RegisteredAt
                                       FROM Registrations r
                                       INNER JOIN Events e ON r.EventId=e.Id
                                       INNER JOIN Students s ON r.StudentId=s.Id
                                       ORDER BY r.RegisteredAt DESC");
            gv.DataBind();
        }
    }
}
