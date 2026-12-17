/* =====================================================================
   03_sp_musteri_urun.sql
   Amaç : MUSTERI ve URUN tabloları için CRUD stored procedure'leri.
   Önce : 01_tablolar.sql çalıştırılmış olmalı.
   Not  : Procedure'ler CREATE OR ALTER ile yazıldığı için dosya tekrar çalıştırılabilir.

   Hata numaraları (THROW) tüm projede aynı anlamdadır:
     50001 = geçersiz / boş girdi
     50002 = kayıt bulunamadı
     50003 = tekrar eden kayıt (UNIQUE)
     50004 = bağlı kayıtlar olduğu için silinemez
     50005 = iş kuralı ihlali (stok, sipariş durumu vb.)
   ===================================================================== */

USE Cagan_Music;
GO

/* =====================================================================
   MUSTERI
   ===================================================================== */

CREATE OR ALTER PROCEDURE dbo.Musteri_Ekle
    @Ad         NVARCHAR(50),
    @Soyad      NVARCHAR(50),
    @Email      NVARCHAR(100),
    @Telefon    NVARCHAR(20) = NULL,
    @MusteriID  INT OUTPUT
AS
BEGIN
    SET NOCOUNT ON;

    IF NULLIF(LTRIM(RTRIM(@Ad)), N'') IS NULL
        THROW 50001, N'Ad boş olamaz.', 1;
    IF NULLIF(LTRIM(RTRIM(@Soyad)), N'') IS NULL
        THROW 50001, N'Soyad boş olamaz.', 1;
    IF @Email IS NULL OR @Email NOT LIKE N'%_@_%._%'
        THROW 50001, N'Geçerli bir e-posta adresi giriniz.', 1;
    IF EXISTS (SELECT 1 FROM dbo.MUSTERI WHERE Email = @Email)
        THROW 50003, N'Bu e-posta adresiyle kayıtlı bir müşteri zaten var.', 1;

    INSERT dbo.MUSTERI (Ad, Soyad, Email, Telefon)
    VALUES (LTRIM(RTRIM(@Ad)), LTRIM(RTRIM(@Soyad)), LTRIM(RTRIM(@Email)), NULLIF(LTRIM(RTRIM(@Telefon)), N''));

    SET @MusteriID = SCOPE_IDENTITY();
END;
GO

CREATE OR ALTER PROCEDURE dbo.Musteri_Listele
    @Aranan NVARCHAR(100) = NULL      -- ad, soyad veya e-postada arar; NULL ise hepsi
AS
BEGIN
    SET NOCOUNT ON;

    SELECT MusteriID, Ad, Soyad, Email, Telefon, KayitTarihi
    FROM dbo.MUSTERI
    WHERE @Aranan IS NULL
       OR Ad    LIKE N'%' + @Aranan + N'%'
       OR Soyad LIKE N'%' + @Aranan + N'%'
       OR Email LIKE N'%' + @Aranan + N'%'
    ORDER BY Soyad, Ad;
END;
GO

CREATE OR ALTER PROCEDURE dbo.Musteri_Getir
    @MusteriID INT
AS
BEGIN
    SET NOCOUNT ON;

    IF NOT EXISTS (SELECT 1 FROM dbo.MUSTERI WHERE MusteriID = @MusteriID)
        THROW 50002, N'Müşteri bulunamadı.', 1;

    SELECT MusteriID, Ad, Soyad, Email, Telefon, KayitTarihi
    FROM dbo.MUSTERI
    WHERE MusteriID = @MusteriID;
END;
GO

CREATE OR ALTER PROCEDURE dbo.Musteri_Guncelle
    @MusteriID  INT,
    @Ad         NVARCHAR(50),
    @Soyad      NVARCHAR(50),
    @Email      NVARCHAR(100),
    @Telefon    NVARCHAR(20) = NULL
AS
BEGIN
    SET NOCOUNT ON;

    IF NOT EXISTS (SELECT 1 FROM dbo.MUSTERI WHERE MusteriID = @MusteriID)
        THROW 50002, N'Müşteri bulunamadı.', 1;
    IF NULLIF(LTRIM(RTRIM(@Ad)), N'') IS NULL
        THROW 50001, N'Ad boş olamaz.', 1;
    IF NULLIF(LTRIM(RTRIM(@Soyad)), N'') IS NULL
        THROW 50001, N'Soyad boş olamaz.', 1;
    IF @Email IS NULL OR @Email NOT LIKE N'%_@_%._%'
        THROW 50001, N'Geçerli bir e-posta adresi giriniz.', 1;
    IF EXISTS (SELECT 1 FROM dbo.MUSTERI WHERE Email = @Email AND MusteriID <> @MusteriID)
        THROW 50003, N'Bu e-posta adresi başka bir müşteriye ait.', 1;

    UPDATE dbo.MUSTERI
       SET Ad      = LTRIM(RTRIM(@Ad)),
           Soyad   = LTRIM(RTRIM(@Soyad)),
           Email   = LTRIM(RTRIM(@Email)),
           Telefon = NULLIF(LTRIM(RTRIM(@Telefon)), N'')
     WHERE MusteriID = @MusteriID;
