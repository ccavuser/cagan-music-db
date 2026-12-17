/* =====================================================================
   04_sp_katalog.sql
   Amaç : KATEGORI, MARKA, TEDARIKCI, PERSONEL ve ADRES tabloları için
          CRUD stored procedure'leri.
   Önce : 01_tablolar.sql çalıştırılmış olmalı.
   Hata numaraları için 03_sp_musteri_urun.sql başındaki listeye bak.
   ===================================================================== */

USE Cagan_Music;
GO

/* =====================================================================
   KATEGORI
   ===================================================================== */

CREATE OR ALTER PROCEDURE dbo.Kategori_Ekle
    @KategoriAdi  NVARCHAR(50),
    @KategoriID   INT OUTPUT
AS
BEGIN
    SET NOCOUNT ON;

    IF NULLIF(LTRIM(RTRIM(@KategoriAdi)), N'') IS NULL
        THROW 50001, N'Kategori adı boş olamaz.', 1;
    IF EXISTS (SELECT 1 FROM dbo.KATEGORI WHERE KategoriAdi = LTRIM(RTRIM(@KategoriAdi)))
        THROW 50003, N'Bu kategori zaten var.', 1;

    INSERT dbo.KATEGORI (KategoriAdi) VALUES (LTRIM(RTRIM(@KategoriAdi)));
    SET @KategoriID = SCOPE_IDENTITY();
END;
GO

CREATE OR ALTER PROCEDURE dbo.Kategori_Listele
AS
BEGIN
    SET NOCOUNT ON;

    SELECT k.KategoriID, k.KategoriAdi, COUNT(u.UrunID) AS UrunSayisi
    FROM dbo.KATEGORI AS k
    LEFT JOIN dbo.URUN AS u ON u.KategoriID = k.KategoriID
    GROUP BY k.KategoriID, k.KategoriAdi
    ORDER BY k.KategoriAdi;
END;
GO

CREATE OR ALTER PROCEDURE dbo.Kategori_Getir
    @KategoriID INT
AS
BEGIN
    SET NOCOUNT ON;

    IF NOT EXISTS (SELECT 1 FROM dbo.KATEGORI WHERE KategoriID = @KategoriID)
        THROW 50002, N'Kategori bulunamadı.', 1;

    SELECT KategoriID, KategoriAdi FROM dbo.KATEGORI WHERE KategoriID = @KategoriID;
END;
GO

CREATE OR ALTER PROCEDURE dbo.Kategori_Guncelle
    @KategoriID   INT,
    @KategoriAdi  NVARCHAR(50)
AS
BEGIN
    SET NOCOUNT ON;

    IF NOT EXISTS (SELECT 1 FROM dbo.KATEGORI WHERE KategoriID = @KategoriID)
        THROW 50002, N'Kategori bulunamadı.', 1;
    IF NULLIF(LTRIM(RTRIM(@KategoriAdi)), N'') IS NULL
        THROW 50001, N'Kategori adı boş olamaz.', 1;
    IF EXISTS (SELECT 1 FROM dbo.KATEGORI
               WHERE KategoriAdi = LTRIM(RTRIM(@KategoriAdi)) AND KategoriID <> @KategoriID)
        THROW 50003, N'Bu kategori adı zaten kullanılıyor.', 1;

    UPDATE dbo.KATEGORI SET KategoriAdi = LTRIM(RTRIM(@KategoriAdi)) WHERE KategoriID = @KategoriID;
END;
GO

CREATE OR ALTER PROCEDURE dbo.Kategori_Sil
    @KategoriID INT
AS
BEGIN
    SET NOCOUNT ON;

    IF NOT EXISTS (SELECT 1 FROM dbo.KATEGORI WHERE KategoriID = @KategoriID)
        THROW 50002, N'Kategori bulunamadı.', 1;
    IF EXISTS (SELECT 1 FROM dbo.URUN WHERE KategoriID = @KategoriID)
        THROW 50004, N'Ürünü olan kategori silinemez.', 1;

    DELETE dbo.KATEGORI WHERE KategoriID = @KategoriID;
END;
GO

/* =====================================================================
   MARKA
   ===================================================================== */

CREATE OR ALTER PROCEDURE dbo.Marka_Ekle
    @MarkaAdi  NVARCHAR(50),
    @Ulke      NVARCHAR(50) = NULL,
    @MarkaID   INT OUTPUT
