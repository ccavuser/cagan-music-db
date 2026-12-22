/* =====================================================================
   05_sp_siparis.sql
   Amaç : SIPARIS, SIPARISDETAY, ODEME, STOKHAREKET ve URUNFIYATLOG için
          stored procedure'ler. Tek seferde tam sipariş açan Siparis_Olustur
          (tablo tipli parametre ile) burada.
   Önce : 01_tablolar.sql çalıştırılmış olmalı. Stok ve fiyat günlüğü
          davranışları için 06_triggers.sql de çalıştırılmalıdır.
   Hata numaraları için 03_sp_musteri_urun.sql başındaki listeye bak.

   Tasarım notları:
   - SIPARISDETAY.BirimFiyat procedure içinde URUN.Fiyat'tan okunur (satış
     anındaki fiyat sabitlenir). Kullanıcıdan alınmaz.
   - Stok SADECE trigger ile değişir (STOKHAREKET kayıtlarıyla). Procedure'ler
     stoğu doğrudan güncellemez; böylece stok iki kez düşmez.
   - STOKHAREKET ve URUNFIYATLOG kayıtları denetim günlüğüdür: Ekle/Listele/
     Getir vardır, Güncelle ve Sil bilerek yoktur (geçmiş kayıt değiştirilmez).
   ===================================================================== */

USE Cagan_Music;
GO

/* Tablo tipli parametre: arayüzden birden çok ürünü tek çağrıda göndermek için */
IF TYPE_ID(N'dbo.SiparisKalemTip') IS NULL
    CREATE TYPE dbo.SiparisKalemTip AS TABLE (
        UrunID  INT NOT NULL PRIMARY KEY,
        Adet    INT NOT NULL CHECK (Adet > 0)
    );
GO

/* =====================================================================
   SIPARIS
   ===================================================================== */

/* Siparişi, kalemlerini ve ödemesini TEK transaction içinde oluşturur. */
CREATE OR ALTER PROCEDURE dbo.Siparis_Olustur
    @MusteriID     INT,
    @PersonelID    INT,
    @AdresID       INT = NULL,
    @OdemeTuru     NVARCHAR(20),
    @TaksitSayisi  TINYINT = 1,
    @Kalemler      dbo.SiparisKalemTip READONLY,
    @SiparisID     INT OUTPUT
AS
BEGIN
    SET NOCOUNT ON;
    SET XACT_ABORT ON;

    IF NOT EXISTS (SELECT 1 FROM dbo.MUSTERI WHERE MusteriID = @MusteriID)
        THROW 50002, N'Müşteri bulunamadı.', 1;
    IF NOT EXISTS (SELECT 1 FROM dbo.PERSONEL WHERE PersonelID = @PersonelID)
        THROW 50002, N'Personel bulunamadı.', 1;
    IF @AdresID IS NOT NULL
       AND NOT EXISTS (SELECT 1 FROM dbo.ADRES WHERE AdresID = @AdresID AND MusteriID = @MusteriID)
        THROW 50001, N'Seçilen adres bu müşteriye ait değil.', 1;
    IF @OdemeTuru IS NULL OR @OdemeTuru NOT IN (N'Nakit', N'Kredi Karti', N'Havale')
        THROW 50001, N'Ödeme türü Nakit, Kredi Karti veya Havale olmalıdır.', 1;
    IF @TaksitSayisi IS NULL OR @TaksitSayisi NOT BETWEEN 1 AND 12
        THROW 50001, N'Taksit sayısı 1 ile 12 arasında olmalıdır.', 1;
    IF @OdemeTuru <> N'Kredi Karti' AND @TaksitSayisi > 1
        THROW 50001, N'Taksit sadece kredi kartı ile yapılabilir.', 1;
    IF NOT EXISTS (SELECT 1 FROM @Kalemler)
        THROW 50001, N'Sipariş en az bir ürün içermelidir.', 1;
    IF EXISTS (SELECT 1 FROM @Kalemler AS k
               LEFT JOIN dbo.URUN AS u ON u.UrunID = k.UrunID
               WHERE u.UrunID IS NULL)
        THROW 50002, N'Siparişteki ürünlerden biri bulunamadı.', 1;

    BEGIN TRY
        BEGIN TRANSACTION;

            -- Stok kontrolü (satırları kilitleyerek: aynı anda başka sipariş stoğu tüketmesin)
            IF EXISTS (SELECT 1
                       FROM @Kalemler AS k
                       JOIN dbo.URUN AS u WITH (UPDLOCK, HOLDLOCK) ON u.UrunID = k.UrunID
                       WHERE u.StokAdedi < k.Adet)
                THROW 50005, N'Yetersiz stok: siparişteki ürünlerden en az birinin stoğu yetmiyor.', 1;

            INSERT dbo.SIPARIS (MusteriID, PersonelID, AdresID)
            VALUES (@MusteriID, @PersonelID, @AdresID);

            SET @SiparisID = SCOPE_IDENTITY();

            -- Birim fiyat o anki ürün fiyatından alınır. Trigger stok çıkışını yazar.
            INSERT dbo.SIPARISDETAY (SiparisID, UrunID, Adet, BirimFiyat)
            SELECT @SiparisID, k.UrunID, k.Adet, u.Fiyat
            FROM @Kalemler AS k
            JOIN dbo.URUN AS u ON u.UrunID = k.UrunID;

            DECLARE @Toplam DECIMAL(10,2);
            SELECT @Toplam = SUM(Adet * BirimFiyat)
            FROM dbo.SIPARISDETAY
            WHERE SiparisID = @SiparisID;

            IF @Toplam IS NULL OR @Toplam <= 0
                THROW 50005, N'Sipariş tutarı 0 olamaz (ürün fiyatlarını kontrol edin).', 1;

            INSERT dbo.ODEME (SiparisID, OdemeTuru, TaksitSayisi, Tutar)
            VALUES (@SiparisID, @OdemeTuru, @TaksitSayisi, @Toplam);

        COMMIT TRANSACTION;
    END TRY
    BEGIN CATCH
        IF XACT_STATE() <> 0 ROLLBACK TRANSACTION;
        SET @SiparisID = NULL;
        THROW;
    END CATCH;