END;
GO

CREATE OR ALTER PROCEDURE dbo.Musteri_Sil
    @MusteriID INT
AS
BEGIN
    SET NOCOUNT ON;
    SET XACT_ABORT ON;

    IF NOT EXISTS (SELECT 1 FROM dbo.MUSTERI WHERE MusteriID = @MusteriID)
        THROW 50002, N'Müşteri bulunamadı.', 1;
    IF EXISTS (SELECT 1 FROM dbo.SIPARIS WHERE MusteriID = @MusteriID)
        THROW 50004, N'Siparişi olan müşteri silinemez.', 1;

    BEGIN TRY
        BEGIN TRANSACTION;
            DELETE dbo.ADRES   WHERE MusteriID = @MusteriID;   -- önce adresleri
            DELETE dbo.MUSTERI WHERE MusteriID = @MusteriID;
        COMMIT TRANSACTION;
    END TRY
    BEGIN CATCH
        IF XACT_STATE() <> 0 ROLLBACK TRANSACTION;
        THROW;
    END CATCH;
END;
GO

/* =====================================================================
   URUN
   Not: Stok adedi doğrudan değiştirilmez. Stok, STOKHAREKET kayıtlarıyla
        (06_triggers.sql içindeki trigger aracılığıyla) güncellenir.
   ===================================================================== */

CREATE OR ALTER PROCEDURE dbo.Urun_Ekle
    @UrunAdi        NVARCHAR(100),
    @KategoriID     INT,
    @MarkaID        INT,
    @TedarikciID    INT,
    @Fiyat          DECIMAL(10,2),
    @BaslangicStok  INT = 0,             -- > 0 ise stok girişi olarak kaydedilir
    @Aciklama       NVARCHAR(500) = NULL,
    @UrunID         INT OUTPUT
AS
BEGIN
    SET NOCOUNT ON;
    SET XACT_ABORT ON;

    IF NULLIF(LTRIM(RTRIM(@UrunAdi)), N'') IS NULL
        THROW 50001, N'Ürün adı boş olamaz.', 1;
    IF @Fiyat IS NULL OR @Fiyat < 0
        THROW 50001, N'Fiyat 0 veya daha büyük olmalıdır.', 1;
    IF @BaslangicStok IS NULL OR @BaslangicStok < 0
        THROW 50001, N'Başlangıç stoku negatif olamaz.', 1;
    IF NOT EXISTS (SELECT 1 FROM dbo.KATEGORI WHERE KategoriID = @KategoriID)
        THROW 50002, N'Kategori bulunamadı.', 1;
    IF NOT EXISTS (SELECT 1 FROM dbo.MARKA WHERE MarkaID = @MarkaID)
        THROW 50002, N'Marka bulunamadı.', 1;
    IF NOT EXISTS (SELECT 1 FROM dbo.TEDARIKCI WHERE TedarikciID = @TedarikciID)
        THROW 50002, N'Tedarikçi bulunamadı.', 1;

    BEGIN TRY
        BEGIN TRANSACTION;
            INSERT dbo.URUN (UrunAdi, KategoriID, MarkaID, TedarikciID, Fiyat, Aciklama)
            VALUES (LTRIM(RTRIM(@UrunAdi)), @KategoriID, @MarkaID, @TedarikciID, @Fiyat, NULLIF(LTRIM(RTRIM(@Aciklama)), N''));

            SET @UrunID = SCOPE_IDENTITY();

            IF @BaslangicStok > 0
                INSERT dbo.STOKHAREKET (UrunID, HareketTipi, Adet)
                VALUES (@UrunID, N'Giris', @BaslangicStok);   -- trigger URUN.StokAdedi'ni artırır
        COMMIT TRANSACTION;
    END TRY
    BEGIN CATCH
        IF XACT_STATE() <> 0 ROLLBACK TRANSACTION;
        THROW;
    END CATCH;
END;
GO

CREATE OR ALTER PROCEDURE dbo.Urun_Listele
    @Aranan      NVARCHAR(100) = NULL,   -- ürün adında arar
    @KategoriID  INT = NULL              -- NULL ise tüm kategoriler
