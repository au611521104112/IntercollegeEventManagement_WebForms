<%@ Page Title="Attendance" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeFile="Attendance.aspx.cs" Inherits="Teacher_Attendance" %>
<asp:Content ID="c1" ContentPlaceHolderID="MainContent" runat="server">
    <h2>Take Attendance</h2>
    <label>Select Event</label><asp:DropDownList ID="ddlEvent" runat="server" AutoPostBack="true" OnSelectedIndexChanged="Changed"/>
    <label>Round No</label><asp:TextBox ID="txtRound" runat="server" Text="1" />
    <asp:GridView ID="gv" runat="server" AutoGenerateColumns="false">
        <Columns>
            <asp:BoundField HeaderText="Student" DataField="FullName" />
            <asp:TemplateField HeaderText="Present">
                <ItemTemplate>
                    <asp:CheckBox ID="chk" runat="server" />
                </ItemTemplate>
            </asp:TemplateField>
        </Columns>
    </asp:GridView>
    <asp:Button ID="btnSave" runat="server" Text="Save Attendance" OnClick="Save_Click" />
    <asp:Literal ID="litMsg" runat="server" />
</asp:Content>
