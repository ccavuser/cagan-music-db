/* =====================================================================
   07_indexler.sql
   Amaç : JOIN, filtreleme ve sıralama yapılan sütunlara index eklemek.
   Önce : 01_tablolar.sql çalıştırılmış olmalı. Dosya tekrar çalıştırılabilir.

   Hatırlatma:
     * PRIMARY KEY ve UNIQUE kısıtları zaten otomatik index oluşturur.
     * FOREIGN KEY sütunları otomatik indekslenmez, aşağıda biz ekliyoruz.
     * SIPARISDETAY.SiparisID, UQ_SIPARISDETAY_SIPARIS_URUN (SiparisID, UrunID)
       index'inin ilk sütunu olduğu için ayrıca indekslenmedi.
   ===================================================================== */

USE Cagan_Music;
GO

/* ---- URUN ---- */
DROP INDEX IF EXISTS IX_URUN_KategoriID  ON dbo.URUN;
DROP INDEX IF EXISTS IX_URUN_MarkaID     ON dbo.URUN;
DROP INDEX IF EXISTS IX_URUN_TedarikciID ON dbo.URUN;
DROP INDEX IF EXISTS IX_URUN_Fiyat       ON dbo.URUN;
GO
CREATE NONCLUSTERED INDEX IX_URUN_KategoriID  ON dbo.URUN (KategoriID);
CREATE NONCLUSTERED INDEX IX_URUN_MarkaID     ON dbo.URUN (MarkaID);
CREATE NONCLUSTERED INDEX IX_URUN_TedarikciID ON dbo.URUN (TedarikciID);
-- "En pahalı ürün" ve fiyata göre sıralama için
CREATE NONCLUSTERED INDEX IX_URUN_Fiyat       ON dbo.URUN (Fiyat DESC) INCLUDE (UrunAdi);
GO

/* ---- MUSTERI / ADRES ---- */
DROP INDEX IF EXISTS IX_MUSTERI_SoyadAd  ON dbo.MUSTERI;
DROP INDEX IF EXISTS IX_ADRES_MusteriID  ON dbo.ADRES;
GO
-- Müşteri arama ve listeleme sıralaması için
CREATE NONCLUSTERED INDEX IX_MUSTERI_SoyadAd  ON dbo.MUSTERI (Soyad, Ad);
CREATE NONCLUSTERED INDEX IX_ADRES_MusteriID  ON dbo.ADRES (MusteriID);
GO

/* ---- SIPARIS ---- */
DROP INDEX IF EXISTS IX_SIPARIS_MusteriID     ON dbo.SIPARIS;
DROP INDEX IF EXISTS IX_SIPARIS_PersonelID    ON dbo.SIPARIS;
DROP INDEX IF EXISTS IX_SIPARIS_AdresID       ON dbo.SIPARIS;
DROP INDEX IF EXISTS IX_SIPARIS_SiparisTarihi ON dbo.SIPARIS;
GO
CREATE NONCLUSTERED INDEX IX_SIPARIS_MusteriID     ON dbo.SIPARIS (MusteriID) INCLUDE (SiparisTarihi, Durum);
CREATE NONCLUSTERED INDEX IX_SIPARIS_PersonelID    ON dbo.SIPARIS (PersonelID);
CREATE NONCLUSTERED INDEX IX_SIPARIS_AdresID       ON dbo.SIPARIS (AdresID);
-- Aylık ciro ve tarih aralığı sorguları için
CREATE NONCLUSTERED INDEX IX_SIPARIS_SiparisTarihi ON dbo.SIPARIS (SiparisTarihi) INCLUDE (Durum);
GO

