<%@ Page Title="Create Event" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeFile="CreateEvent.aspx.cs" Inherits="Admin_CreateEvent" %>
<asp:Content ID="c1" ContentPlaceHolderID="MainContent" runat="server">
    <h2>Create Event</h2>
    <label>College</label><asp:DropDownList ID="ddlCollege" runat="server" />
    <label>Name</label><asp:TextBox ID="txtName" runat="server" />
    <label>Type</label><asp:DropDownList ID="ddlType" runat="server">
        <asp:ListItem>Indoor</asp:ListItem>
        <asp:ListItem>Outdoor</asp:ListItem>
    </asp:DropDownList>
    <label>Description</label><asp:TextBox ID="txtDesc" runat="server" TextMode="MultiLine" Rows="3" />
    <label>Start Date</label><asp:TextBox ID="txtStart" runat="server" />
    <label>End Date</label><asp:TextBox ID="txtEnd" runat="server" />
    <label>Event Head (Teacher)</label><asp:DropDownList ID="ddlTeacher" runat="server" />
    <asp:Button ID="btnCreate" runat="server" Text="Create" OnClick="Create_Click" />
    <asp:Literal ID="litMsg" runat="server" />
</asp:Content>
