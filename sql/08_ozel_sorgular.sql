/* =====================================================================
   08_ozel_sorgular.sql
   Amaç : View'lar, özel sorgular ve bu sorguları arayüzden çağırmak için
          rapor procedure'leri.
   Önce : 01, 05 ve 06 çalıştırılmış ve tablolarda veri olmalı
          (veri yoksa sorgular boş sonuç döner, hata vermez).
   Not  : "Ciro" ve satış sayıları iptal edilmiş siparişleri DIŞARIDA bırakır.
          1. bölüm (view'lar) ve 3. bölüm (rapor procedure'leri) kurulum içindir.
          2. bölümdeki sorguları tek tek seçip çalıştırarak sonuçlara bakabilirsin.
   ===================================================================== */

USE Cagan_Music;
GO

/* =====================================================================
   1) VIEW'LAR
   ===================================================================== */

/* Sipariş başına özet: müşteri, personel, kalem sayısı, toplam adet ve tutar */
CREATE OR ALTER VIEW dbo.vw_SiparisOzet
AS
SELECT s.SiparisID, s.SiparisTarihi, s.Durum,
       m.MusteriID,
       m.Ad + N' ' + m.Soyad AS Musteri,
       p.Ad + N' ' + p.Soyad AS Personel,
       COUNT(sd.DetayID)                          AS KalemSayisi,
       ISNULL(SUM(sd.Adet), 0)                    AS ToplamAdet,
       ISNULL(SUM(sd.Adet * sd.BirimFiyat), 0)    AS ToplamTutar
FROM dbo.SIPARIS AS s
JOIN dbo.MUSTERI  AS m ON m.MusteriID  = s.MusteriID
JOIN dbo.PERSONEL AS p ON p.PersonelID = s.PersonelID
LEFT JOIN dbo.SIPARISDETAY AS sd ON sd.SiparisID = s.SiparisID
GROUP BY s.SiparisID, s.SiparisTarihi, s.Durum, m.MusteriID, m.Ad, m.Soyad, p.Ad, p.Soyad;
GO

/* Ürün başına satış özeti (iptal edilenler hariç) */
CREATE OR ALTER VIEW dbo.vw_UrunSatis
AS
SELECT u.UrunID, u.UrunAdi, k.KategoriAdi, mk.MarkaAdi, u.Fiyat, u.StokAdedi,
       ISNULL(SUM(CASE WHEN s.Durum <> N'Iptal' THEN sd.Adet END), 0)                    AS SatilanAdet,
       ISNULL(SUM(CASE WHEN s.Durum <> N'Iptal' THEN sd.Adet * sd.BirimFiyat END), 0)    AS Ciro
FROM dbo.URUN AS u
JOIN dbo.KATEGORI AS k  ON k.KategoriID = u.KategoriID
JOIN dbo.MARKA    AS mk ON mk.MarkaID   = u.MarkaID
LEFT JOIN dbo.SIPARISDETAY AS sd ON sd.UrunID    = u.UrunID
LEFT JOIN dbo.SIPARIS      AS s  ON s.SiparisID  = sd.SiparisID
GROUP BY u.UrunID, u.UrunAdi, k.KategoriAdi, mk.MarkaAdi, u.Fiyat, u.StokAdedi;
GO

/* Müşteri başına harcama özeti (iptal edilenler hariç) */
CREATE OR ALTER VIEW dbo.vw_MusteriHarcama
AS
SELECT m.MusteriID, m.Ad + N' ' + m.Soyad AS Musteri, m.Email,
       COUNT(DISTINCT CASE WHEN s.Durum <> N'Iptal' THEN s.SiparisID END)                AS SiparisSayisi,
       ISNULL(SUM(CASE WHEN s.Durum <> N'Iptal' THEN sd.Adet END), 0)                    AS ToplamAdet,
       ISNULL(SUM(CASE WHEN s.Durum <> N'Iptal' THEN sd.Adet * sd.BirimFiyat END), 0)    AS ToplamHarcama
