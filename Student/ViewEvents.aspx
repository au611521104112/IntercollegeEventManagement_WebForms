<%@ Page Title="Events" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeFile="ViewEvents.aspx.cs" Inherits="Student_ViewEvents" %>
<asp:Content ID="c1" ContentPlaceHolderID="MainContent" runat="server">
    <h2>Available Events</h2>
    <asp:GridView ID="gv" runat="server" AutoGenerateColumns="false">
        <Columns>
            <asp:BoundField HeaderText="Name" DataField="Name" />
            <asp:BoundField HeaderText="Type" DataField="Type" />
            <asp:BoundField HeaderText="College" DataField="College" />
            <asp:TemplateField HeaderText="Action">
                <ItemTemplate>
                    <asp:Button ID="btnReg" runat="server" Text="Register" CommandName="reg" CommandArgument='<%# Eval("Id") %>' />
                </ItemTemplate>
            </asp:TemplateField>
        </Columns>
    </asp:GridView>
    <asp:Literal ID="litMsg" runat="server" />
</asp:Content>
