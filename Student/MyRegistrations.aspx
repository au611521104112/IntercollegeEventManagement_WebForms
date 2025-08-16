<%@ Page Title="My Registrations" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeFile="MyRegistrations.aspx.cs" Inherits="Student_MyRegistrations" %>
<asp:Content ID="c1" ContentPlaceHolderID="MainContent" runat="server">
    <h2>My Registrations</h2>
    <asp:GridView ID="gv" runat="server" AutoGenerateColumns="true"></asp:GridView>
</asp:Content>