AS
BEGIN
    SET NOCOUNT ON;

    IF NULLIF(LTRIM(RTRIM(@MarkaAdi)), N'') IS NULL
        THROW 50001, N'Marka adı boş olamaz.', 1;
    IF EXISTS (SELECT 1 FROM dbo.MARKA WHERE MarkaAdi = LTRIM(RTRIM(@MarkaAdi)))
        THROW 50003, N'Bu marka zaten var.', 1;

    INSERT dbo.MARKA (MarkaAdi, Ulke)
    VALUES (LTRIM(RTRIM(@MarkaAdi)), NULLIF(LTRIM(RTRIM(@Ulke)), N''));
    SET @MarkaID = SCOPE_IDENTITY();
END;
GO

CREATE OR ALTER PROCEDURE dbo.Marka_Listele
AS
BEGIN
    SET NOCOUNT ON;

    SELECT m.MarkaID, m.MarkaAdi, m.Ulke, COUNT(u.UrunID) AS UrunSayisi
    FROM dbo.MARKA AS m
    LEFT JOIN dbo.URUN AS u ON u.MarkaID = m.MarkaID
    GROUP BY m.MarkaID, m.MarkaAdi, m.Ulke
    ORDER BY m.MarkaAdi;
END;
GO

CREATE OR ALTER PROCEDURE dbo.Marka_Getir
    @MarkaID INT
AS
BEGIN
    SET NOCOUNT ON;

    IF NOT EXISTS (SELECT 1 FROM dbo.MARKA WHERE MarkaID = @MarkaID)
        THROW 50002, N'Marka bulunamadı.', 1;

    SELECT MarkaID, MarkaAdi, Ulke FROM dbo.MARKA WHERE MarkaID = @MarkaID;
END;
GO

CREATE OR ALTER PROCEDURE dbo.Marka_Guncelle
    @MarkaID   INT,
    @MarkaAdi  NVARCHAR(50),
    @Ulke      NVARCHAR(50) = NULL
AS
BEGIN
    SET NOCOUNT ON;

    IF NOT EXISTS (SELECT 1 FROM dbo.MARKA WHERE MarkaID = @MarkaID)
        THROW 50002, N'Marka bulunamadı.', 1;
    IF NULLIF(LTRIM(RTRIM(@MarkaAdi)), N'') IS NULL
        THROW 50001, N'Marka adı boş olamaz.', 1;
    IF EXISTS (SELECT 1 FROM dbo.MARKA WHERE MarkaAdi = LTRIM(RTRIM(@MarkaAdi)) AND MarkaID <> @MarkaID)
        THROW 50003, N'Bu marka adı zaten kullanılıyor.', 1;

    UPDATE dbo.MARKA
       SET MarkaAdi = LTRIM(RTRIM(@MarkaAdi)),
           Ulke     = NULLIF(LTRIM(RTRIM(@Ulke)), N'')
     WHERE MarkaID = @MarkaID;
END;
GO

CREATE OR ALTER PROCEDURE dbo.Marka_Sil
    @MarkaID INT
AS
BEGIN
    SET NOCOUNT ON;

    IF NOT EXISTS (SELECT 1 FROM dbo.MARKA WHERE MarkaID = @MarkaID)
        THROW 50002, N'Marka bulunamadı.', 1;
    IF EXISTS (SELECT 1 FROM dbo.URUN WHERE MarkaID = @MarkaID)
        THROW 50004, N'Ürünü olan marka silinemez.', 1;

    DELETE dbo.MARKA WHERE MarkaID = @MarkaID;
END;
GO

/* =====================================================================
   TEDARIKCI
   ===================================================================== */

CREATE OR ALTER PROCEDURE dbo.Tedarikci_Ekle
    @FirmaAdi     NVARCHAR(100),
    @Telefon      NVARCHAR(20) = NULL,
    @Email        NVARCHAR(100) = NULL,
    @TedarikciID  INT OUTPUT
