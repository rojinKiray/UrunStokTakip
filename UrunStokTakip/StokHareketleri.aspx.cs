using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace UrunStokTakip
{
    public partial class StokHareketleri : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // jQuery hatası çıkmasın diye doğrulama modunu klasik hale getirir
            UnobtrusiveValidationMode = UnobtrusiveValidationMode.None;
        }


        protected void ddlUrun_SelectedIndexChanged(object sender, EventArgs e)
        {

        }

        protected void DropDownList1_SelectedIndexChanged(object sender, EventArgs e)
        {

        }

        protected void DropDownList1_SelectedIndexChanged1(object sender, EventArgs e)
        {

        }

        protected void TextBox1_TextChanged(object sender, EventArgs e)
        {

        }

        protected void sqlHareketKaydet_Inserted(object sender, SqlDataSourceStatusEventArgs e)
        {
            // Kayıt başarılıysa 2 satır etkilenir (hareket + stok), değilse işlem iptal edilmiştir
            if (e.AffectedRows > 1)
            {
                // Başarılı: mesaj yazılır ve renk yeşil olur
                lblMesaj.Text = "Hareket kaydedildi, stok güncellendi.";
                lblMesaj.ForeColor = System.Drawing.Color.Green;
            }
            else
            {
                // Başarısız: mesaj yazılır ve renk kırmızı olur
                lblMesaj.Text = "Çıkış miktarı stoktan fazla, kayıt yapılmadı.";
                lblMesaj.ForeColor = System.Drawing.Color.Red;
            }
        }

        protected void btnKaydet_Click(object sender, EventArgs e)
        {
            // Doğrulama geçmediyse kayıt yapma, uyarılar ekranda kalsın
            if (!Page.IsValid)
            {
                return;
            }

            // Mevcut kodun devamı burada aynen kalsın
            sqlHareketKaydet.InsertParameters["Miktar"].DefaultValue = txtMiktar.Text;
            sqlHareketKaydet.Insert();
            gvHareketler.DataBind();
            txtMiktar.Text = "";
            txtAciklama.Text = "";
        }
    }
}