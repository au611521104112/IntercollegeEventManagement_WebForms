<%@ Page Title="View Events" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeFile="ViewEvents.aspx.cs" Inherits="Admin_ViewEvents" %>
<asp:Content ID="c1" ContentPlaceHolderID="MainContent" runat="server">
    <h2>All Events</h2>
    <asp:GridView ID="gv" runat="server" AutoGenerateColumns="true" />
</asp:Content>