END;
GO

/* Sadece sipariş başlığını ekler (kalemler SiparisDetay_Ekle ile eklenir). */
CREATE OR ALTER PROCEDURE dbo.Siparis_Ekle
    @MusteriID   INT,
    @PersonelID  INT,
    @AdresID     INT = NULL,
    @SiparisID   INT OUTPUT
AS
BEGIN
    SET NOCOUNT ON;

    IF NOT EXISTS (SELECT 1 FROM dbo.MUSTERI WHERE MusteriID = @MusteriID)
        THROW 50002, N'Müşteri bulunamadı.', 1;
    IF NOT EXISTS (SELECT 1 FROM dbo.PERSONEL WHERE PersonelID = @PersonelID)
        THROW 50002, N'Personel bulunamadı.', 1;
    IF @AdresID IS NOT NULL
       AND NOT EXISTS (SELECT 1 FROM dbo.ADRES WHERE AdresID = @AdresID AND MusteriID = @MusteriID)
        THROW 50001, N'Seçilen adres bu müşteriye ait değil.', 1;

    INSERT dbo.SIPARIS (MusteriID, PersonelID, AdresID)
    VALUES (@MusteriID, @PersonelID, @AdresID);
    SET @SiparisID = SCOPE_IDENTITY();
END;
GO

CREATE OR ALTER PROCEDURE dbo.Siparis_Listele
    @MusteriID        INT = NULL,
    @Durum            NVARCHAR(20) = NULL,
    @BaslangicTarihi  DATE = NULL,
    @BitisTarihi      DATE = NULL
AS
BEGIN
    SET NOCOUNT ON;

    SELECT s.SiparisID, s.SiparisTarihi,
           m.Ad + N' ' + m.Soyad AS Musteri,
           p.Ad + N' ' + p.Soyad AS Personel,
           s.Durum,
           ISNULL(d.ToplamAdet, 0)  AS ToplamAdet,
           ISNULL(d.ToplamTutar, 0) AS ToplamTutar
    FROM dbo.SIPARIS AS s
    JOIN dbo.MUSTERI  AS m ON m.MusteriID  = s.MusteriID
    JOIN dbo.PERSONEL AS p ON p.PersonelID = s.PersonelID
    OUTER APPLY (SELECT SUM(sd.Adet) AS ToplamAdet,
                        SUM(sd.Adet * sd.BirimFiyat) AS ToplamTutar
                 FROM dbo.SIPARISDETAY AS sd
                 WHERE sd.SiparisID = s.SiparisID) AS d
    WHERE (@MusteriID IS NULL OR s.MusteriID = @MusteriID)
      AND (@Durum IS NULL OR s.Durum = @Durum)
      AND (@BaslangicTarihi IS NULL OR s.SiparisTarihi >= @BaslangicTarihi)
      AND (@BitisTarihi IS NULL OR s.SiparisTarihi < DATEADD(DAY, 1, CAST(@BitisTarihi AS DATETIME2(0))))
    ORDER BY s.SiparisTarihi DESC, s.SiparisID DESC;
