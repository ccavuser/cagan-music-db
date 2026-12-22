/* =====================================================================
   01_tablolar.sql
   Proje   : Çağan Music DB (müzik aletleri mağazası)
   Amaç    : Veritabanını ve 12 tabloyu oluşturur (PK, FK, UNIQUE, CHECK, DEFAULT).
   UYARI   : Bu script tabloları SİLİP baştan oluşturur. İçlerindeki veri kaybolur.
             Sadece kurulum sırasında (ilk kez ya da sıfırlama için) çalıştır.
   Sıra    : 01 -> 03 -> 04 -> 05 -> 06 -> 07 -> 02 (örnek veri) -> 08
             Örnek veri procedure'ler üzerinden girildiği için 02, 03-06'dan SONRA çalıştırılır.
             İsteğe bağlı: 99 (otomatik test) ve 09 (index ölçümü).
   ===================================================================== */

USE master;
GO

IF DB_ID(N'Cagan_Music') IS NULL
    CREATE DATABASE Cagan_Music;
GO

USE Cagan_Music;
GO

/* ---------------------------------------------------------------------
   1) Eski tabloları bağımlılığın TERSİ sırayla sil
   --------------------------------------------------------------------- */
DROP TABLE IF EXISTS dbo.URUNFIYATLOG;
DROP TABLE IF EXISTS dbo.STOKHAREKET;
DROP TABLE IF EXISTS dbo.ODEME;
DROP TABLE IF EXISTS dbo.SIPARISDETAY;
DROP TABLE IF EXISTS dbo.SIPARIS;
DROP TABLE IF EXISTS dbo.ADRES;
DROP TABLE IF EXISTS dbo.URUN;
DROP TABLE IF EXISTS dbo.PERSONEL;
DROP TABLE IF EXISTS dbo.MUSTERI;
DROP TABLE IF EXISTS dbo.TEDARIKCI;
DROP TABLE IF EXISTS dbo.MARKA;
DROP TABLE IF EXISTS dbo.KATEGORI;
GO

/* ---------------------------------------------------------------------
   2) Bağımsız tablolar (başka tabloya FK ile bağlı değil)
   --------------------------------------------------------------------- */
CREATE TABLE dbo.KATEGORI (
    KategoriID   INT IDENTITY(1,1)  NOT NULL,
    KategoriAdi  NVARCHAR(50)       NOT NULL,
    CONSTRAINT PK_KATEGORI      PRIMARY KEY (KategoriID),
    CONSTRAINT UQ_KATEGORI_ADI  UNIQUE (KategoriAdi)
);
GO

CREATE TABLE dbo.MARKA (
    MarkaID   INT IDENTITY(1,1)  NOT NULL,
    MarkaAdi  NVARCHAR(50)       NOT NULL,
    Ulke      NVARCHAR(50)       NULL,
    CONSTRAINT PK_MARKA      PRIMARY KEY (MarkaID),
    CONSTRAINT UQ_MARKA_ADI  UNIQUE (MarkaAdi)
);
GO

CREATE TABLE dbo.TEDARIKCI (
    TedarikciID  INT IDENTITY(1,1)  NOT NULL,
    FirmaAdi     NVARCHAR(100)      NOT NULL,
    Telefon      NVARCHAR(20)       NULL,
    Email        NVARCHAR(100)      NULL,
    CONSTRAINT PK_TEDARIKCI PRIMARY KEY (TedarikciID)
);
GO

CREATE TABLE dbo.MUSTERI (
    MusteriID    INT IDENTITY(1,1)  NOT NULL,
    Ad           NVARCHAR(50)       NOT NULL,
    Soyad        NVARCHAR(50)       NOT NULL,
    Email        NVARCHAR(100)      NOT NULL,
    Telefon      NVARCHAR(20)       NULL,
    KayitTarihi  DATETIME2(0)       NOT NULL
        CONSTRAINT DF_MUSTERI_KAYIT DEFAULT SYSDATETIME(),
    CONSTRAINT PK_MUSTERI        PRIMARY KEY (MusteriID),
    CONSTRAINT UQ_MUSTERI_EMAIL  UNIQUE (Email),
    CONSTRAINT CK_MUSTERI_EMAIL  CHECK (Email LIKE N'%_@_%._%')
);
GO

