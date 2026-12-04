using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;                  // DataSet için
using System.Data.SqlClient;        // SQL Server bağlantısı için
using System.Web.Configuration;     // Web.config'teki bağlantıyı okumak için
using Microsoft.Reporting.WebForms; // ReportDataSource için

namespace UrunStokTakip
{
    public partial class Raporlar : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // Listeden seçilen değere göre SQL, rapor dosyası ve dataset adı belirlenir
            string sql = "";
            string rdlc = "";
            string veriAdi = "";

            switch (ddlRapor.SelectedValue)
            {
                case "Kategori":
                    // Kategori raporu: kategori adı, ürün sayısı, toplam stok
                    sql = "SELECT K.KategoriAdi, COUNT(U.UrunID) AS UrunSayisi, ISNULL(SUM(U.StokAdedi), 0) AS ToplamStok FROM Kategoriler AS K LEFT JOIN Urunler AS U ON K.KategoriID = U.KategoriID GROUP BY K.KategoriAdi";
                    rdlc = "~/Raporlar/KategoriRaporu.rdlc";
                    veriAdi = "KategoriVeri";
                    break;

                case "Hareket":
                    // Stok hareket raporu: tarih, ürün, tür, miktar, açıklama
                    sql = "SELECT H.HareketTarihi, U.UrunAdi, H.HareketTuru, H.Miktar, H.Aciklama FROM StokHareketleri AS H INNER JOIN Urunler AS U ON H.UrunID = U.UrunID";
                    rdlc = "~/Raporlar/HareketRaporu.rdlc";
                    veriAdi = "HareketVeri";
                    break;

                default:
                    // Hiçbir şey seçili değilse ya da "Urun" seçiliyse ürün raporu açılır
                    sql = "SELECT U.UrunAdi, K.KategoriAdi, U.Fiyat, U.StokAdedi FROM Urunler AS U INNER JOIN Kategoriler AS K ON U.KategoriID = K.KategoriID";
                    rdlc = "~/Raporlar/UrunRaporu.rdlc";
                    veriAdi = "UrunVeri";
                    break;
            }

            // Web.config'teki bağlantı dizesiyle veritabanına bağlan
            using (SqlConnection baglanti = new SqlConnection(WebConfigurationManager.ConnectionStrings["UrunTakipDBConnectionString"].ToString()))
            {
                SqlDataAdapter adaptor = new SqlDataAdapter(sql, baglanti);
                DataSet ds = new DataSet();
                adaptor.Fill(ds, "veri_seti");   // Gelen veriyi DataSet'e doldur

                ReportViewer1.Reset();                                    // Eski ayarları temizle
                ReportViewer1.ProcessingMode = ProcessingMode.Local;      // Rapor projenin içinde çalışsın
                ReportViewer1.LocalReport.ReportPath = Server.MapPath(rdlc);  // Seçilen rapor dosyası
                ReportViewer1.LocalReport.DataSources.Clear();            // Eski veri kaynaklarını sil
                ReportViewer1.LocalReport.DataSources.Add(new ReportDataSource(veriAdi, ds.Tables[0]));  // Seçilen dataset
                ReportViewer1.LocalReport.Refresh();                      // Raporu yenile
            }
        }
    }
}