/* ---- SIPARISDETAY / ODEME ---- */
DROP INDEX IF EXISTS IX_SIPARISDETAY_UrunID ON dbo.SIPARISDETAY;
DROP INDEX IF EXISTS IX_ODEME_SiparisID     ON dbo.ODEME;
GO
-- "En çok satan ürün" gibi ürün bazlı toplamlar için (Adet ve BirimFiyat dahil)
CREATE NONCLUSTERED INDEX IX_SIPARISDETAY_UrunID ON dbo.SIPARISDETAY (UrunID) INCLUDE (SiparisID, Adet, BirimFiyat);
CREATE NONCLUSTERED INDEX IX_ODEME_SiparisID     ON dbo.ODEME (SiparisID);
GO

/* ---- STOKHAREKET / URUNFIYATLOG ---- */
DROP INDEX IF EXISTS IX_STOKHAREKET_UrunID    ON dbo.STOKHAREKET;
DROP INDEX IF EXISTS IX_STOKHAREKET_SiparisID ON dbo.STOKHAREKET;
DROP INDEX IF EXISTS IX_URUNFIYATLOG_UrunID   ON dbo.URUNFIYATLOG;
GO
CREATE NONCLUSTERED INDEX IX_STOKHAREKET_UrunID    ON dbo.STOKHAREKET (UrunID, HareketTarihi);
CREATE NONCLUSTERED INDEX IX_STOKHAREKET_SiparisID ON dbo.STOKHAREKET (SiparisID);
CREATE NONCLUSTERED INDEX IX_URUNFIYATLOG_UrunID   ON dbo.URUNFIYATLOG (UrunID, DegisimTarihi);
GO

/* Kontrol: oluşturulan index'ler */
SELECT OBJECT_NAME(i.object_id) AS Tablo, i.name AS IndexAdi, i.type_desc AS Tur
FROM sys.indexes AS i
WHERE i.name LIKE N'IX[_]%'
  -- SQL Server'ın kendi sistem tablolarındaki IX_ index'leri hariç, sadece bizim 12 tablo:
  AND OBJECT_NAME(i.object_id) IN (N'KATEGORI', N'MARKA', N'TEDARIKCI', N'MUSTERI', N'PERSONEL', N'ADRES',
                                   N'URUN', N'SIPARIS', N'SIPARISDETAY', N'ODEME', N'STOKHAREKET', N'URUNFIYATLOG')
ORDER BY Tablo, IndexAdi;
GO

/* =====================================================================
   PERFORMANS KARŞILAŞTIRMASI (öncesi / sonrası), README için ekran görüntüsü
   ---------------------------------------------------------------------
   Index farkı, tabloda yeterince satır varsa görülür (birkaç bin sipariş
   kalemi). Örnek veride sadece yüzlerce satır var, fark orada küçük kalır.
   Bu yüzden asıl ölçüm 09_index_olcum.sql dosyasında yapılır: geçici bir tabloya
   200.000 satır yazıp aynı sorguları index'siz ve index'li çalıştırır.
   Aşağıdaki blok, gerçek tablo üzerinde elle deneme yapmak isteyenler içindir.

   Adımlar:
     1) SSMS'te Query -> Include Actual Execution Plan (Ctrl+M) aç.
     2) Aşağıdaki bloğu seçip çalıştır (index'ler VARKEN): Messages sekmesindeki
        "logical reads" değerini ve Execution plan sekmesini kaydet.
     3) Aşağıdaki DROP satırlarıyla index'i sil, sorguyu tekrar çalıştır, ekran
        görüntüsünü al (index YOKKEN).
     4) Bu dosyadaki CREATE komutlarını tekrar çalıştırarak index'i geri getir.

   SET STATISTICS IO ON;
   SET STATISTICS TIME ON;

   SELECT TOP (5) u.UrunAdi, SUM(sd.Adet) AS ToplamAdet
   FROM dbo.SIPARISDETAY AS sd
   JOIN dbo.URUN AS u ON u.UrunID = sd.UrunID
   GROUP BY u.UrunAdi
   ORDER BY ToplamAdet DESC;

   -- Index'i kaldırmak için (index YOKKEN ölçüm):
   -- DROP INDEX IF EXISTS IX_SIPARISDETAY_UrunID ON dbo.SIPARISDETAY;
   ===================================================================== */