CREATE TABLE dbo.PERSONEL (
    PersonelID        INT IDENTITY(1,1)  NOT NULL,
    Ad                NVARCHAR(50)       NOT NULL,
    Soyad             NVARCHAR(50)       NOT NULL,
    Gorev             NVARCHAR(50)       NOT NULL,
    IseBaslamaTarihi  DATE               NULL,
    CONSTRAINT PK_PERSONEL PRIMARY KEY (PersonelID)
);
GO

/* ---------------------------------------------------------------------
   3) Bağlı tablolar (FK ile yukarıdaki tablolara bağlanır)
   --------------------------------------------------------------------- */
CREATE TABLE dbo.ADRES (
    AdresID    INT IDENTITY(1,1)  NOT NULL,
    MusteriID  INT                NOT NULL,
    Baslik     NVARCHAR(50)       NOT NULL,   -- Ev, İş vb.
    Sehir      NVARCHAR(50)       NOT NULL,
    Ilce       NVARCHAR(50)       NOT NULL,
    AcikAdres  NVARCHAR(200)      NOT NULL,
    CONSTRAINT PK_ADRES          PRIMARY KEY (AdresID),
    CONSTRAINT FK_ADRES_MUSTERI  FOREIGN KEY (MusteriID) REFERENCES dbo.MUSTERI (MusteriID)
);
GO

CREATE TABLE dbo.URUN (
    UrunID       INT IDENTITY(1,1)  NOT NULL,
    UrunAdi      NVARCHAR(100)      NOT NULL,
    KategoriID   INT                NOT NULL,
    MarkaID      INT                NOT NULL,
    TedarikciID  INT                NOT NULL,
    Fiyat        DECIMAL(10,2)      NOT NULL
        CONSTRAINT DF_URUN_FIYAT DEFAULT 0,
    StokAdedi    INT                NOT NULL
        CONSTRAINT DF_URUN_STOK DEFAULT 0,
    Aciklama     NVARCHAR(500)      NULL,
    CONSTRAINT PK_URUN            PRIMARY KEY (UrunID),
    CONSTRAINT FK_URUN_KATEGORI   FOREIGN KEY (KategoriID)  REFERENCES dbo.KATEGORI (KategoriID),
    CONSTRAINT FK_URUN_MARKA      FOREIGN KEY (MarkaID)     REFERENCES dbo.MARKA (MarkaID),
    CONSTRAINT FK_URUN_TEDARIKCI  FOREIGN KEY (TedarikciID) REFERENCES dbo.TEDARIKCI (TedarikciID),
    CONSTRAINT CK_URUN_FIYAT      CHECK (Fiyat >= 0),
    CONSTRAINT CK_URUN_STOK       CHECK (StokAdedi >= 0)
);
GO

CREATE TABLE dbo.SIPARIS (
    SiparisID      INT IDENTITY(1,1)  NOT NULL,
    MusteriID      INT                NOT NULL,
    PersonelID     INT                NOT NULL,
    AdresID        INT                NULL,   -- mağazadan teslimde boş
    SiparisTarihi  DATETIME2(0)       NOT NULL
        CONSTRAINT DF_SIPARIS_TARIH DEFAULT SYSDATETIME(),
    Durum          NVARCHAR(20)       NOT NULL
        CONSTRAINT DF_SIPARIS_DURUM DEFAULT N'Hazirlaniyor',
    CONSTRAINT PK_SIPARIS           PRIMARY KEY (SiparisID),
    CONSTRAINT FK_SIPARIS_MUSTERI   FOREIGN KEY (MusteriID)  REFERENCES dbo.MUSTERI (MusteriID),
    CONSTRAINT FK_SIPARIS_PERSONEL  FOREIGN KEY (PersonelID) REFERENCES dbo.PERSONEL (PersonelID),
    CONSTRAINT FK_SIPARIS_ADRES     FOREIGN KEY (AdresID)    REFERENCES dbo.ADRES (AdresID),
    CONSTRAINT CK_SIPARIS_DURUM     CHECK (Durum IN (N'Hazirlaniyor', N'Kargoda', N'Teslim Edildi', N'Iptal'))
);
GO

