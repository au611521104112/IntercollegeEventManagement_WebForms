<%@ Page Title="Home" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeFile="Default.aspx.cs" Inherits="_Default" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="Server">
    <h1>Welcome to Intercollege Event Management</h1>
    <p>You are logged in as: <%= Context.User.Identity.Name %></p>
    <ul>
        <li><a href="Admin/CreateEvent.aspx">Admin: Create Event</a></li>
        <li><a href="Teacher/Attendance.aspx">Teacher: Attendance</a></li>
        <li><a href="Student/ViewEvents.aspx">Student: View Events</a></li>
    </ul>
</asp:Content>