AS
BEGIN
    SET NOCOUNT ON;

    SELECT u.UrunID, u.UrunAdi,
           k.KategoriAdi, m.MarkaAdi, t.FirmaAdi AS Tedarikci,
           u.Fiyat, u.StokAdedi, u.Aciklama
    FROM dbo.URUN AS u
    JOIN dbo.KATEGORI  AS k ON k.KategoriID  = u.KategoriID
    JOIN dbo.MARKA     AS m ON m.MarkaID     = u.MarkaID
    JOIN dbo.TEDARIKCI AS t ON t.TedarikciID = u.TedarikciID
    WHERE (@Aranan IS NULL OR u.UrunAdi LIKE N'%' + @Aranan + N'%')
      AND (@KategoriID IS NULL OR u.KategoriID = @KategoriID)
    ORDER BY u.UrunAdi;
END;
GO

CREATE OR ALTER PROCEDURE dbo.Urun_Getir
    @UrunID INT
AS
BEGIN
    SET NOCOUNT ON;

    IF NOT EXISTS (SELECT 1 FROM dbo.URUN WHERE UrunID = @UrunID)
        THROW 50002, N'Ürün bulunamadı.', 1;

    SELECT u.UrunID, u.UrunAdi, u.KategoriID, k.KategoriAdi,
           u.MarkaID, m.MarkaAdi, u.TedarikciID, t.FirmaAdi AS Tedarikci,
           u.Fiyat, u.StokAdedi, u.Aciklama
    FROM dbo.URUN AS u
    JOIN dbo.KATEGORI  AS k ON k.KategoriID  = u.KategoriID
    JOIN dbo.MARKA     AS m ON m.MarkaID     = u.MarkaID
    JOIN dbo.TEDARIKCI AS t ON t.TedarikciID = u.TedarikciID
    WHERE u.UrunID = @UrunID;
END;
GO

CREATE OR ALTER PROCEDURE dbo.Urun_Guncelle
    @UrunID       INT,
    @UrunAdi      NVARCHAR(100),
    @KategoriID   INT,
    @MarkaID      INT,
    @TedarikciID  INT,
    @Fiyat        DECIMAL(10,2),
    @Aciklama     NVARCHAR(500) = NULL
AS
BEGIN
    SET NOCOUNT ON;

    IF NOT EXISTS (SELECT 1 FROM dbo.URUN WHERE UrunID = @UrunID)
        THROW 50002, N'Ürün bulunamadı.', 1;
    IF NULLIF(LTRIM(RTRIM(@UrunAdi)), N'') IS NULL
        THROW 50001, N'Ürün adı boş olamaz.', 1;
    IF @Fiyat IS NULL OR @Fiyat < 0
        THROW 50001, N'Fiyat 0 veya daha büyük olmalıdır.', 1;
    IF NOT EXISTS (SELECT 1 FROM dbo.KATEGORI WHERE KategoriID = @KategoriID)
        THROW 50002, N'Kategori bulunamadı.', 1;
    IF NOT EXISTS (SELECT 1 FROM dbo.MARKA WHERE MarkaID = @MarkaID)
        THROW 50002, N'Marka bulunamadı.', 1;
    IF NOT EXISTS (SELECT 1 FROM dbo.TEDARIKCI WHERE TedarikciID = @TedarikciID)
        THROW 50002, N'Tedarikçi bulunamadı.', 1;

    -- Fiyat değişirse TR_URUN_FiyatLog trigger'ı URUNFIYATLOG'a kayıt atar.
    UPDATE dbo.URUN
       SET UrunAdi     = LTRIM(RTRIM(@UrunAdi)),
           KategoriID  = @KategoriID,
           MarkaID     = @MarkaID,
           TedarikciID = @TedarikciID,
           Fiyat       = @Fiyat,
           Aciklama    = NULLIF(LTRIM(RTRIM(@Aciklama)), N'')
     WHERE UrunID = @UrunID;
END;
GO

CREATE OR ALTER PROCEDURE dbo.Urun_Sil
    @UrunID INT
AS
BEGIN
    SET NOCOUNT ON;
    SET XACT_ABORT ON;

    IF NOT EXISTS (SELECT 1 FROM dbo.URUN WHERE UrunID = @UrunID)
        THROW 50002, N'Ürün bulunamadı.', 1;
    IF EXISTS (SELECT 1 FROM dbo.SIPARISDETAY WHERE UrunID = @UrunID)
        THROW 50004, N'Satış kaydı olan ürün silinemez.', 1;

    BEGIN TRY
        BEGIN TRANSACTION;
            DELETE dbo.URUNFIYATLOG WHERE UrunID = @UrunID;   -- ürünün geçmiş kayıtları
            DELETE dbo.STOKHAREKET  WHERE UrunID = @UrunID;
            DELETE dbo.URUN         WHERE UrunID = @UrunID;
        COMMIT TRANSACTION;
    END TRY
    BEGIN CATCH
        IF XACT_STATE() <> 0 ROLLBACK TRANSACTION;
        THROW;
    END CATCH;
END;
GO
