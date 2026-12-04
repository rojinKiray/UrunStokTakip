<%@ Page Title="" Language="C#" MasterPageFile="~/ana_tasiyici.Master" AutoEventWireup="true" CodeBehind="Urunler.aspx.cs" Inherits="UrunStokTakip.Urunler" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <%-- Üstteki ürün listesi (kategori adıyla) --%>
    <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" DataKeyNames="UrunID" DataSourceID="SqlDataSourceUrunler" OnSelectedIndexChanged="GridView1_SelectedIndexChanged1">
        <Columns>
            <asp:CommandField ShowSelectButton="True" />
            <asp:BoundField DataField="UrunID" HeaderText="Ürün ID" InsertVisible="False" ReadOnly="True" SortExpression="UrunID" />
            <asp:BoundField DataField="UrunAdi" HeaderText="Ürün Adı" SortExpression="UrunAdi" />
            <asp:BoundField DataField="KategoriAdi" HeaderText="Kategori Adı" SortExpression="KategoriAdi" />
            <asp:BoundField DataField="Fiyat" HeaderText="Fiyat" SortExpression="Fiyat" />
            <asp:BoundField DataField="StokAdedi" HeaderText="Stok Adedi" SortExpression="StokAdedi" />
        </Columns>
    </asp:GridView>
    <asp:SqlDataSource ID="SqlDataSourceUrunler" runat="server" ConnectionString="<%$ ConnectionStrings:UrunTakipDBConnectionString4 %>" SelectCommand="SELECT U.UrunID, U.UrunAdi, K.KategoriAdi, U.Fiyat, U.StokAdedi FROM Urunler AS U INNER JOIN Kategoriler AS K ON U.KategoriID = K.KategoriID ORDER BY U.UrunID"></asp:SqlDataSource>
    <br />

    <%-- Açılır listelerde gösterilecek kategoriler --%>
    <asp:SqlDataSource ID="sqlKategoriListe" runat="server" ConnectionString="<%$ ConnectionStrings:UrunTakipDBConnectionString %>" SelectCommand="SELECT [KategoriID], [KategoriAdi] FROM [Kategoriler]"></asp:SqlDataSource>

    <%-- Seçilen ürünün bilgi, düzenleme ve ekleme formu --%>
    <asp:FormView ID="FormView1" runat="server" DataKeyNames="UrunID" DataSourceID="SqlDataSourceUrunForm" OnItemDeleted="FormView1_ItemDeleted1" OnItemInserted="FormView1_ItemInserted1" OnItemUpdated="FormView1_ItemUpdated1" OnPageIndexChanging="FormView1_PageIndexChanging">
        <EditItemTemplate>
            UrunID:
            <asp:Label ID="UrunIDLabel1" runat="server" Text='<%# Eval("UrunID") %>' />
            <br />
            UrunAdi:
            <asp:TextBox ID="UrunAdiTextBox" runat="server" Text='<%# Bind("UrunAdi") %>' />
            <br />
            Kategori:
            <asp:DropDownList ID="DropDownList2" runat="server" DataSourceID="sqlKategoriListe" DataTextField="KategoriAdi" DataValueField="KategoriID" SelectedValue='<%# Bind("KategoriID") %>'>
            </asp:DropDownList>
            <br />
            Fiyat:
            <asp:TextBox ID="FiyatTextBox" runat="server" Text='<%# Bind("Fiyat") %>' />
            <br />
            StokAdedi:
            <asp:TextBox ID="StokAdediTextBox" runat="server" Text='<%# Bind("StokAdedi") %>' />
            <br />
            <asp:LinkButton ID="UpdateButton" runat="server" CausesValidation="True" CommandName="Update" Text="Güncelleştir" />
            &nbsp;<asp:LinkButton ID="UpdateCancelButton" runat="server" CausesValidation="False" CommandName="Cancel" Text="İptal" />
        </EditItemTemplate>
        <InsertItemTemplate>
            UrunAdi:
            <asp:TextBox ID="UrunAdiTextBox" runat="server" Text='<%# Bind("UrunAdi") %>' />
            <br />
            Kategori:
            <asp:DropDownList ID="DropDownList1" runat="server" DataSourceID="sqlKategoriListe" DataTextField="KategoriAdi" DataValueField="KategoriID" SelectedValue='<%# Bind("KategoriID") %>'>
            </asp:DropDownList>
            <br />
            Fiyat:
            <asp:TextBox ID="FiyatTextBox" runat="server" Text='<%# Bind("Fiyat") %>' />
            <br />
            StokAdedi:
            <asp:TextBox ID="StokAdediTextBox" runat="server" Text='<%# Bind("StokAdedi") %>' />
            <br />
            <asp:LinkButton ID="InsertButton" runat="server" CausesValidation="True" CommandName="Insert" Text="Ekle" />
            &nbsp;<asp:LinkButton ID="InsertCancelButton" runat="server" CausesValidation="False" CommandName="Cancel" Text="İptal" />
        </InsertItemTemplate>
        <ItemTemplate>
            Ürün ID:
            <asp:Label ID="UrunIDLabel" runat="server" Text='<%# Eval("UrunID") %>' />
            <br />
            Ürün Adı:
            <asp:Label ID="UrunAdiLabel" runat="server" Text='<%# Eval("UrunAdi") %>' />
            <br />
            Kategori:
            <asp:Label ID="KategoriAdiLabel" runat="server" Text='<%# Eval("KategoriAdi") %>' />
            <br />
            Fiyat:
            <asp:Label ID="FiyatLabel" runat="server" Text='<%# Eval("Fiyat") %>' />
            <br />
            Stok Adedi:
            <asp:Label ID="StokAdediLabel" runat="server" Text='<%# Eval("StokAdedi") %>' />
            <br />
            <asp:LinkButton ID="EditButton" runat="server" CausesValidation="False" CommandName="Edit" Text="Düzenle" />
            &nbsp;<asp:LinkButton ID="DeleteButton" runat="server" CausesValidation="False" CommandName="Delete" Text="Sil" />
            &nbsp;<asp:LinkButton ID="NewButton" runat="server" CausesValidation="False" CommandName="New" Text="Yeni" />
        </ItemTemplate>
    </asp:FormView>

    <%-- FormView'in veri kaynağı: SELECT kategori adını da getirir --%>
    <asp:SqlDataSource ID="SqlDataSourceUrunForm" runat="server" ConnectionString="<%$ ConnectionStrings:UrunTakipDBConnectionString7 %>" DeleteCommand="DELETE FROM [Urunler] WHERE [UrunID] = @UrunID" InsertCommand="INSERT INTO [Urunler] ([UrunAdi], [KategoriID], [Fiyat], [StokAdedi]) VALUES (@UrunAdi, @KategoriID, @Fiyat, @StokAdedi)" ProviderName="<%$ ConnectionStrings:UrunTakipDBConnectionString7.ProviderName %>" SelectCommand="SELECT U.UrunID, U.UrunAdi, U.KategoriID, K.KategoriAdi, U.Fiyat, U.StokAdedi FROM Urunler AS U INNER JOIN Kategoriler AS K ON U.KategoriID = K.KategoriID WHERE (U.UrunID = @UrunID)" UpdateCommand="UPDATE [Urunler] SET [UrunAdi] = @UrunAdi, [KategoriID] = @KategoriID, [Fiyat] = @Fiyat, [StokAdedi] = @StokAdedi WHERE [UrunID] = @UrunID">
        <DeleteParameters>
            <asp:Parameter Name="UrunID" Type="Int32" />
        </DeleteParameters>
        <InsertParameters>
            <asp:Parameter Name="UrunAdi" Type="String" />
            <asp:Parameter Name="KategoriID" Type="Int32" />
            <asp:Parameter Name="Fiyat" Type="Decimal" />
            <asp:Parameter Name="StokAdedi" Type="Int32" />
        </InsertParameters>
        <SelectParameters>
            <asp:ControlParameter ControlID="GridView1" Name="UrunID" PropertyName="SelectedValue" Type="Int32" />
        </SelectParameters>
        <UpdateParameters>
            <asp:Parameter Name="UrunAdi" Type="String" />
            <asp:Parameter Name="KategoriID" Type="Int32" />
            <asp:Parameter Name="Fiyat" Type="Decimal" />
            <asp:Parameter Name="StokAdedi" Type="Int32" />
            <asp:Parameter Name="UrunID" Type="Int32" />
        </UpdateParameters>
    </asp:SqlDataSource>

    <%-- Silme hatası mesajı --%>
    <asp:Label ID="lblHata" runat="server" ForeColor="Red"></asp:Label>
</asp:Content>