END;
GO

CREATE OR ALTER PROCEDURE dbo.Siparis_Getir
    @SiparisID INT
AS
BEGIN
    SET NOCOUNT ON;

    IF NOT EXISTS (SELECT 1 FROM dbo.SIPARIS WHERE SiparisID = @SiparisID)
        THROW 50002, N'Sipariş bulunamadı.', 1;

    SELECT s.SiparisID, s.SiparisTarihi, s.Durum,
           s.MusteriID, m.Ad + N' ' + m.Soyad AS Musteri,
           s.PersonelID, p.Ad + N' ' + p.Soyad AS Personel,
           s.AdresID,
           CASE WHEN a.AdresID IS NULL THEN N'Mağazadan teslim'
                ELSE a.Sehir + N' / ' + a.Ilce + N' - ' + a.AcikAdres END AS TeslimAdresi,
           ISNULL(d.ToplamAdet, 0)  AS ToplamAdet,
           ISNULL(d.ToplamTutar, 0) AS ToplamTutar
    FROM dbo.SIPARIS AS s
    JOIN dbo.MUSTERI  AS m ON m.MusteriID  = s.MusteriID
    JOIN dbo.PERSONEL AS p ON p.PersonelID = s.PersonelID
    LEFT JOIN dbo.ADRES AS a ON a.AdresID  = s.AdresID
    OUTER APPLY (SELECT SUM(sd.Adet) AS ToplamAdet,
                        SUM(sd.Adet * sd.BirimFiyat) AS ToplamTutar
                 FROM dbo.SIPARISDETAY AS sd
                 WHERE sd.SiparisID = s.SiparisID) AS d
    WHERE s.SiparisID = @SiparisID;
END;
GO

/* Personel, teslim adresi ve durumu günceller. Müşteri değiştirilemez.
   Durum 'Iptal' yapılırsa trigger stokları iade eder.
   Teslim edilmiş siparişin durumu geri alınamaz (yoksa önce geri alınıp sonra iptal edilebilirdi). */
CREATE OR ALTER PROCEDURE dbo.Siparis_Guncelle
    @SiparisID   INT,
    @PersonelID  INT,
    @AdresID     INT = NULL,
    @Durum       NVARCHAR(20)
AS
BEGIN
    SET NOCOUNT ON;

    DECLARE @MusteriID INT, @MevcutDurum NVARCHAR(20);
    SELECT @MusteriID = MusteriID, @MevcutDurum = Durum
    FROM dbo.SIPARIS WHERE SiparisID = @SiparisID;

    IF @MusteriID IS NULL
        THROW 50002, N'Sipariş bulunamadı.', 1;
    IF @MevcutDurum = N'Iptal'
        THROW 50005, N'İptal edilmiş sipariş değiştirilemez.', 1;
    IF @Durum IS NULL OR @Durum NOT IN (N'Hazirlaniyor', N'Kargoda', N'Teslim Edildi', N'Iptal')
        THROW 50001, N'Durum Hazirlaniyor, Kargoda, Teslim Edildi veya Iptal olmalıdır.', 1;
    IF @Durum = N'Iptal' AND @MevcutDurum = N'Teslim Edildi'
        THROW 50005, N'Teslim edilmiş sipariş iptal edilemez.', 1;
    IF @Durum <> N'Teslim Edildi' AND @MevcutDurum = N'Teslim Edildi'
        THROW 50005, N'Teslim edilmiş siparişin durumu değiştirilemez.', 1;
    IF NOT EXISTS (SELECT 1 FROM dbo.PERSONEL WHERE PersonelID = @PersonelID)
        THROW 50002, N'Personel bulunamadı.', 1;
    IF @AdresID IS NOT NULL
       AND NOT EXISTS (SELECT 1 FROM dbo.ADRES WHERE AdresID = @AdresID AND MusteriID = @MusteriID)
        THROW 50001, N'Seçilen adres bu müşteriye ait değil.', 1;

    UPDATE dbo.SIPARIS
       SET PersonelID = @PersonelID, AdresID = @AdresID, Durum = @Durum
     WHERE SiparisID = @SiparisID;
