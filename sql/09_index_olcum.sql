/* =====================================================================
   09_index_olcum.sql
   Amaç  : Index'in etkisini ölçmek (öncesi / sonrası). README için ekran görüntüsü.
   Neden : Örnek veride sipariş kalemi sayısı az olduğu için index farkı orada
           görünmez. Bu betik PERF_SIPARISDETAY adında GEÇİCİ bir tablo kurar,
           içine 200.000 satır yazar, aynı iki sorguyu önce index YOKKEN sonra
           index VARKEN çalıştırır ve en sonda tabloyu siler.
           Gerçek tablolara DOKUNMAZ (sadece URUN tablosundan ürün numaralarını okur).
   Nasıl : 1) İstersen önce Query > Include Actual Execution Plan (Ctrl+M) aç.
           2) Dosyanın TAMAMINI seç (Ctrl+A) ve çalıştır (F5). Birkaç saniye sürer.
           3) Messages sekmesinde iki bölüm görürsün: "INDEX YOKKEN" ve "INDEX VARKEN".
              Her sorgu için "logical reads" değerlerini karşılaştır ve ekran görüntüsü al.
              (logical reads = sorgunun okuduğu veri sayfası sayısı; ne kadar azsa o kadar iyi.)
   Önce  : 01 ve 02 çalıştırılmış olmalı (URUN tablosu dolu olmalı).
   Not   : Betik tekrar çalıştırılabilir; her seferinde tabloyu baştan kurar ve siler.
   ===================================================================== */

USE Cagan_Music;
GO

SET NOCOUNT ON;
GO

/* ---- 1) Geçici deneme tablosu: sadece birincil anahtar var, başka index yok ---- */
DROP TABLE IF EXISTS dbo.PERF_SIPARISDETAY;
GO

CREATE TABLE dbo.PERF_SIPARISDETAY (
    SatirID     INT IDENTITY(1,1)  NOT NULL,
    SiparisID   INT                NOT NULL,
    UrunID      INT                NOT NULL,
    Adet        INT                NOT NULL,
    BirimFiyat  DECIMAL(10,2)      NOT NULL,
    CONSTRAINT PK_PERF_SIPARISDETAY PRIMARY KEY (SatirID)
);
GO

/* ---- 2) 200.000 satır doldur: 20.000 sipariş x 10 kalem, gerçek ürün numaralarıyla ---- */
DECLARE @UrunSayisi INT = (SELECT COUNT(*) FROM dbo.URUN);

IF @UrunSayisi = 0
    THROW 50005, N'URUN tablosu boş. Önce 02_ornek_veri.sql çalıştırılmalı.', 1;

;WITH Urunler AS (
    SELECT UrunID, Fiyat, ROW_NUMBER() OVER (ORDER BY UrunID) - 1 AS Sira
    FROM dbo.URUN
),
Sayilar AS (
    SELECT TOP (200000) ROW_NUMBER() OVER (ORDER BY (SELECT NULL)) AS n
    FROM sys.all_objects AS a
    CROSS JOIN sys.all_objects AS b
)
INSERT dbo.PERF_SIPARISDETAY (SiparisID, UrunID, Adet, BirimFiyat)
SELECT (s.n - 1) / 10 + 1,     -- 1..20000 arası sipariş numarası
       u.UrunID,
       s.n % 5 + 1,            -- 1..5 adet
       u.Fiyat
FROM Sayilar AS s
JOIN Urunler AS u ON u.Sira = (s.n * 7919) % @UrunSayisi;   -- ürünleri dağıtır
GO

SELECT COUNT(*) AS SatirSayisi FROM dbo.PERF_SIPARISDETAY;
GO

/* ---- 3) ÖLÇÜM 1: INDEX YOKKEN ---- */
PRINT N'';
PRINT N'=================== 1) INDEX YOKKEN (sadece birincil anahtar) ===================';
DECLARE @UrunNo INT = (SELECT MIN(UrunID) FROM dbo.URUN);   -- ölçülecek ürün (URUN tablosunu ölçüme katmamak için önce okunur)

SET STATISTICS IO ON;
SET STATISTICS TIME ON;

-- Sorgu A: tek bir siparişin kalemleri
SELECT SatirID, UrunID, Adet, BirimFiyat
FROM dbo.PERF_SIPARISDETAY
WHERE SiparisID = 12345;

-- Sorgu B: bir ürünün toplam satış adedi ve cirosu
SELECT SUM(Adet) AS ToplamAdet, SUM(Adet * BirimFiyat) AS Ciro
FROM dbo.PERF_SIPARISDETAY
WHERE UrunID = @UrunNo
OPTION (RECOMPILE);

SET STATISTICS IO OFF;
SET STATISTICS TIME OFF;
GO

/* ---- 4) Index'leri ekle (gerçek veritabanındaki IX_SIPARISDETAY_UrunID ile aynı mantık) ---- */
CREATE NONCLUSTERED INDEX IX_PERF_SiparisID ON dbo.PERF_SIPARISDETAY (SiparisID) INCLUDE (UrunID, Adet, BirimFiyat);
CREATE NONCLUSTERED INDEX IX_PERF_UrunID    ON dbo.PERF_SIPARISDETAY (UrunID)    INCLUDE (Adet, BirimFiyat);
GO

/* ---- 5) ÖLÇÜM 2: INDEX VARKEN (aynı sorgular) ---- */
PRINT N'';
PRINT N'=================== 2) INDEX VARKEN (aynı sorgular) ===================';
DECLARE @UrunNo INT = (SELECT MIN(UrunID) FROM dbo.URUN);   -- ölçülecek ürün (URUN tablosunu ölçüme katmamak için önce okunur)

SET STATISTICS IO ON;
SET STATISTICS TIME ON;

-- Sorgu A: tek bir siparişin kalemleri
SELECT SatirID, UrunID, Adet, BirimFiyat
FROM dbo.PERF_SIPARISDETAY
WHERE SiparisID = 12345;

-- Sorgu B: bir ürünün toplam satış adedi ve cirosu
SELECT SUM(Adet) AS ToplamAdet, SUM(Adet * BirimFiyat) AS Ciro
FROM dbo.PERF_SIPARISDETAY
WHERE UrunID = @UrunNo
OPTION (RECOMPILE);

SET STATISTICS IO OFF;
SET STATISTICS TIME OFF;
GO

/* ---- 6) Temizlik: deneme tablosunu sil ---- */
DROP TABLE IF EXISTS dbo.PERF_SIPARISDETAY;
GO

PRINT N'';
PRINT N'Deneme tablosu silindi. Gerçek tablolara dokunulmadı.';
GO
