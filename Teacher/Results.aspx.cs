using System;
using System.Data;
using System.Data.SqlClient;

public partial class Teacher_Results : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            ddlEvent.DataSource = Db.Query(@"SELECT Id, Name FROM Events ORDER BY CreatedAt DESC");
            ddlEvent.DataTextField = "Name";
            ddlEvent.DataValueField = "Id";
            ddlEvent.DataBind();
            BindStudents();
        }
    }

    void BindStudents()
    {
        int eventId = ddlEvent.Items.Count>0 ? Convert.ToInt32(ddlEvent.SelectedValue) : 0;
        var sql = @"SELECT s.Id, s.FullName FROM Registrations r 
                    INNER JOIN Students s ON r.StudentId=s.Id
                    WHERE r.EventId=@e";
        gv.DataSource = Db.Query(sql, new SqlParameter("@e", eventId));
        gv.DataBind();
    }

    protected void Save_Click(object sender, EventArgs e)
    {
        int eventId = Convert.ToInt32(ddlEvent.SelectedValue);
        int s1 = int.TryParse(txtFirst.Text, out s1) ? s1 : 0;
        int s2 = int.TryParse(txtSecond.Text, out s2) ? s2 : 0;
        int s3 = int.TryParse(txtThird.Text, out s3) ? s3 : 0;

        // Clear previous
        Db.ExecNonQuery("DELETE FROM Results WHERE EventId=@e", new SqlParameter("@e", eventId));

        if (s1>0) Db.ExecNonQuery("INSERT INTO Results(EventId, StudentId, Position) VALUES(@e,@s,1)",
            new SqlParameter("@e", eventId), new SqlParameter("@s", s1));
        if (s2>0) Db.ExecNonQuery("INSERT INTO Results(EventId, StudentId, Position) VALUES(@e,@s,2)",
            new SqlParameter("@e", eventId), new SqlParameter("@s", s2));
        if (s3>0) Db.ExecNonQuery("INSERT INTO Results(EventId, StudentId, Position) VALUES(@e,@s,3)",
            new SqlParameter("@e", eventId), new SqlParameter("@s", s3));

        litMsg.Text = "<p class='success'>Results saved.</p>";
        BindStudents();
    }
}
