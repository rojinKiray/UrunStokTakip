<%@ Page Title="" Language="C#" MasterPageFile="~/ana_tasiyici.Master" AutoEventWireup="true" CodeBehind="StokHareketleri.aspx.cs" Inherits="UrunStokTakip.StokHareketleri" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
        #ddlTur {
            width: 851px;
            height: 41px;
        }
    </style>
</asp:Content>
<asp:Content ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <p id="ddlUrun">
        <asp:DropDownList ID="DropDownList2" runat="server" DataSourceID="sqlUrunListe" DataTextField="UrunAdi" DataValueField="UrunID">
            <asp:ListItem>Ürün</asp:ListItem>
        </asp:DropDownList>
        <asp:SqlDataSource ID="sqlUrunListe" runat="server" ConnectionString="<%$ ConnectionStrings:UrunTakipDBConnectionString8 %>" ProviderName="<%$ ConnectionStrings:UrunTakipDBConnectionString8.ProviderName %>" SelectCommand="SELECT [UrunID], [UrunAdi] FROM [Urunler]"></asp:SqlDataSource>
    </p>
    <p>
        <asp:DropDownList ID="DropDownList1" runat="server" OnSelectedIndexChanged="DropDownList1_SelectedIndexChanged1">
            <asp:ListItem>Giriş</asp:ListItem>
            <asp:ListItem>Çıkış</asp:ListItem>
        </asp:DropDownList>
    </p>
    <p>
        <asp:TextBox ID="txtMiktar" runat="server" placeholder="Miktar giriniz"></asp:TextBox>    
        <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ControlToValidate="txtMiktar" Display="Dynamic" ErrorMessage="Miktar boş bırakılamaz." ForeColor="Red"></asp:RequiredFieldValidator>
    </p>
    <asp:RangeValidator ID="RangeValidator1" runat="server" ControlToValidate="txtMiktar" Display="Dynamic" ErrorMessage="Miktar 1 ile 100000 arasında bir sayı olmalı." ForeColor="Red" MaximumValue="100000" MinimumValue="1" Type="Integer"></asp:RangeValidator>
    <p>
        <asp:TextBox ID="txtAciklama" runat="server" placeholder="Açıklama giriniz (isteğe bağlı)"></asp:TextBox>
    </p>
        <asp:Button ID="btnKaydet" runat="server" Text="Kaydet" OnClick="btnKaydet_Click" />
    <p>
        <asp:Label ID="lblMesaj" runat="server"></asp:Label>
    </p>
    <p>
        <asp:GridView ID="gvHareketler" runat="server" AutoGenerateColumns="False" DataKeyNames="HareketID" DataSourceID="sqlHareketListe">
            <Columns>
                <asp:BoundField DataField="HareketID" HeaderText="Hareket ID" InsertVisible="False" ReadOnly="True" SortExpression="HareketID" />
                <asp:BoundField DataField="HareketTarihi" HeaderText="Hareket Tarihi" SortExpression="HareketTarihi" />
                <asp:BoundField DataField="UrunAdi" HeaderText="Ürün Adı" SortExpression="UrunAdi" />
                <asp:BoundField DataField="HareketTuru" HeaderText="Hareket Turu" SortExpression="HareketTuru" />
                <asp:BoundField DataField="Miktar" HeaderText="Miktar" SortExpression="Miktar" />
                <asp:BoundField DataField="Aciklama" HeaderText="Açıklama" SortExpression="Aciklama" />
            </Columns>
        </asp:GridView>
        <asp:SqlDataSource ID="sqlHareketListe" runat="server" ConnectionString="<%$ ConnectionStrings:UrunTakipDBConnectionString9 %>" ProviderName="<%$ ConnectionStrings:UrunTakipDBConnectionString9.ProviderName %>" SelectCommand="SELECT H.HareketID, H.HareketTarihi, U.UrunAdi, H.HareketTuru, H.Miktar, H.Aciklama FROM StokHareketleri AS H INNER JOIN Urunler AS U ON H.UrunID = U.UrunID ORDER BY H.HareketTarihi DESC"></asp:SqlDataSource>
    </p>
    <p>
        <asp:SqlDataSource ID="sqlHareketKaydet" runat="server" ConnectionString="<%$ ConnectionStrings:UrunTakipDBConnectionString %>" InsertCommand="BEGIN TRANSACTION;
IF @HareketTuru = N'Çıkış' AND (SELECT StokAdedi FROM Urunler WHERE UrunID = @UrunID) &lt; @Miktar
BEGIN
    ROLLBACK TRANSACTION;
END
ELSE
BEGIN
    INSERT INTO StokHareketleri (UrunID, HareketTuru, Miktar, Aciklama) VALUES (@UrunID, @HareketTuru, @Miktar, @Aciklama);
    UPDATE Urunler SET StokAdedi = StokAdedi + CASE WHEN @HareketTuru = N'Giriş' THEN @Miktar ELSE -@Miktar END WHERE UrunID = @UrunID;
    COMMIT TRANSACTION;
END" OnInserted="sqlHareketKaydet_Inserted" ProviderName="<%$ ConnectionStrings:UrunTakipDBConnectionString.ProviderName %>">
            <InsertParameters>
    <asp:ControlParameter ControlID="DropDownList1" Name="HareketTuru" PropertyName="SelectedValue" />
    <asp:ControlParameter ControlID="DropDownList2" Name="UrunID" PropertyName="SelectedValue" Type="Int32" />
    <asp:Parameter Name="Miktar" Type="Int32" />
    <asp:ControlParameter ControlID="txtAciklama" Name="Aciklama" PropertyName="Text" />
</InsertParameters>
        </asp:SqlDataSource>
    </p>
</asp:Content>