CREATE TABLE dbo.SIPARISDETAY (
    DetayID     INT IDENTITY(1,1)  NOT NULL,
    SiparisID   INT                NOT NULL,
    UrunID      INT                NOT NULL,
    Adet        INT                NOT NULL,
    BirimFiyat  DECIMAL(10,2)      NOT NULL,   -- satış anındaki fiyat (sonradan değişmez)
    CONSTRAINT PK_SIPARISDETAY         PRIMARY KEY (DetayID),
    CONSTRAINT FK_SIPARISDETAY_SIPARIS FOREIGN KEY (SiparisID) REFERENCES dbo.SIPARIS (SiparisID)
        ON DELETE CASCADE,
    CONSTRAINT FK_SIPARISDETAY_URUN    FOREIGN KEY (UrunID)    REFERENCES dbo.URUN (UrunID),
    CONSTRAINT CK_SIPARISDETAY_ADET    CHECK (Adet > 0),
    CONSTRAINT CK_SIPARISDETAY_FIYAT   CHECK (BirimFiyat >= 0),
    CONSTRAINT UQ_SIPARISDETAY_SIPARIS_URUN UNIQUE (SiparisID, UrunID)
);
GO

CREATE TABLE dbo.ODEME (
    OdemeID       INT IDENTITY(1,1)  NOT NULL,
    SiparisID     INT                NOT NULL,
    OdemeTuru     NVARCHAR(20)       NOT NULL,
    TaksitSayisi  TINYINT            NOT NULL
        CONSTRAINT DF_ODEME_TAKSIT DEFAULT 1,
    Tutar         DECIMAL(10,2)      NOT NULL,
    OdemeTarihi   DATETIME2(0)       NOT NULL
        CONSTRAINT DF_ODEME_TARIH DEFAULT SYSDATETIME(),
    CONSTRAINT PK_ODEME          PRIMARY KEY (OdemeID),
    CONSTRAINT FK_ODEME_SIPARIS  FOREIGN KEY (SiparisID) REFERENCES dbo.SIPARIS (SiparisID),
    CONSTRAINT CK_ODEME_TUR      CHECK (OdemeTuru IN (N'Nakit', N'Kredi Karti', N'Havale')),
    CONSTRAINT CK_ODEME_TAKSIT   CHECK (TaksitSayisi BETWEEN 1 AND 12),
    CONSTRAINT CK_ODEME_TAKSIT_TUR CHECK (OdemeTuru = N'Kredi Karti' OR TaksitSayisi = 1),
    CONSTRAINT CK_ODEME_TUTAR    CHECK (Tutar > 0)
);
GO

CREATE TABLE dbo.STOKHAREKET (
    HareketID      INT IDENTITY(1,1)  NOT NULL,
    UrunID         INT                NOT NULL,
    SiparisID      INT                NULL,   -- tedarikçiden gelen girişte boş
    HareketTipi    NVARCHAR(10)       NOT NULL,
    Adet           INT                NOT NULL,
    HareketTarihi  DATETIME2(0)       NOT NULL
        CONSTRAINT DF_STOKHAREKET_TARIH DEFAULT SYSDATETIME(),
    CONSTRAINT PK_STOKHAREKET          PRIMARY KEY (HareketID),
    CONSTRAINT FK_STOKHAREKET_URUN     FOREIGN KEY (UrunID)    REFERENCES dbo.URUN (UrunID),
    CONSTRAINT FK_STOKHAREKET_SIPARIS  FOREIGN KEY (SiparisID) REFERENCES dbo.SIPARIS (SiparisID)
        ON DELETE SET NULL,
    CONSTRAINT CK_STOKHAREKET_TIP      CHECK (HareketTipi IN (N'Giris', N'Cikis')),
    CONSTRAINT CK_STOKHAREKET_ADET     CHECK (Adet > 0)
);
GO

/* Fiyat değişikliklerinin kaydı (trigger tarafından doldurulur) */
CREATE TABLE dbo.URUNFIYATLOG (
    LogID          INT IDENTITY(1,1)  NOT NULL,
    UrunID         INT                NOT NULL,
    EskiFiyat      DECIMAL(10,2)      NOT NULL,
    YeniFiyat      DECIMAL(10,2)      NOT NULL,
    DegisimTarihi  DATETIME2(0)       NOT NULL
        CONSTRAINT DF_URUNFIYATLOG_TARIH DEFAULT SYSDATETIME(),
    Kullanici      NVARCHAR(128)      NOT NULL
        CONSTRAINT DF_URUNFIYATLOG_KULLANICI DEFAULT SUSER_SNAME(),
    CONSTRAINT PK_URUNFIYATLOG       PRIMARY KEY (LogID),
    CONSTRAINT FK_URUNFIYATLOG_URUN  FOREIGN KEY (UrunID) REFERENCES dbo.URUN (UrunID)
);
GO

/* Kontrol: 12 tablo görünmeli */
SELECT name AS TabloAdi FROM sys.tables ORDER BY name;
GO