FROM dbo.MUSTERI AS m
LEFT JOIN dbo.SIPARIS      AS s  ON s.MusteriID = m.MusteriID
LEFT JOIN dbo.SIPARISDETAY AS sd ON sd.SiparisID = s.SiparisID
GROUP BY m.MusteriID, m.Ad, m.Soyad, m.Email;
GO

/* =====================================================================
   2) ÖZEL SORGULAR (tek tek seçip çalıştır)
   ===================================================================== */

-- 2.1  En pahalı ürün (aynı fiyatlı birden çok ürün varsa hepsi gelir)
SELECT TOP (1) WITH TIES
       u.UrunID, u.UrunAdi, k.KategoriAdi, mk.MarkaAdi, u.Fiyat
FROM dbo.URUN AS u
JOIN dbo.KATEGORI AS k  ON k.KategoriID = u.KategoriID
JOIN dbo.MARKA    AS mk ON mk.MarkaID   = u.MarkaID
ORDER BY u.Fiyat DESC;
GO

-- 2.2  En çok ürün (adet) satın alan müşteri
SELECT TOP (1) WITH TIES
       MusteriID, Musteri, Email, SiparisSayisi, ToplamAdet, ToplamHarcama
FROM dbo.vw_MusteriHarcama
WHERE ToplamAdet > 0
ORDER BY ToplamAdet DESC;
GO

-- 2.3  En çok harcama yapan müşteri
SELECT TOP (1) WITH TIES
       MusteriID, Musteri, Email, SiparisSayisi, ToplamAdet, ToplamHarcama
FROM dbo.vw_MusteriHarcama
WHERE ToplamHarcama > 0
ORDER BY ToplamHarcama DESC;
GO

-- 2.4  Aylık ciro (iptal edilenler hariç)
SELECT YEAR(s.SiparisTarihi)  AS Yil,
       MONTH(s.SiparisTarihi) AS Ay,
       COUNT(DISTINCT s.SiparisID)       AS SiparisSayisi,
       SUM(sd.Adet * sd.BirimFiyat)      AS Ciro
FROM dbo.SIPARIS AS s
JOIN dbo.SIPARISDETAY AS sd ON sd.SiparisID = s.SiparisID
WHERE s.Durum <> N'Iptal'
GROUP BY YEAR(s.SiparisTarihi), MONTH(s.SiparisTarihi)
ORDER BY Yil, Ay;
GO

-- 2.5  Kategori bazında satış
SELECT KategoriAdi, SUM(SatilanAdet) AS SatilanAdet, SUM(Ciro) AS Ciro
FROM dbo.vw_UrunSatis
GROUP BY KategoriAdi
ORDER BY Ciro DESC;
GO

-- 2.6  En çok satan 5 ürün
SELECT TOP (5) UrunID, UrunAdi, KategoriAdi, SatilanAdet, Ciro
FROM dbo.vw_UrunSatis
WHERE SatilanAdet > 0
ORDER BY SatilanAdet DESC, Ciro DESC;
GO

-- 2.7  Hiç sipariş vermemiş müşteriler
SELECT m.MusteriID, m.Ad, m.Soyad, m.Email, m.KayitTarihi
FROM dbo.MUSTERI AS m
WHERE NOT EXISTS (SELECT 1 FROM dbo.SIPARIS AS s WHERE s.MusteriID = m.MusteriID)
ORDER BY m.KayitTarihi;
GO

-- 2.8  Stoğu azalan ürünler (eşik değerini değiştirebilirsin)
DECLARE @Esik INT = 5;
SELECT u.UrunID, u.UrunAdi, k.KategoriAdi, t.FirmaAdi AS Tedarikci, u.StokAdedi
FROM dbo.URUN AS u
JOIN dbo.KATEGORI  AS k ON k.KategoriID  = u.KategoriID
JOIN dbo.TEDARIKCI AS t ON t.TedarikciID = u.TedarikciID
WHERE u.StokAdedi <= @Esik
ORDER BY u.StokAdedi, u.UrunAdi;
GO

-- 2.9  Personel bazında satış (iptal edilenler hariç)
SELECT p.PersonelID, p.Ad + N' ' + p.Soyad AS Personel, p.Gorev,
       COUNT(DISTINCT s.SiparisID)       AS SiparisSayisi,
       ISNULL(SUM(sd.Adet * sd.BirimFiyat), 0) AS Ciro