AS
BEGIN
    SET NOCOUNT ON;

    IF NULLIF(LTRIM(RTRIM(@FirmaAdi)), N'') IS NULL
        THROW 50001, N'Firma adı boş olamaz.', 1;
    IF NULLIF(LTRIM(RTRIM(@Email)), N'') IS NOT NULL AND @Email NOT LIKE N'%_@_%._%'
        THROW 50001, N'E-posta adresi geçerli değil.', 1;

    INSERT dbo.TEDARIKCI (FirmaAdi, Telefon, Email)
    VALUES (LTRIM(RTRIM(@FirmaAdi)), NULLIF(LTRIM(RTRIM(@Telefon)), N''), NULLIF(LTRIM(RTRIM(@Email)), N''));
    SET @TedarikciID = SCOPE_IDENTITY();
END;
GO

CREATE OR ALTER PROCEDURE dbo.Tedarikci_Listele
AS
BEGIN
    SET NOCOUNT ON;

    SELECT t.TedarikciID, t.FirmaAdi, t.Telefon, t.Email, COUNT(u.UrunID) AS UrunSayisi
    FROM dbo.TEDARIKCI AS t
    LEFT JOIN dbo.URUN AS u ON u.TedarikciID = t.TedarikciID
    GROUP BY t.TedarikciID, t.FirmaAdi, t.Telefon, t.Email
    ORDER BY t.FirmaAdi;
END;
GO

CREATE OR ALTER PROCEDURE dbo.Tedarikci_Getir
    @TedarikciID INT
AS
BEGIN
    SET NOCOUNT ON;

    IF NOT EXISTS (SELECT 1 FROM dbo.TEDARIKCI WHERE TedarikciID = @TedarikciID)
        THROW 50002, N'Tedarikçi bulunamadı.', 1;

    SELECT TedarikciID, FirmaAdi, Telefon, Email FROM dbo.TEDARIKCI WHERE TedarikciID = @TedarikciID;
END;
GO

CREATE OR ALTER PROCEDURE dbo.Tedarikci_Guncelle
    @TedarikciID  INT,
    @FirmaAdi     NVARCHAR(100),
    @Telefon      NVARCHAR(20) = NULL,
    @Email        NVARCHAR(100) = NULL
AS
BEGIN
    SET NOCOUNT ON;

    IF NOT EXISTS (SELECT 1 FROM dbo.TEDARIKCI WHERE TedarikciID = @TedarikciID)
        THROW 50002, N'Tedarikçi bulunamadı.', 1;
    IF NULLIF(LTRIM(RTRIM(@FirmaAdi)), N'') IS NULL
        THROW 50001, N'Firma adı boş olamaz.', 1;
    IF NULLIF(LTRIM(RTRIM(@Email)), N'') IS NOT NULL AND @Email NOT LIKE N'%_@_%._%'
        THROW 50001, N'E-posta adresi geçerli değil.', 1;

    UPDATE dbo.TEDARIKCI
       SET FirmaAdi = LTRIM(RTRIM(@FirmaAdi)),
           Telefon  = NULLIF(LTRIM(RTRIM(@Telefon)), N''),
           Email    = NULLIF(LTRIM(RTRIM(@Email)), N'')
     WHERE TedarikciID = @TedarikciID;
END;
GO

CREATE OR ALTER PROCEDURE dbo.Tedarikci_Sil
    @TedarikciID INT
AS
BEGIN
    SET NOCOUNT ON;

    IF NOT EXISTS (SELECT 1 FROM dbo.TEDARIKCI WHERE TedarikciID = @TedarikciID)
        THROW 50002, N'Tedarikçi bulunamadı.', 1;
    IF EXISTS (SELECT 1 FROM dbo.URUN WHERE TedarikciID = @TedarikciID)
        THROW 50004, N'Ürünü olan tedarikçi silinemez.', 1;

    DELETE dbo.TEDARIKCI WHERE TedarikciID = @TedarikciID;
END;
GO

/* =====================================================================
   PERSONEL
   ===================================================================== */

CREATE OR ALTER PROCEDURE dbo.Personel_Ekle
    @Ad                NVARCHAR(50),
    @Soyad             NVARCHAR(50),
    @Gorev             NVARCHAR(50),
    @IseBaslamaTarihi  DATE = NULL,
    @PersonelID        INT OUTPUT