END;
GO

CREATE OR ALTER PROCEDURE dbo.Siparis_Iptal
    @SiparisID INT
AS
BEGIN
    SET NOCOUNT ON;

    DECLARE @MevcutDurum NVARCHAR(20);
    SELECT @MevcutDurum = Durum FROM dbo.SIPARIS WHERE SiparisID = @SiparisID;

    IF @MevcutDurum IS NULL
        THROW 50002, N'Sipariş bulunamadı.', 1;
    IF @MevcutDurum = N'Iptal'
        THROW 50005, N'Sipariş zaten iptal edilmiş.', 1;
    IF @MevcutDurum = N'Teslim Edildi'
        THROW 50005, N'Teslim edilmiş sipariş iptal edilemez.', 1;

    -- TR_SIPARIS_Durum trigger'ı kalemlerin stoklarını iade eder.
    UPDATE dbo.SIPARIS SET Durum = N'Iptal' WHERE SiparisID = @SiparisID;
END;
GO

/* Sadece iptal edilmiş siparişler silinebilir (stok zaten iade edilmiştir). */
CREATE OR ALTER PROCEDURE dbo.Siparis_Sil
    @SiparisID INT
AS
BEGIN
    SET NOCOUNT ON;
    SET XACT_ABORT ON;

    DECLARE @MevcutDurum NVARCHAR(20);
    SELECT @MevcutDurum = Durum FROM dbo.SIPARIS WHERE SiparisID = @SiparisID;

    IF @MevcutDurum IS NULL
        THROW 50002, N'Sipariş bulunamadı.', 1;
    IF @MevcutDurum <> N'Iptal'
        THROW 50005, N'Sadece iptal edilmiş siparişler silinebilir. Önce siparişi iptal edin.', 1;

    BEGIN TRY
        BEGIN TRANSACTION;
            DELETE dbo.ODEME   WHERE SiparisID = @SiparisID;
            DELETE dbo.SIPARIS WHERE SiparisID = @SiparisID;   -- kalemler CASCADE ile silinir,
                                                              -- stok hareketlerinin SiparisID'si NULL olur
        COMMIT TRANSACTION;
    END TRY
    BEGIN CATCH
        IF XACT_STATE() <> 0 ROLLBACK TRANSACTION;
        THROW;
    END CATCH;
END;
GO

/* =====================================================================
   SIPARISDETAY  (sadece 'Hazirlaniyor' durumundaki siparişlerin kalemleri
   değiştirilebilir; stok değişimini trigger yapar)
   ===================================================================== */

CREATE OR ALTER PROCEDURE dbo.SiparisDetay_Ekle
    @SiparisID  INT,
    @UrunID     INT,
    @Adet       INT,
    @DetayID    INT OUTPUT
AS
BEGIN
    SET NOCOUNT ON;

    DECLARE @Durum NVARCHAR(20), @Fiyat DECIMAL(10,2), @Stok INT;
    SELECT @Durum = Durum FROM dbo.SIPARIS WHERE SiparisID = @SiparisID;
    SELECT @Fiyat = Fiyat, @Stok = StokAdedi FROM dbo.URUN WHERE UrunID = @UrunID;

    IF @Durum IS NULL
        THROW 50002, N'Sipariş bulunamadı.', 1;
    IF @Fiyat IS NULL
        THROW 50002, N'Ürün bulunamadı.', 1;
    IF @Durum <> N'Hazirlaniyor'
        THROW 50005, N'Sadece hazırlanan siparişe ürün eklenebilir.', 1;
    IF @Adet IS NULL OR @Adet <= 0
        THROW 50001, N'Adet 0''dan büyük olmalıdır.', 1;
    IF EXISTS (SELECT 1 FROM dbo.SIPARISDETAY WHERE SiparisID = @SiparisID AND UrunID = @UrunID)
        THROW 50003, N'Bu ürün siparişte zaten var. Miktarı güncelleyin.', 1;
    IF @Stok < @Adet
        THROW 50005, N'Yetersiz stok.', 1;

    INSERT dbo.SIPARISDETAY (SiparisID, UrunID, Adet, BirimFiyat)
    VALUES (@SiparisID, @UrunID, @Adet, @Fiyat);
    SET @DetayID = SCOPE_IDENTITY();
