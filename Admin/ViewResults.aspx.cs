using System;
public partial class Admin_ViewResults : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            gv.DataSource = Db.Query(@"SELECT e.Name AS EventName, s.FullName, r.Position, r.AwardedOn
                                       FROM Results r
                                       INNER JOIN Events e ON r.EventId=e.Id
                                       INNER JOIN Students s ON r.StudentId=s.Id
                                       ORDER BY e.Name, r.Position");
            gv.DataBind();
        }
    }
}