AS
BEGIN
    SET NOCOUNT ON;

    IF NULLIF(LTRIM(RTRIM(@Ad)), N'') IS NULL
        THROW 50001, N'Ad boş olamaz.', 1;
    IF NULLIF(LTRIM(RTRIM(@Soyad)), N'') IS NULL
        THROW 50001, N'Soyad boş olamaz.', 1;
    IF NULLIF(LTRIM(RTRIM(@Gorev)), N'') IS NULL
        THROW 50001, N'Görev boş olamaz.', 1;

    INSERT dbo.PERSONEL (Ad, Soyad, Gorev, IseBaslamaTarihi)
    VALUES (LTRIM(RTRIM(@Ad)), LTRIM(RTRIM(@Soyad)), LTRIM(RTRIM(@Gorev)), @IseBaslamaTarihi);
    SET @PersonelID = SCOPE_IDENTITY();
END;
GO

CREATE OR ALTER PROCEDURE dbo.Personel_Listele
AS
BEGIN
    SET NOCOUNT ON;

    SELECT PersonelID, Ad, Soyad, Gorev, IseBaslamaTarihi
    FROM dbo.PERSONEL
    ORDER BY Soyad, Ad;
END;
GO

CREATE OR ALTER PROCEDURE dbo.Personel_Getir
    @PersonelID INT
AS
BEGIN
    SET NOCOUNT ON;

    IF NOT EXISTS (SELECT 1 FROM dbo.PERSONEL WHERE PersonelID = @PersonelID)
        THROW 50002, N'Personel bulunamadı.', 1;

    SELECT PersonelID, Ad, Soyad, Gorev, IseBaslamaTarihi
    FROM dbo.PERSONEL WHERE PersonelID = @PersonelID;
END;
GO

CREATE OR ALTER PROCEDURE dbo.Personel_Guncelle
    @PersonelID        INT,
    @Ad                NVARCHAR(50),
    @Soyad             NVARCHAR(50),
    @Gorev             NVARCHAR(50),
    @IseBaslamaTarihi  DATE = NULL
AS
BEGIN
    SET NOCOUNT ON;

    IF NOT EXISTS (SELECT 1 FROM dbo.PERSONEL WHERE PersonelID = @PersonelID)
        THROW 50002, N'Personel bulunamadı.', 1;
    IF NULLIF(LTRIM(RTRIM(@Ad)), N'') IS NULL
        THROW 50001, N'Ad boş olamaz.', 1;
    IF NULLIF(LTRIM(RTRIM(@Soyad)), N'') IS NULL
        THROW 50001, N'Soyad boş olamaz.', 1;
    IF NULLIF(LTRIM(RTRIM(@Gorev)), N'') IS NULL
        THROW 50001, N'Görev boş olamaz.', 1;

    UPDATE dbo.PERSONEL
       SET Ad = LTRIM(RTRIM(@Ad)), Soyad = LTRIM(RTRIM(@Soyad)),
           Gorev = LTRIM(RTRIM(@Gorev)), IseBaslamaTarihi = @IseBaslamaTarihi
     WHERE PersonelID = @PersonelID;
END;
GO

CREATE OR ALTER PROCEDURE dbo.Personel_Sil
    @PersonelID INT
AS
BEGIN
    SET NOCOUNT ON;

    IF NOT EXISTS (SELECT 1 FROM dbo.PERSONEL WHERE PersonelID = @PersonelID)
        THROW 50002, N'Personel bulunamadı.', 1;
    IF EXISTS (SELECT 1 FROM dbo.SIPARIS WHERE PersonelID = @PersonelID)
        THROW 50004, N'Siparişi olan personel silinemez.', 1;

    DELETE dbo.PERSONEL WHERE PersonelID = @PersonelID;
END;
GO

/* =====================================================================
   ADRES
   ===================================================================== */

CREATE OR ALTER PROCEDURE dbo.Adres_Ekle
    @MusteriID  INT,
    @Baslik     NVARCHAR(50),
    @Sehir      NVARCHAR(50),
    @Ilce       NVARCHAR(50),
    @AcikAdres  NVARCHAR(200),
    @AdresID    INT OUTPUT