FROM dbo.PERSONEL AS p
LEFT JOIN dbo.SIPARIS AS s
       ON s.PersonelID = p.PersonelID AND s.Durum <> N'Iptal'
LEFT JOIN dbo.SIPARISDETAY AS sd ON sd.SiparisID = s.SiparisID
GROUP BY p.PersonelID, p.Ad, p.Soyad, p.Gorev
ORDER BY Ciro DESC;
GO

-- 2.10  Ortalama sipariş tutarı ve en büyük sipariş (iptal edilenler hariç)
SELECT COUNT(*)                         AS SiparisSayisi,
       AVG(ToplamTutar)                 AS OrtalamaTutar,
       MAX(ToplamTutar)                 AS EnBuyukSiparis
FROM dbo.vw_SiparisOzet
WHERE Durum <> N'Iptal';
GO

-- 2.11  Her müşterinin son siparişi
SELECT x.MusteriID, x.Musteri, x.SiparisID, x.SiparisTarihi, x.Durum, x.ToplamTutar
FROM (SELECT o.*,
             ROW_NUMBER() OVER (PARTITION BY o.MusteriID
                                ORDER BY o.SiparisTarihi DESC, o.SiparisID DESC) AS Sira
      FROM dbo.vw_SiparisOzet AS o) AS x
WHERE x.Sira = 1
ORDER BY x.SiparisTarihi DESC;
GO

-- 2.12  Marka bazında ürün sayısı ve ortalama fiyat
SELECT mk.MarkaAdi, mk.Ulke,
       COUNT(u.UrunID)            AS UrunSayisi,
       AVG(u.Fiyat)               AS OrtalamaFiyat
FROM dbo.MARKA AS mk
LEFT JOIN dbo.URUN AS u ON u.MarkaID = mk.MarkaID
GROUP BY mk.MarkaAdi, mk.Ulke
ORDER BY UrunSayisi DESC, mk.MarkaAdi;
GO

-- 2.13  Tedarikçi bazında ürün sayısı ve stok değeri
SELECT t.FirmaAdi,
       COUNT(u.UrunID)                     AS UrunSayisi,
       ISNULL(SUM(u.Fiyat * u.StokAdedi), 0) AS StokDegeri
FROM dbo.TEDARIKCI AS t
LEFT JOIN dbo.URUN AS u ON u.TedarikciID = t.TedarikciID
GROUP BY t.FirmaAdi
ORDER BY StokDegeri DESC;
GO

/* =====================================================================
   3) RAPOR PROCEDURE'LERİ (arayüz bunları çağıracak)
   ===================================================================== */

CREATE OR ALTER PROCEDURE dbo.Rapor_EnPahaliUrun
AS
BEGIN
    SET NOCOUNT ON;

    SELECT TOP (1) WITH TIES
           u.UrunID, u.UrunAdi, k.KategoriAdi, mk.MarkaAdi, u.Fiyat
    FROM dbo.URUN AS u
    JOIN dbo.KATEGORI AS k  ON k.KategoriID = u.KategoriID
    JOIN dbo.MARKA    AS mk ON mk.MarkaID   = u.MarkaID
    ORDER BY u.Fiyat DESC;
END;
GO

CREATE OR ALTER PROCEDURE dbo.Rapor_EnCokUrunAlanMusteri
AS
BEGIN
    SET NOCOUNT ON;

    SELECT TOP (1) WITH TIES
           MusteriID, Musteri, Email, SiparisSayisi, ToplamAdet, ToplamHarcama
    FROM dbo.vw_MusteriHarcama
    WHERE ToplamAdet > 0
    ORDER BY ToplamAdet DESC;
END;
GO

CREATE OR ALTER PROCEDURE dbo.Rapor_EnCokHarcayanMusteri
AS
BEGIN
    SET NOCOUNT ON;

    SELECT TOP (1) WITH TIES
           MusteriID, Musteri, Email, SiparisSayisi, ToplamAdet, ToplamHarcama
    FROM dbo.vw_MusteriHarcama
    WHERE ToplamHarcama > 0
    ORDER BY ToplamHarcama DESC;
