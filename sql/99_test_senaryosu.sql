/* =====================================================================
   99_test_senaryosu.sql
   Amaç : Procedure ve trigger'ların birlikte doğru çalıştığını hızlıca kontrol
          eden otomatik test.
   Önce : 01, 03, 04, 05, 06 çalıştırılmış olmalı (07 ve 08 gerekmez).
   Nasıl: Dosyanın TAMAMINI seçip (Ctrl+A) çalıştır. En sonda bir sonuç tablosu
          gelir: Sonuc sütununda hepsi OK olmalı.
          Hata çıkarsa sonuç tablosunun en altındaki satırı ve varsa ayrıca
          gelen hata bilgisini (HataNo, Procedure_Trigger, Satir, Mesaj) bana gönder.

   Test verisi: adı "TEST" ile başlayan kayıtlar. Test başında ve sonunda bu
   kayıtlar silinir, yani tablolarda kalıcı test verisi KALMAZ. Kendi verine
   dokunmaz (sadece adı TEST ile başlayanları siler).
   ===================================================================== */

USE Cagan_Music;
GO

/* ---- Yardımcı: TEST verilerini temizleyen geçici procedure (oturum boyunca durur) ---- */
DROP PROCEDURE IF EXISTS #Test_Temizle;
GO
CREATE PROCEDURE #Test_Temizle
AS
BEGIN
    SET NOCOUNT ON;

    DECLARE @Musteri TABLE (MusteriID INT PRIMARY KEY);
    DECLARE @Urun    TABLE (UrunID INT PRIMARY KEY);

    INSERT @Musteri SELECT MusteriID FROM dbo.MUSTERI WHERE Ad LIKE N'TEST%';
    INSERT @Urun    SELECT UrunID    FROM dbo.URUN    WHERE UrunAdi LIKE N'TEST%';

    -- Siparişler: önce ödemeler, sonra sipariş (kalemler CASCADE ile silinir)
    DELETE FROM dbo.ODEME
    WHERE SiparisID IN (SELECT SiparisID FROM dbo.SIPARIS WHERE MusteriID IN (SELECT MusteriID FROM @Musteri));
    DELETE FROM dbo.SIPARIS
    WHERE MusteriID IN (SELECT MusteriID FROM @Musteri);

    -- Ürünler ve onların geçmiş kayıtları
    DELETE FROM dbo.STOKHAREKET  WHERE UrunID IN (SELECT UrunID FROM @Urun);
    DELETE FROM dbo.URUNFIYATLOG WHERE UrunID IN (SELECT UrunID FROM @Urun);
    DELETE FROM dbo.SIPARISDETAY WHERE UrunID IN (SELECT UrunID FROM @Urun);
    DELETE FROM dbo.URUN         WHERE UrunID IN (SELECT UrunID FROM @Urun);

    -- Müşteri, adres, personel ve katalog
    DELETE FROM dbo.ADRES     WHERE MusteriID IN (SELECT MusteriID FROM @Musteri);
    DELETE FROM dbo.MUSTERI   WHERE MusteriID IN (SELECT MusteriID FROM @Musteri);
    DELETE FROM dbo.PERSONEL  WHERE Ad LIKE N'TEST%';
    DELETE FROM dbo.KATEGORI  WHERE KategoriAdi LIKE N'TEST%';
    DELETE FROM dbo.MARKA     WHERE MarkaAdi LIKE N'TEST%';
    DELETE FROM dbo.TEDARIKCI WHERE FirmaAdi LIKE N'TEST%';
END;
GO

/* ---- Test ---- */
SET NOCOUNT ON;

EXEC #Test_Temizle;   -- önceki yarım kalmış bir testten artık varsa temizle

DECLARE @Sonuc TABLE (
    Sira     INT IDENTITY(1,1),
    Adim     NVARCHAR(120),
    Beklenen NVARCHAR(20),
    Gercek   NVARCHAR(20),
    Sonuc    AS (CASE WHEN Beklenen = Gercek THEN N'OK' ELSE N'HATA' END)
);

DECLARE @Kat INT, @Marka INT, @Ted INT, @U1 INT, @U2 INT,
        @Musteri INT, @Adres INT, @Personel INT, @Siparis INT, @Detay INT;

