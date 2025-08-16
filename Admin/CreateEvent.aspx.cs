using System;
using System.Data;
using System.Data.SqlClient;

public partial class Admin_CreateEvent : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            ddlCollege.DataSource = Db.Query("SELECT Id, Name FROM Colleges ORDER BY Name");
            ddlCollege.DataTextField = "Name";
            ddlCollege.DataValueField = "Id";
            ddlCollege.DataBind();

            ddlTeacher.DataSource = Db.Query("SELECT Id, FullName FROM Teachers ORDER BY FullName");
            ddlTeacher.DataTextField = "FullName";
            ddlTeacher.DataValueField = "Id";
            ddlTeacher.DataBind();
        }
    }

    protected void Create_Click(object sender, EventArgs e)
    {
        int collegeId = Convert.ToInt32(ddlCollege.SelectedValue);
        string name = txtName.Text.Trim();
        string type = ddlType.SelectedValue;
        string desc = txtDesc.Text.Trim();
        DateTime start = DateTime.TryParse(txtStart.Text, out start) ? start : DateTime.Now;
        DateTime end = DateTime.TryParse(txtEnd.Text, out end) ? end : DateTime.Now.AddDays(1);
        int teacherId = Convert.ToInt32(ddlTeacher.SelectedValue);

        Db.ExecNonQuery(@"INSERT INTO Events(CollegeId, Name, Type, Description, StartDate, EndDate, TeacherId)
                          VALUES(@c,@n,@t,@d,@s,@e,@h)",
            new SqlParameter("@c", collegeId),
            new SqlParameter("@n", name),
            new SqlParameter("@t", type),
            new SqlParameter("@d", desc),
            new SqlParameter("@s", start),
            new SqlParameter("@e", end),
            new SqlParameter("@h", teacherId));

        litMsg.Text = "<p class='success'>Event created.</p>";
    }
}
