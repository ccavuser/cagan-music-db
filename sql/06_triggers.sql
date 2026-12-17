/* =====================================================================
   06_triggers.sql
   Amaç : Stok ve fiyat kurallarını veritabanı seviyesinde otomatik uygulayan
          trigger'lar.
   Önce : 01_tablolar.sql çalıştırılmış olmalı.

   Stok mantığı (tek yerden yönetilir):
     * URUN.StokAdedi, STOKHAREKET kayıtlarının toplamını yansıtır.
     * TR_STOKHAREKET_StokGuncelle : her stok hareketi stoğu artırır/azaltır
       ve stok eksiye düşecekse işlemi reddeder.
     * Sipariş kalemleri ve sipariş durumu değişince diğer trigger'lar sadece
       STOKHAREKET'e kayıt ekler:
         - kalem eklendi      -> Cikis
         - kalem silindi      -> Giris (iade)
         - kalem adedi değişti-> fark kadar Cikis ya da Giris
         - sipariş iptal      -> kalemler için Giris (iade)
     * Fiyat değişince eski/yeni fiyat URUNFIYATLOG'a yazılır.

   Tüm trigger'lar toplu işlemlere (birden çok satır) uygun, set-based yazılmıştır.
   Not: Trigger'ların birbirini tetikleyebilmesi için SQL Server'ın "nested
        triggers" ayarı açık olmalıdır (varsayılan olarak açıktır).
   ===================================================================== */

USE Cagan_Music;
GO

/* ---------------------------------------------------------------------
   STOKHAREKET -> URUN.StokAdedi
   --------------------------------------------------------------------- */
CREATE OR ALTER TRIGGER dbo.TR_STOKHAREKET_StokGuncelle
ON dbo.STOKHAREKET
AFTER INSERT
AS
BEGIN
    SET NOCOUNT ON;
    SET XACT_ABORT ON;

    -- Aynı üründen birden çok hareket gelirse ürün başına net değişimi hesapla
    DECLARE @Degisim TABLE (UrunID INT PRIMARY KEY, Net INT NOT NULL);

    INSERT @Degisim (UrunID, Net)
    SELECT UrunID,
           SUM(CASE HareketTipi WHEN N'Giris' THEN Adet ELSE -Adet END)
    FROM inserted
    GROUP BY UrunID;

    IF EXISTS (SELECT 1
               FROM @Degisim AS d
               JOIN dbo.URUN AS u ON u.UrunID = d.UrunID
               WHERE u.StokAdedi + d.Net < 0)
        THROW 50005, N'Yetersiz stok: işlem stoğu eksiye düşürüyor.', 1;

    UPDATE u
       SET u.StokAdedi = u.StokAdedi + d.Net
      FROM dbo.URUN AS u
      JOIN @Degisim AS d ON d.UrunID = u.UrunID;
END;
GO

/* ---------------------------------------------------------------------
   SIPARISDETAY: kalem eklenince stok çıkışı
   --------------------------------------------------------------------- */
CREATE OR ALTER TRIGGER dbo.TR_SIPARISDETAY_Ekle
ON dbo.SIPARISDETAY
AFTER INSERT
AS
BEGIN
    SET NOCOUNT ON;
    SET XACT_ABORT ON;

    IF EXISTS (SELECT 1
               FROM inserted AS i
               JOIN dbo.SIPARIS AS s ON s.SiparisID = i.SiparisID
               WHERE s.Durum = N'Iptal')
        THROW 50005, N'İptal edilmiş siparişe ürün eklenemez.', 1;

    INSERT dbo.STOKHAREKET (UrunID, SiparisID, HareketTipi, Adet)
    SELECT UrunID, SiparisID, N'Cikis', Adet
    FROM inserted;
END;
GO

/* ---------------------------------------------------------------------
   SIPARISDETAY: adet değişince fark kadar stok hareketi
   --------------------------------------------------------------------- */