BEGIN TRY

    /* ---- Hazırlık: katalog, müşteri, personel ---- */
    EXEC dbo.Kategori_Ekle  @KategoriAdi = N'TEST Gitar', @KategoriID = @Kat OUTPUT;
    EXEC dbo.Marka_Ekle     @MarkaAdi = N'TEST Marka', @Ulke = N'Türkiye', @MarkaID = @Marka OUTPUT;
    EXEC dbo.Tedarikci_Ekle @FirmaAdi = N'TEST Tedarik A.Ş.', @Telefon = N'05550000000',
                            @Email = N'test@tedarik.example.com', @TedarikciID = @Ted OUTPUT;

    EXEC dbo.Urun_Ekle @UrunAdi = N'TEST Elektro Gitar', @KategoriID = @Kat, @MarkaID = @Marka,
                       @TedarikciID = @Ted, @Fiyat = 15000, @BaslangicStok = 10, @UrunID = @U1 OUTPUT;
    EXEC dbo.Urun_Ekle @UrunAdi = N'TEST Gitar Askısı', @KategoriID = @Kat, @MarkaID = @Marka,
                       @TedarikciID = @Ted, @Fiyat = 2500, @BaslangicStok = 3, @UrunID = @U2 OUTPUT;

    EXEC dbo.Musteri_Ekle @Ad = N'TEST Müşteri', @Soyad = N'Kullanıcı', @Email = N'test.musteri@example.com',
                          @Telefon = N'05551112233', @MusteriID = @Musteri OUTPUT;
    EXEC dbo.Adres_Ekle   @MusteriID = @Musteri, @Baslik = N'Ev', @Sehir = N'İstanbul', @Ilce = N'Kadıköy',
                          @AcikAdres = N'Test Mah. Deneme Sk. No:1', @AdresID = @Adres OUTPUT;
    EXEC dbo.Personel_Ekle @Ad = N'TEST Personel', @Soyad = N'Satış', @Gorev = N'Satış Danışmanı',
                           @PersonelID = @Personel OUTPUT;

    INSERT @Sonuc (Adim, Beklenen, Gercek)
    SELECT N'1) Urun_Ekle: başlangıç stoğu trigger ile işlendi (10)', N'10', CAST(StokAdedi AS NVARCHAR(20))
    FROM dbo.URUN WHERE UrunID = @U1;

    /* ---- Sipariş oluştur: 2 gitar + 1 askı, 6 taksit ---- */
    DECLARE @Kalemler dbo.SiparisKalemTip;
    INSERT @Kalemler (UrunID, Adet) VALUES (@U1, 2), (@U2, 1);

    EXEC dbo.Siparis_Olustur @MusteriID = @Musteri, @PersonelID = @Personel, @AdresID = @Adres,
                             @OdemeTuru = N'Kredi Karti', @TaksitSayisi = 6,
                             @Kalemler = @Kalemler, @SiparisID = @Siparis OUTPUT;

    INSERT @Sonuc (Adim, Beklenen, Gercek)
    SELECT N'2) Siparis_Olustur: gitar stoğu 10 -> 8', N'8', CAST(StokAdedi AS NVARCHAR(20))
    FROM dbo.URUN WHERE UrunID = @U1;

    INSERT @Sonuc (Adim, Beklenen, Gercek)
    SELECT N'3) Siparis_Olustur: askı stoğu 3 -> 2', N'2', CAST(StokAdedi AS NVARCHAR(20))
    FROM dbo.URUN WHERE UrunID = @U2;

    INSERT @Sonuc (Adim, Beklenen, Gercek)
    SELECT N'4) Ödeme tutarı = 2 x 15000 + 2500 = 32500', N'32500', CAST(CAST(Tutar AS INT) AS NVARCHAR(20))
    FROM dbo.ODEME WHERE SiparisID = @Siparis;

    /* ---- Fiyat değişimi: log yazılmalı, eski siparişin fiyatı korunmalı ---- */
    EXEC dbo.Urun_Guncelle @UrunID = @U1, @UrunAdi = N'TEST Elektro Gitar', @KategoriID = @Kat,
                           @MarkaID = @Marka, @TedarikciID = @Ted, @Fiyat = 16000;

    INSERT @Sonuc (Adim, Beklenen, Gercek)
    SELECT N'5) Fiyat değişince URUNFIYATLOG''a 1 kayıt yazıldı', N'1', CAST(COUNT(*) AS NVARCHAR(20))
    FROM dbo.URUNFIYATLOG WHERE UrunID = @U1;

    INSERT @Sonuc (Adim, Beklenen, Gercek)
    SELECT N'6) Eski siparişin birim fiyatı değişmedi (15000)', N'15000', CAST(CAST(BirimFiyat AS INT) AS NVARCHAR(20))
    FROM dbo.SIPARISDETAY WHERE SiparisID = @Siparis AND UrunID = @U1;

    /* ---- Kalem adedi 2 -> 3: stok 8 -> 7 ---- */
    SELECT @Detay = DetayID FROM dbo.SIPARISDETAY WHERE SiparisID = @Siparis AND UrunID = @U1;
    EXEC dbo.SiparisDetay_Guncelle @DetayID = @Detay, @Adet = 3;

    INSERT @Sonuc (Adim, Beklenen, Gercek)
    SELECT N'7) Kalem adedi 2 -> 3: gitar stoğu 8 -> 7', N'7', CAST(StokAdedi AS NVARCHAR(20))
    FROM dbo.URUN WHERE UrunID = @U1;

    /* ---- Yetersiz stok engellenmeli (hata no 50005) ve stok değişmemeli ---- */
    BEGIN TRY
        EXEC dbo.SiparisDetay_Guncelle @DetayID = @Detay, @Adet = 100;
        INSERT @Sonuc (Adim, Beklenen, Gercek)
        VALUES (N'8) Yetersiz stok engellendi (hata no)', N'50005', N'HATA YOK');
    END TRY
    BEGIN CATCH
        INSERT @Sonuc (Adim, Beklenen, Gercek)
        VALUES (N'8) Yetersiz stok engellendi (hata no)', N'50005', CAST(ERROR_NUMBER() AS NVARCHAR(20)));
    END CATCH;

    INSERT @Sonuc (Adim, Beklenen, Gercek)
    SELECT N'9) Reddedilen güncellemeden sonra stok hâlâ 7', N'7', CAST(StokAdedi AS NVARCHAR(20))
    FROM dbo.URUN WHERE UrunID = @U1;

    /* ---- İptal: stoklar iade edilmeli ---- */
    EXEC dbo.Siparis_Iptal @SiparisID = @Siparis;

    INSERT @Sonuc (Adim, Beklenen, Gercek)
    SELECT N'10) İptal sonrası gitar stoğu 10''a döndü', N'10', CAST(StokAdedi AS NVARCHAR(20))
    FROM dbo.URUN WHERE UrunID = @U1;

    INSERT @Sonuc (Adim, Beklenen, Gercek)
    SELECT N'11) İptal sonrası askı stoğu 3''e döndü', N'3', CAST(StokAdedi AS NVARCHAR(20))
    FROM dbo.URUN WHERE UrunID = @U2;

    /* ---- İptal edilmiş sipariş yeniden açılamaz (50005) ---- */
    BEGIN TRY
        EXEC dbo.Siparis_Guncelle @SiparisID = @Siparis, @PersonelID = @Personel,
                                  @AdresID = @Adres, @Durum = N'Hazirlaniyor';
        INSERT @Sonuc (Adim, Beklenen, Gercek)
        VALUES (N'12) İptal edilen sipariş yeniden açılamaz (hata no)', N'50005', N'HATA YOK');
    END TRY
    BEGIN CATCH
        INSERT @Sonuc (Adim, Beklenen, Gercek)
        VALUES (N'12) İptal edilen sipariş yeniden açılamaz (hata no)', N'50005', CAST(ERROR_NUMBER() AS NVARCHAR(20)));
    END CATCH;

    /* ---- Siparişi olan ürün silinemez (50004) ---- */
    BEGIN TRY
        EXEC dbo.Urun_Sil @UrunID = @U1;
        INSERT @Sonuc (Adim, Beklenen, Gercek)
        VALUES (N'13) Siparişi olan ürün silinemez (hata no)', N'50004', N'HATA YOK');
    END TRY
    BEGIN CATCH
        INSERT @Sonuc (Adim, Beklenen, Gercek)
        VALUES (N'13) Siparişi olan ürün silinemez (hata no)', N'50004', CAST(ERROR_NUMBER() AS NVARCHAR(20)));
    END CATCH;

    /* ---- Aynı e-posta ile ikinci müşteri eklenemez (50003) ---- */
    BEGIN TRY
        DECLARE @Kopya INT;
        EXEC dbo.Musteri_Ekle @Ad = N'TEST Kopya', @Soyad = N'Kullanıcı', @Email = N'test.musteri@example.com',
                              @MusteriID = @Kopya OUTPUT;
        INSERT @Sonuc (Adim, Beklenen, Gercek)
        VALUES (N'14) Aynı e-posta ikinci kez eklenemez (hata no)', N'50003', N'HATA YOK');
    END TRY
    BEGIN CATCH
        INSERT @Sonuc (Adim, Beklenen, Gercek)
        VALUES (N'14) Aynı e-posta ikinci kez eklenemez (hata no)', N'50003', CAST(ERROR_NUMBER() AS NVARCHAR(20)));
    END CATCH;

    /* ---- Silme: iptal edilmiş sipariş silinir, stok hareketleri korunur ---- */
    EXEC dbo.Siparis_Sil @SiparisID = @Siparis;

    INSERT @Sonuc (Adim, Beklenen, Gercek)
    SELECT N'15) Sipariş, kalemleri ve ödemesi silindi', N'0',
           CAST((SELECT COUNT(*) FROM dbo.SIPARIS      WHERE SiparisID = @Siparis)
              + (SELECT COUNT(*) FROM dbo.SIPARISDETAY WHERE SiparisID = @Siparis)
              + (SELECT COUNT(*) FROM dbo.ODEME        WHERE SiparisID = @Siparis) AS NVARCHAR(20));

    -- Gitar hareketleri: başlangıç girişi + sipariş çıkışı + adet artışı çıkışı + iptal iadesi = 4
    INSERT @Sonuc (Adim, Beklenen, Gercek)
    SELECT N'16) Sipariş silinse de stok hareket geçmişi duruyor (4 kayıt)', N'4', CAST(COUNT(*) AS NVARCHAR(20))
    FROM dbo.STOKHAREKET WHERE UrunID = @U1;

    INSERT @Sonuc (Adim, Beklenen, Gercek)
    SELECT N'17) Silinen siparişin hareketlerinde SiparisID boşaldı', N'0',
           CAST(COUNT(*) AS NVARCHAR(20))
    FROM dbo.STOKHAREKET WHERE UrunID = @U1 AND SiparisID IS NOT NULL;