END;
GO

CREATE OR ALTER PROCEDURE dbo.SiparisDetay_Listele
    @SiparisID INT
AS
BEGIN
    SET NOCOUNT ON;

    SELECT d.DetayID, d.SiparisID, d.UrunID, u.UrunAdi,
           d.Adet, d.BirimFiyat, d.Adet * d.BirimFiyat AS AraToplam
    FROM dbo.SIPARISDETAY AS d
    JOIN dbo.URUN AS u ON u.UrunID = d.UrunID
    WHERE d.SiparisID = @SiparisID
    ORDER BY u.UrunAdi;
END;
GO

CREATE OR ALTER PROCEDURE dbo.SiparisDetay_Getir
    @DetayID INT
AS
BEGIN
    SET NOCOUNT ON;

    IF NOT EXISTS (SELECT 1 FROM dbo.SIPARISDETAY WHERE DetayID = @DetayID)
        THROW 50002, N'Sipariş kalemi bulunamadı.', 1;

    SELECT d.DetayID, d.SiparisID, d.UrunID, u.UrunAdi,
           d.Adet, d.BirimFiyat, d.Adet * d.BirimFiyat AS AraToplam
    FROM dbo.SIPARISDETAY AS d
    JOIN dbo.URUN AS u ON u.UrunID = d.UrunID
    WHERE d.DetayID = @DetayID;
END;
GO

/* Sadece adet güncellenir (ürün ve sipariş değiştirilemez). */
CREATE OR ALTER PROCEDURE dbo.SiparisDetay_Guncelle
    @DetayID  INT,
    @Adet     INT
AS
BEGIN
    SET NOCOUNT ON;

    DECLARE @SiparisID INT, @UrunID INT, @MevcutAdet INT, @Durum NVARCHAR(20), @Stok INT;
    SELECT @SiparisID = SiparisID, @UrunID = UrunID, @MevcutAdet = Adet
    FROM dbo.SIPARISDETAY WHERE DetayID = @DetayID;

    IF @SiparisID IS NULL
        THROW 50002, N'Sipariş kalemi bulunamadı.', 1;
    IF @Adet IS NULL OR @Adet <= 0
        THROW 50001, N'Adet 0''dan büyük olmalıdır.', 1;

    SELECT @Durum = Durum FROM dbo.SIPARIS WHERE SiparisID = @SiparisID;
    SELECT @Stok = StokAdedi FROM dbo.URUN WHERE UrunID = @UrunID;

    IF @Durum <> N'Hazirlaniyor'
        THROW 50005, N'Sadece hazırlanan siparişin kalemleri değiştirilebilir.', 1;
    IF @Adet - @MevcutAdet > @Stok
        THROW 50005, N'Yetersiz stok.', 1;

    UPDATE dbo.SIPARISDETAY SET Adet = @Adet WHERE DetayID = @DetayID;
END;
GO

CREATE OR ALTER PROCEDURE dbo.SiparisDetay_Sil
    @DetayID INT
AS
BEGIN
    SET NOCOUNT ON;

    DECLARE @SiparisID INT, @Durum NVARCHAR(20);
    SELECT @SiparisID = SiparisID FROM dbo.SIPARISDETAY WHERE DetayID = @DetayID;

    IF @SiparisID IS NULL
        THROW 50002, N'Sipariş kalemi bulunamadı.', 1;

    SELECT @Durum = Durum FROM dbo.SIPARIS WHERE SiparisID = @SiparisID;

    IF @Durum <> N'Hazirlaniyor'
        THROW 50005, N'Sadece hazırlanan siparişin kalemleri silinebilir.', 1;
    IF (SELECT COUNT(*) FROM dbo.SIPARISDETAY WHERE SiparisID = @SiparisID) = 1
        THROW 50005, N'Siparişin son kalemi silinemez. Siparişi iptal edin.', 1;

    -- TR_SIPARISDETAY_Sil trigger'ı stoğu iade eder.
    DELETE dbo.SIPARISDETAY WHERE DetayID = @DetayID;
END;
GO

/* =====================================================================
   ODEME
   ===================================================================== */

CREATE OR ALTER PROCEDURE dbo.Odeme_Ekle
    @SiparisID     INT,
    @OdemeTuru     NVARCHAR(20),
    @TaksitSayisi  TINYINT = 1,
    @Tutar         DECIMAL(10,2),
    @OdemeID       INT OUTPUT
