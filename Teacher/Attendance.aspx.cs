using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

public partial class Teacher_Attendance : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            ddlEvent.DataSource = Db.Query(@"SELECT Id, Name FROM Events ORDER BY CreatedAt DESC");
            ddlEvent.DataTextField = "Name";
            ddlEvent.DataValueField = "Id";
            ddlEvent.DataBind();
            Bind();
        }
    }

    protected void Changed(object sender, EventArgs e){ Bind(); }

    void Bind()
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
        int round = int.TryParse(txtRound.Text, out round) ? round : 1;

        foreach (GridViewRow row in gv.Rows)
        {
            var chk = row.FindControl("chk") as CheckBox;
            if (chk != null && chk.Checked)
            {
                int studentId = Convert.ToInt32(((System.Data.DataRowView)row.DataItem)["Id"]);
                Db.ExecNonQuery(@"INSERT INTO Attendance(EventId, StudentId, RoundNo) VALUES(@e,@s,@r)",
                    new SqlParameter("@e", eventId),
                    new SqlParameter("@s", studentId),
                    new SqlParameter("@r", round));
            }
        }
        litMsg.Text = "<p class='success'>Attendance saved.</p>";
        Bind();
    }
}
