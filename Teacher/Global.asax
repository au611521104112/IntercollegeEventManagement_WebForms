<%@ Application Language="C#" %>
<script runat="server">
    void Application_AcquireRequestState(object sender, EventArgs e)
    {
        // Ensure unauthenticated users go to login except for allowed pages (set in Web.config)
        if (Context != null && Context.User != null && !Context.User.Identity.IsAuthenticated)
        {
            var path = Request.AppRelativeCurrentExecutionFilePath.ToLower();
            // Allowed: Account/Login.aspx, Student/Register.aspx, static files
            if (!(path.Contains("account/login.aspx") || path.Contains("student/register.aspx") || path.StartsWith("~/styles/")))
            {
                Response.Redirect("~/Account/Login.aspx");
            }
        }
    }
</script>
