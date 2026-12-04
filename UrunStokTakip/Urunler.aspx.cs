using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace UrunStokTakip
{
    public partial class Urunler : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void GridView1_SelectedIndexChanged()
        {

        }

        protected void GridView1_SelectedIndexChanged1(object sender, EventArgs e)
        {

        }

        protected void FormView1_ItemInserted(object sender, FormViewInsertedEventArgs e)
        {
            GridView1.DataBind();   // form kaydedilince üstteki listeyi yeniler

        }

        protected void FormView1_ItemUpdated(object sender, FormViewUpdatedEventArgs e)
        {
            GridView1.DataBind();   // form kaydedilince üstteki listeyi yeniler
        }

        protected void FormView1_ItemDeleted1(object sender, FormViewDeletedEventArgs e)
        {
            // Silme sırasında veritabanı hata verdiyse (ürünün stok hareketi varsa)
            if (e.Exception != null)
            {
                lblHata.Text = "Bu ürünün stok hareketleri var, silinemez.";  // Kullanıcıya kısa mesaj
                e.ExceptionHandled = true;   // Sarı hata sayfasını engelle
            }
            else
            {
                lblHata.Text = "";           // Hata yoksa mesajı temizle
            }

            GridView1.DataBind();            // Listeyi yenile
        }

        protected void FormView1_ItemInserted1(object sender, FormViewInsertedEventArgs e)
        {
            GridView1.DataBind();   // form kaydedilince üstteki listeyi yeniler
        }

        protected void FormView1_ItemUpdated1(object sender, FormViewUpdatedEventArgs e)
        {
            GridView1.DataBind();   // form kaydedilince üstteki listeyi yeniler
        }

        protected void FormView1_PageIndexChanging(object sender, FormViewPageEventArgs e)
        {

        }
    }
}