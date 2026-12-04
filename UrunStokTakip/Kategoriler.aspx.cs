using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace UrunStokTakip
{
    public partial class Kategoriler : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void SqlDataSource1_Selecting(object sender, SqlDataSourceSelectingEventArgs e)
        {

        }

        protected void GridView1_RowDeleted(object sender, GridViewDeletedEventArgs e)
        {
            // Silme sırasında veritabanı hata verdiyse (kategoriye bağlı ürün varsa)
            if (e.Exception != null)
            {
                lblHata.Text = "Bu kategoriye bağlı ürünler var, önce ürünleri silin.";  // Kullanıcıya kısa mesaj
                e.ExceptionHandled = true;   // Sarı hata sayfasını engelle
            }
            else
            {
                lblHata.Text = "";   // Hata yoksa mesajı temizle
            }
        }
    }
}