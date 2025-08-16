<%@ Page Title="View Results" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeFile="ViewResults.aspx.cs" Inherits="Admin_ViewResults" %>
<asp:Content ID="c1" ContentPlaceHolderID="MainContent" runat="server">
    <h2>Event Results</h2>
    <asp:GridView ID="gv" runat="server" AutoGenerateColumns="true" />
</asp:Content>