AS
BEGIN
    SET NOCOUNT ON;

    IF NOT EXISTS (SELECT 1 FROM dbo.SIPARIS WHERE SiparisID = @SiparisID)
        THROW 50002, N'Sipariş bulunamadı.', 1;
    IF @OdemeTuru IS NULL OR @OdemeTuru NOT IN (N'Nakit', N'Kredi Karti', N'Havale')
        THROW 50001, N'Ödeme türü Nakit, Kredi Karti veya Havale olmalıdır.', 1;
    IF @TaksitSayisi IS NULL OR @TaksitSayisi NOT BETWEEN 1 AND 12
        THROW 50001, N'Taksit sayısı 1 ile 12 arasında olmalıdır.', 1;
    IF @OdemeTuru <> N'Kredi Karti' AND @TaksitSayisi > 1
        THROW 50001, N'Taksit sadece kredi kartı ile yapılabilir.', 1;
    IF @Tutar IS NULL OR @Tutar <= 0
        THROW 50001, N'Tutar 0''dan büyük olmalıdır.', 1;

    INSERT dbo.ODEME (SiparisID, OdemeTuru, TaksitSayisi, Tutar)
    VALUES (@SiparisID, @OdemeTuru, @TaksitSayisi, @Tutar);
    SET @OdemeID = SCOPE_IDENTITY();
END;
GO

CREATE OR ALTER PROCEDURE dbo.Odeme_Listele
    @SiparisID INT = NULL            -- NULL ise tüm ödemeler
AS
BEGIN
    SET NOCOUNT ON;

    SELECT o.OdemeID, o.SiparisID, o.OdemeTuru, o.TaksitSayisi, o.Tutar,
           CAST(o.Tutar / o.TaksitSayisi AS DECIMAL(10,2)) AS TaksitTutari,
           o.OdemeTarihi
    FROM dbo.ODEME AS o
    WHERE @SiparisID IS NULL OR o.SiparisID = @SiparisID
    ORDER BY o.OdemeTarihi DESC, o.OdemeID DESC;
END;
GO

CREATE OR ALTER PROCEDURE dbo.Odeme_Getir
    @OdemeID INT
AS
BEGIN
    SET NOCOUNT ON;

    IF NOT EXISTS (SELECT 1 FROM dbo.ODEME WHERE OdemeID = @OdemeID)
        THROW 50002, N'Ödeme bulunamadı.', 1;

    SELECT OdemeID, SiparisID, OdemeTuru, TaksitSayisi, Tutar,
           CAST(Tutar / TaksitSayisi AS DECIMAL(10,2)) AS TaksitTutari, OdemeTarihi
    FROM dbo.ODEME WHERE OdemeID = @OdemeID;
END;
GO

CREATE OR ALTER PROCEDURE dbo.Odeme_Guncelle
    @OdemeID       INT,
    @OdemeTuru     NVARCHAR(20),
    @TaksitSayisi  TINYINT,
    @Tutar         DECIMAL(10,2)
AS
BEGIN
    SET NOCOUNT ON;

    IF NOT EXISTS (SELECT 1 FROM dbo.ODEME WHERE OdemeID = @OdemeID)
        THROW 50002, N'Ödeme bulunamadı.', 1;
    IF @OdemeTuru IS NULL OR @OdemeTuru NOT IN (N'Nakit', N'Kredi Karti', N'Havale')
        THROW 50001, N'Ödeme türü Nakit, Kredi Karti veya Havale olmalıdır.', 1;
    IF @TaksitSayisi IS NULL OR @TaksitSayisi NOT BETWEEN 1 AND 12
        THROW 50001, N'Taksit sayısı 1 ile 12 arasında olmalıdır.', 1;
    IF @OdemeTuru <> N'Kredi Karti' AND @TaksitSayisi > 1
        THROW 50001, N'Taksit sadece kredi kartı ile yapılabilir.', 1;
    IF @Tutar IS NULL OR @Tutar <= 0
        THROW 50001, N'Tutar 0''dan büyük olmalıdır.', 1;

    UPDATE dbo.ODEME
       SET OdemeTuru = @OdemeTuru, TaksitSayisi = @TaksitSayisi, Tutar = @Tutar
     WHERE OdemeID = @OdemeID;
END;
GO

CREATE OR ALTER PROCEDURE dbo.Odeme_Sil
    @OdemeID INT
