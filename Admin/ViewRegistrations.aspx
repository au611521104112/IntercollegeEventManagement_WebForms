<%@ Page Title="View Registrations" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeFile="ViewRegistrations.aspx.cs" Inherits="Admin_ViewRegistrations" %>
<asp:Content ID="c1" ContentPlaceHolderID="MainContent" runat="server">
    <h2>Student Registrations</h2>
    <asp:GridView ID="gv" runat="server" AutoGenerateColumns="true" />
</asp:Content>
