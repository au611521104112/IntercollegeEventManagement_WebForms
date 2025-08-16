using System;
using System.Data;
using System.Data.SqlClient;

public partial class Student_ViewEvents : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack) Bind();
        gv.RowCommand += Gv_RowCommand;
    }

    void Bind()
    {
        var sql = @"SELECT e.Id, e.Name, e.Type, c.Name AS College
                    FROM Events e INNER JOIN Colleges c ON e.CollegeId=c.Id
                    ORDER BY e.CreatedAt DESC";
        gv.DataSource = Db.Query(sql);
        gv.DataBind();
    }

    int CurrentStudentId()
    {
        var email = Context.User.Identity.Name;
        var sql = @"SELECT s.Id FROM Students s
                    INNER JOIN Users u ON s.UserId=u.Id
                    WHERE u.Email=@e";
        var id = Db.ExecScalar(sql, new SqlParameter("@e", email));
        return id == null ? 0 : Convert.ToInt32(id);
    }

    void Gv_RowCommand(object sender, System.Web.UI.WebControls.GridViewCommandEventArgs e)
    {
        if (e.CommandName == "reg")
        {
            int eventId = Convert.ToInt32(e.CommandArgument);
            int studentId = CurrentStudentId();
            try
            {
                Db.ExecNonQuery("INSERT INTO Registrations(EventId, StudentId) VALUES(@ev,@st)",
                    new SqlParameter("@ev", eventId),
                    new SqlParameter("@st", studentId));
                litMsg.Text = "<p class='success'>Registered!</p>";
            }
            catch (Exception ex)
            {
                litMsg.Text = "<p class='error'>Already registered or error.</p>";
            }
            Bind();
        }
    }
}