END;
GO

CREATE OR ALTER PROCEDURE dbo.Rapor_AylikCiro
    @Yil INT = NULL                  -- NULL ise tüm yıllar
AS
BEGIN
    SET NOCOUNT ON;

    SELECT YEAR(s.SiparisTarihi)  AS Yil,
           MONTH(s.SiparisTarihi) AS Ay,
           COUNT(DISTINCT s.SiparisID)  AS SiparisSayisi,
           SUM(sd.Adet * sd.BirimFiyat) AS Ciro
    FROM dbo.SIPARIS AS s
    JOIN dbo.SIPARISDETAY AS sd ON sd.SiparisID = s.SiparisID
    WHERE s.Durum <> N'Iptal'
      AND (@Yil IS NULL OR YEAR(s.SiparisTarihi) = @Yil)
    GROUP BY YEAR(s.SiparisTarihi), MONTH(s.SiparisTarihi)
    ORDER BY Yil, Ay;
END;
GO

CREATE OR ALTER PROCEDURE dbo.Rapor_KategoriSatis
AS
BEGIN
    SET NOCOUNT ON;

    SELECT KategoriAdi, SUM(SatilanAdet) AS SatilanAdet, SUM(Ciro) AS Ciro
    FROM dbo.vw_UrunSatis
    GROUP BY KategoriAdi
    ORDER BY Ciro DESC;
END;
GO

CREATE OR ALTER PROCEDURE dbo.Rapor_EnCokSatanUrunler
    @Adet INT = 5
AS
BEGIN
    SET NOCOUNT ON;

    SELECT TOP (@Adet) UrunID, UrunAdi, KategoriAdi, SatilanAdet, Ciro
    FROM dbo.vw_UrunSatis
    WHERE SatilanAdet > 0
    ORDER BY SatilanAdet DESC, Ciro DESC;
END;
GO

CREATE OR ALTER PROCEDURE dbo.Rapor_PersonelSatis
AS
BEGIN
    SET NOCOUNT ON;

    SELECT p.PersonelID, p.Ad + N' ' + p.Soyad AS Personel, p.Gorev,
           COUNT(DISTINCT s.SiparisID)             AS SiparisSayisi,
           ISNULL(SUM(sd.Adet * sd.BirimFiyat), 0) AS Ciro
    FROM dbo.PERSONEL AS p
    LEFT JOIN dbo.SIPARIS AS s
           ON s.PersonelID = p.PersonelID AND s.Durum <> N'Iptal'
    LEFT JOIN dbo.SIPARISDETAY AS sd ON sd.SiparisID = s.SiparisID
    GROUP BY p.PersonelID, p.Ad, p.Soyad, p.Gorev
    ORDER BY Ciro DESC;
END;
GO

CREATE OR ALTER PROCEDURE dbo.Rapor_DusukStok
    @Esik INT = 5
AS
BEGIN
    SET NOCOUNT ON;

    SELECT u.UrunID, u.UrunAdi, k.KategoriAdi, t.FirmaAdi AS Tedarikci, u.StokAdedi
    FROM dbo.URUN AS u
    JOIN dbo.KATEGORI  AS k ON k.KategoriID  = u.KategoriID
    JOIN dbo.TEDARIKCI AS t ON t.TedarikciID = u.TedarikciID
    WHERE u.StokAdedi <= @Esik
    ORDER BY u.StokAdedi, u.UrunAdi;
END;
GO

CREATE OR ALTER PROCEDURE dbo.Rapor_SiparisVermeyenMusteriler
AS
BEGIN
    SET NOCOUNT ON;

    SELECT m.MusteriID, m.Ad, m.Soyad, m.Email, m.KayitTarihi
    FROM dbo.MUSTERI AS m
    WHERE NOT EXISTS (SELECT 1 FROM dbo.SIPARIS AS s WHERE s.MusteriID = m.MusteriID)
    ORDER BY m.KayitTarihi;
END;
GO