AS
BEGIN
    SET NOCOUNT ON;

    IF NOT EXISTS (SELECT 1 FROM dbo.ODEME WHERE OdemeID = @OdemeID)
        THROW 50002, N'Ödeme bulunamadı.', 1;

    DELETE dbo.ODEME WHERE OdemeID = @OdemeID;
END;
GO

/* =====================================================================
   STOKHAREKET  (denetim günlüğü: Ekle, Listele, Getir)
   Ekle ile eklenen her kayıt, trigger aracılığıyla URUN.StokAdedi'ni değiştirir.
   ===================================================================== */

CREATE OR ALTER PROCEDURE dbo.StokHareket_Ekle
    @UrunID       INT,
    @HareketTipi  NVARCHAR(10),            -- Giris ya da Cikis
    @Adet         INT,
    @SiparisID    INT = NULL,
    @HareketID    INT OUTPUT
AS
BEGIN
    SET NOCOUNT ON;

    DECLARE @Stok INT;
    SELECT @Stok = StokAdedi FROM dbo.URUN WHERE UrunID = @UrunID;

    IF @Stok IS NULL
        THROW 50002, N'Ürün bulunamadı.', 1;
    IF @HareketTipi IS NULL OR @HareketTipi NOT IN (N'Giris', N'Cikis')
        THROW 50001, N'Hareket tipi Giris veya Cikis olmalıdır.', 1;
    IF @Adet IS NULL OR @Adet <= 0
        THROW 50001, N'Adet 0''dan büyük olmalıdır.', 1;
    IF @SiparisID IS NOT NULL AND NOT EXISTS (SELECT 1 FROM dbo.SIPARIS WHERE SiparisID = @SiparisID)
        THROW 50002, N'Sipariş bulunamadı.', 1;
    IF @HareketTipi = N'Cikis' AND @Stok < @Adet
        THROW 50005, N'Yetersiz stok.', 1;

    INSERT dbo.STOKHAREKET (UrunID, SiparisID, HareketTipi, Adet)
    VALUES (@UrunID, @SiparisID, @HareketTipi, @Adet);
    SET @HareketID = SCOPE_IDENTITY();
END;
GO

CREATE OR ALTER PROCEDURE dbo.StokHareket_Listele
    @UrunID INT = NULL               -- NULL ise tüm hareketler
AS
BEGIN
    SET NOCOUNT ON;

    SELECT h.HareketID, h.UrunID, u.UrunAdi, h.SiparisID,
           h.HareketTipi, h.Adet, h.HareketTarihi
    FROM dbo.STOKHAREKET AS h
    JOIN dbo.URUN AS u ON u.UrunID = h.UrunID
    WHERE @UrunID IS NULL OR h.UrunID = @UrunID
    ORDER BY h.HareketTarihi DESC, h.HareketID DESC;
END;
GO

CREATE OR ALTER PROCEDURE dbo.StokHareket_Getir
    @HareketID INT
AS
BEGIN
    SET NOCOUNT ON;

    IF NOT EXISTS (SELECT 1 FROM dbo.STOKHAREKET WHERE HareketID = @HareketID)
        THROW 50002, N'Stok hareketi bulunamadı.', 1;

    SELECT h.HareketID, h.UrunID, u.UrunAdi, h.SiparisID,
           h.HareketTipi, h.Adet, h.HareketTarihi
    FROM dbo.STOKHAREKET AS h
    JOIN dbo.URUN AS u ON u.UrunID = h.UrunID
    WHERE h.HareketID = @HareketID;
END;
GO

/* =====================================================================
   URUNFIYATLOG  (denetim günlüğü: sadece Listele)
   ===================================================================== */

CREATE OR ALTER PROCEDURE dbo.UrunFiyatLog_Listele
    @UrunID INT = NULL               -- NULL ise tüm ürünler
AS
BEGIN
    SET NOCOUNT ON;

    SELECT l.LogID, l.UrunID, u.UrunAdi, l.EskiFiyat, l.YeniFiyat,
           l.YeniFiyat - l.EskiFiyat AS Fark, l.DegisimTarihi, l.Kullanici
    FROM dbo.URUNFIYATLOG AS l
    JOIN dbo.URUN AS u ON u.UrunID = l.UrunID
    WHERE @UrunID IS NULL OR l.UrunID = @UrunID
    ORDER BY l.DegisimTarihi DESC, l.LogID DESC;
END;
GO
