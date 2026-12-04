<%@ Page Title="" Language="C#" MasterPageFile="~/ana_tasiyici.Master" AutoEventWireup="true" CodeBehind="Kategoriler.aspx.cs" Inherits="UrunStokTakip.Kategoriler" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" DataKeyNames="KategoriID" DataSourceID="SqlDataSource1" CellPadding="3" ForeColor="Black" GridLines="Vertical" BackColor="White" BorderColor="#999999" BorderStyle="Solid" BorderWidth="1px" OnRowDeleted="GridView1_RowDeleted">
        <AlternatingRowStyle BackColor="#CCCCCC" />
    <Columns>
        <asp:CommandField ShowDeleteButton="True" ShowEditButton="True" />
        <asp:BoundField DataField="KategoriID" HeaderText="Kategori ID" InsertVisible="False" ReadOnly="True" SortExpression="KategoriID" />
        <asp:BoundField DataField="KategoriAdi" HeaderText="Kategori Adı" SortExpression="KategoriAdi" />
    </Columns>
        <FooterStyle BackColor="#CCCCCC" />
        <HeaderStyle BackColor="Black" Font-Bold="True" ForeColor="White" />
        <PagerStyle BackColor="#999999" ForeColor="Black" HorizontalAlign="Center" />
        <SelectedRowStyle BackColor="#000099" Font-Bold="True" ForeColor="White" />
        <SortedAscendingCellStyle BackColor="#F1F1F1" />
        <SortedAscendingHeaderStyle BackColor="#808080" />
        <SortedDescendingCellStyle BackColor="#CAC9C9" />
        <SortedDescendingHeaderStyle BackColor="#383838" />
</asp:GridView>
<asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:UrunTakipDBConnectionString %>" DeleteCommand="DELETE FROM [Kategoriler] WHERE [KategoriID] = @KategoriID" InsertCommand="INSERT INTO [Kategoriler] ([KategoriAdi]) VALUES (@KategoriAdi)" ProviderName="<%$ ConnectionStrings:UrunTakipDBConnectionString.ProviderName %>" SelectCommand="SELECT * FROM [Kategoriler]" UpdateCommand="UPDATE [Kategoriler] SET [KategoriAdi] = @KategoriAdi WHERE [KategoriID] = @KategoriID" OnSelecting="SqlDataSource1_Selecting">
    <DeleteParameters>
        <asp:Parameter Name="KategoriID" Type="Int32" />
    </DeleteParameters>
    <InsertParameters>
        <asp:Parameter Name="KategoriAdi" Type="String" />
    </InsertParameters>
    <UpdateParameters>
        <asp:Parameter Name="KategoriAdi" Type="String" />
        <asp:Parameter Name="KategoriID" Type="Int32" />
    </UpdateParameters>
</asp:SqlDataSource>
    <br />
    <asp:DetailsView ID="DetailsView1" runat="server" AutoGenerateRows="False" DataKeyNames="KategoriID" DataSourceID="SqlDataSource1" DefaultMode="Insert" Height="50px" Width="290px">
        <Fields>
            <asp:BoundField DataField="KategoriID" HeaderText="Kategori ID" InsertVisible="False" ReadOnly="True" SortExpression="KategoriID" />
            <asp:BoundField DataField="KategoriAdi" HeaderText="Kategori Adı" SortExpression="KategoriAdi" />
            <asp:CommandField ShowInsertButton="True" />
        </Fields>
    </asp:DetailsView>
    <asp:Label ID="lblHata" runat="server" ForeColor="Red"></asp:Label>
</asp:Content>
