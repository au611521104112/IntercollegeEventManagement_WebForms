<%@ Page Title="Add Teacher" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeFile="AddTeacher.aspx.cs" Inherits="Admin_AddTeacher" %>
<asp:Content ID="c1" ContentPlaceHolderID="MainContent" runat="server">
    <h2>Add Teacher / Event Head</h2>
    <label>Full Name</label><asp:TextBox ID="txtName" runat="server" />
    <label>Email</label><asp:TextBox ID="txtEmail" runat="server" />
    <label>Password</label><asp:TextBox ID="txtPass" runat="server" TextMode="Password" />
    <label>Department</label><asp:TextBox ID="txtDept" runat="server" />
    <asp:Button ID="btnAdd" runat="server" Text="Add Teacher" OnClick="Add_Click" />
    <asp:Literal ID="litMsg" runat="server" />
</asp:Content>