CREATE OR ALTER TRIGGER dbo.TR_SIPARISDETAY_Guncelle
ON dbo.SIPARISDETAY
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    SET XACT_ABORT ON;

    IF UPDATE(UrunID) OR UPDATE(SiparisID)
        THROW 50005, N'Sipariş kaleminin ürünü veya siparişi değiştirilemez.', 1;

    IF NOT UPDATE(Adet)
        RETURN;

    IF EXISTS (SELECT 1
               FROM inserted AS i
               JOIN dbo.SIPARIS AS s ON s.SiparisID = i.SiparisID
               WHERE s.Durum = N'Iptal')
        THROW 50005, N'İptal edilmiş siparişin kalemi değiştirilemez.', 1;

    INSERT dbo.STOKHAREKET (UrunID, SiparisID, HareketTipi, Adet)
    SELECT i.UrunID, i.SiparisID,
           CASE WHEN i.Adet > d.Adet THEN N'Cikis' ELSE N'Giris' END,
           ABS(i.Adet - d.Adet)
    FROM inserted AS i
    JOIN deleted  AS d ON d.DetayID = i.DetayID
    WHERE i.Adet <> d.Adet;
END;
GO

/* ---------------------------------------------------------------------
   SIPARISDETAY: kalem silinince stok iadesi
   (Sipariş iptal edilmişse ya da sipariş de siliniyorsa iade tekrarlanmaz.)
   --------------------------------------------------------------------- */
CREATE OR ALTER TRIGGER dbo.TR_SIPARISDETAY_Sil
ON dbo.SIPARISDETAY
AFTER DELETE
AS
BEGIN
    SET NOCOUNT ON;
    SET XACT_ABORT ON;

    INSERT dbo.STOKHAREKET (UrunID, SiparisID, HareketTipi, Adet)
    SELECT d.UrunID, d.SiparisID, N'Giris', d.Adet
    FROM deleted AS d
    JOIN dbo.SIPARIS AS s ON s.SiparisID = d.SiparisID
    WHERE s.Durum <> N'Iptal';
END;
GO

/* ---------------------------------------------------------------------
   SIPARIS: iptal edilince stok iadesi, iptal geri alınamaz
   --------------------------------------------------------------------- */
CREATE OR ALTER TRIGGER dbo.TR_SIPARIS_Durum
ON dbo.SIPARIS
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    SET XACT_ABORT ON;

    IF NOT UPDATE(Durum)
        RETURN;

    IF EXISTS (SELECT 1
               FROM inserted AS i
               JOIN deleted  AS d ON d.SiparisID = i.SiparisID
               WHERE d.Durum = N'Iptal' AND i.Durum <> N'Iptal')
        THROW 50005, N'İptal edilmiş sipariş yeniden açılamaz.', 1;

    INSERT dbo.STOKHAREKET (UrunID, SiparisID, HareketTipi, Adet)
    SELECT sd.UrunID, sd.SiparisID, N'Giris', sd.Adet
    FROM inserted AS i
    JOIN deleted  AS d  ON d.SiparisID  = i.SiparisID
    JOIN dbo.SIPARISDETAY AS sd ON sd.SiparisID = i.SiparisID
    WHERE i.Durum = N'Iptal' AND d.Durum <> N'Iptal';
END;
GO

/* ---------------------------------------------------------------------
   URUN: fiyat değişince günlüğe kayıt
   --------------------------------------------------------------------- */
CREATE OR ALTER TRIGGER dbo.TR_URUN_FiyatLog
ON dbo.URUN
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    IF NOT UPDATE(Fiyat)
        RETURN;

    INSERT dbo.URUNFIYATLOG (UrunID, EskiFiyat, YeniFiyat)
    SELECT i.UrunID, d.Fiyat, i.Fiyat
    FROM inserted AS i
    JOIN deleted  AS d ON d.UrunID = i.UrunID
    WHERE i.Fiyat <> d.Fiyat;
END;
GO

/* Kontrol: 6 trigger görünmeli */
SELECT t.name AS TriggerAdi, OBJECT_NAME(t.parent_id) AS Tablo
FROM sys.triggers AS t
WHERE t.is_ms_shipped = 0
ORDER BY Tablo, TriggerAdi;
GO
