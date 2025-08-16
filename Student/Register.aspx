<%@ Page Title="Student Register" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeFile="Register.aspx.cs" Inherits="Student_Register" %>
<asp:Content ID="c1" ContentPlaceHolderID="MainContent" runat="server">
    <h2>Create Student Account</h2>
    <label>Full Name</label><asp:TextBox ID="txtName" runat="server" />
    <label>Email</label><asp:TextBox ID="txtEmail" runat="server" />
    <label>Password</label><asp:TextBox ID="txtPass" runat="server" TextMode="Password" />
    <label>Roll No</label><asp:TextBox ID="txtRoll" runat="server" />
    <label>Year</label><asp:TextBox ID="txtYear" runat="server" />
    <asp:Button ID="btnCreate" runat="server" Text="Create Account" OnClick="Create_Click" />
    <asp:Literal ID="litMsg" runat="server" />
</asp:Content>
