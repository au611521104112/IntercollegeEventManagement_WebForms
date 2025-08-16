<%@ Page Title="Login" Language="C#" AutoEventWireup="true" CodeFile="Login.aspx.cs" Inherits="Account_Login" %>
<!DOCTYPE html>
<html><head runat="server"><title>Login</title><link rel="stylesheet" type="text/css" href="../styles/site.css" /></head>
<body>
<form id="form1" runat="server">
    <h2>Login</h2>
    <label>Email</label><asp:TextBox ID="txtEmail" runat="server" />
    <label>Password</label><asp:TextBox ID="txtPass" runat="server" TextMode="Password" />
    <asp:Button ID="btnLogin" runat="server" Text="Login" OnClick="Login_Click" />
    <p><a href="../Student/Register.aspx">Student? Create account</a></p>
    <asp:Literal ID="litMsg" runat="server" />
</form>
</body></html>
