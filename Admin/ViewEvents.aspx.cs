using System;
public partial class Admin_ViewEvents : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            gv.DataSource = Db.Query(@"SELECT e.Id, e.Name, e.Type, c.Name AS College, e.StartDate, e.EndDate
                                       FROM Events e INNER JOIN Colleges c ON e.CollegeId=c.Id
                                       ORDER BY e.CreatedAt DESC");
            gv.DataBind();
        }
    }
}
