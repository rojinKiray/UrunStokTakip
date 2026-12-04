<%@ Page Title="" Language="C#" MasterPageFile="~/ana_tasiyici.Master" AutoEventWireup="true" CodeBehind="Raporlar.aspx.cs" Inherits="UrunStokTakip.Raporlar" %>
<%@ Register assembly="Microsoft.ReportViewer.WebForms" namespace="Microsoft.Reporting.WebForms" tagprefix="rsweb" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <asp:ScriptManager ID="ScriptManager1" runat="server">
</asp:ScriptManager>
    <asp:DropDownList ID="ddlRapor" runat="server" AutoPostBack="True" Height="60px" Width="145px">
        <asp:ListItem Value="Urun">Ürün Raporu</asp:ListItem>
        <asp:ListItem Value="Kategori">Kategori Raporu</asp:ListItem>
        <asp:ListItem Value="Hareket">Stok Hareket Raporu</asp:ListItem>
    </asp:DropDownList>
<rsweb:ReportViewer ID="ReportViewer1" runat="server" Height="600px" Width="100%" AsyncRendering="False" style="margin-top: 15px">
</rsweb:ReportViewer>
</asp:Content>