END TRY
BEGIN CATCH
    INSERT @Sonuc (Adim, Beklenen, Gercek)
    VALUES (N'BEKLENMEYEN HATA: ' + LEFT(ERROR_MESSAGE(), 90), N'-',
            N'Satır ' + CAST(ERROR_LINE() AS NVARCHAR(10)));

    SELECT ERROR_NUMBER()    AS HataNo,
           ERROR_PROCEDURE() AS Procedure_Trigger,
           ERROR_LINE()      AS Satir,
           ERROR_MESSAGE()   AS Mesaj;
END CATCH;

/* ---- Temizlik ve doğrulama ---- */
EXEC #Test_Temizle;

INSERT @Sonuc (Adim, Beklenen, Gercek)
SELECT N'18) Test verisi temizlendi (TEST kayıtları kalmadı)', N'0',
       CAST((SELECT COUNT(*) FROM dbo.KATEGORI WHERE KategoriAdi LIKE N'TEST%')
          + (SELECT COUNT(*) FROM dbo.URUN     WHERE UrunAdi     LIKE N'TEST%')
          + (SELECT COUNT(*) FROM dbo.MUSTERI  WHERE Ad          LIKE N'TEST%') AS NVARCHAR(20));

SELECT Sira, Adim, Beklenen, Gercek, Sonuc FROM @Sonuc ORDER BY Sira;
GO

DROP PROCEDURE IF EXISTS #Test_Temizle;
GO
