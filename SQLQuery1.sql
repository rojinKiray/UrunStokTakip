USE UrunTakipDB;
GO

-- Stok hareketlerini tutan tablo
CREATE TABLE StokHareketleri (
    HareketID     INT IDENTITY(1,1) PRIMARY KEY,          -- otomatik artan numara
    UrunID        INT NOT NULL FOREIGN KEY REFERENCES Urunler(UrunID), -- hangi ürün
    HareketTuru   NVARCHAR(10) NOT NULL,                  -- Giriş ya da Çıkış
    Miktar        INT NOT NULL,                           -- kaç adet
    Aciklama      NVARCHAR(200) NULL,                     -- boş bırakılabilir
    HareketTarihi DATETIME NOT NULL DEFAULT GETDATE()     -- tarih otomatik yazılır
);
GO