AS
BEGIN
    SET NOCOUNT ON;

    IF NOT EXISTS (SELECT 1 FROM dbo.MUSTERI WHERE MusteriID = @MusteriID)
        THROW 50002, N'Müşteri bulunamadı.', 1;
    IF NULLIF(LTRIM(RTRIM(@Baslik)), N'') IS NULL
        THROW 50001, N'Adres başlığı boş olamaz.', 1;
    IF NULLIF(LTRIM(RTRIM(@Sehir)), N'') IS NULL OR NULLIF(LTRIM(RTRIM(@Ilce)), N'') IS NULL
        THROW 50001, N'Şehir ve ilçe boş olamaz.', 1;
    IF NULLIF(LTRIM(RTRIM(@AcikAdres)), N'') IS NULL
        THROW 50001, N'Açık adres boş olamaz.', 1;

    INSERT dbo.ADRES (MusteriID, Baslik, Sehir, Ilce, AcikAdres)
    VALUES (@MusteriID, LTRIM(RTRIM(@Baslik)), LTRIM(RTRIM(@Sehir)), LTRIM(RTRIM(@Ilce)), LTRIM(RTRIM(@AcikAdres)));
    SET @AdresID = SCOPE_IDENTITY();
END;
GO

CREATE OR ALTER PROCEDURE dbo.Adres_Listele
    @MusteriID INT = NULL            -- NULL ise tüm adresler
AS
BEGIN
    SET NOCOUNT ON;

    SELECT a.AdresID, a.MusteriID, m.Ad + N' ' + m.Soyad AS Musteri,
           a.Baslik, a.Sehir, a.Ilce, a.AcikAdres
    FROM dbo.ADRES AS a
    JOIN dbo.MUSTERI AS m ON m.MusteriID = a.MusteriID
    WHERE @MusteriID IS NULL OR a.MusteriID = @MusteriID
    ORDER BY m.Soyad, m.Ad, a.Baslik;
END;
GO

CREATE OR ALTER PROCEDURE dbo.Adres_Getir
    @AdresID INT
AS
BEGIN
    SET NOCOUNT ON;

    IF NOT EXISTS (SELECT 1 FROM dbo.ADRES WHERE AdresID = @AdresID)
        THROW 50002, N'Adres bulunamadı.', 1;

    SELECT AdresID, MusteriID, Baslik, Sehir, Ilce, AcikAdres
    FROM dbo.ADRES WHERE AdresID = @AdresID;
END;
GO

CREATE OR ALTER PROCEDURE dbo.Adres_Guncelle
    @AdresID    INT,
    @Baslik     NVARCHAR(50),
    @Sehir      NVARCHAR(50),
    @Ilce       NVARCHAR(50),
    @AcikAdres  NVARCHAR(200)
AS
BEGIN
    SET NOCOUNT ON;

    IF NOT EXISTS (SELECT 1 FROM dbo.ADRES WHERE AdresID = @AdresID)
        THROW 50002, N'Adres bulunamadı.', 1;
    IF NULLIF(LTRIM(RTRIM(@Baslik)), N'') IS NULL
        THROW 50001, N'Adres başlığı boş olamaz.', 1;
    IF NULLIF(LTRIM(RTRIM(@Sehir)), N'') IS NULL OR NULLIF(LTRIM(RTRIM(@Ilce)), N'') IS NULL
        THROW 50001, N'Şehir ve ilçe boş olamaz.', 1;
    IF NULLIF(LTRIM(RTRIM(@AcikAdres)), N'') IS NULL
        THROW 50001, N'Açık adres boş olamaz.', 1;

    -- Adresin sahibi (MusteriID) değiştirilemez.
    UPDATE dbo.ADRES
       SET Baslik = LTRIM(RTRIM(@Baslik)), Sehir = LTRIM(RTRIM(@Sehir)),
           Ilce = LTRIM(RTRIM(@Ilce)), AcikAdres = LTRIM(RTRIM(@AcikAdres))
     WHERE AdresID = @AdresID;
END;
GO

CREATE OR ALTER PROCEDURE dbo.Adres_Sil
    @AdresID INT
AS
BEGIN
    SET NOCOUNT ON;

    IF NOT EXISTS (SELECT 1 FROM dbo.ADRES WHERE AdresID = @AdresID)
        THROW 50002, N'Adres bulunamadı.', 1;
    IF EXISTS (SELECT 1 FROM dbo.SIPARIS WHERE AdresID = @AdresID)
        THROW 50004, N'Siparişte kullanılan adres silinemez.', 1;

    DELETE dbo.ADRES WHERE AdresID = @AdresID;
END;
GO
