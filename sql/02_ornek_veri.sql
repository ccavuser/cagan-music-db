/* =====================================================================
   02_ornek_veri.sql
   Amaç  : Mağazanın örnek verilerini kurar: 9 kategori, 30 marka, 5 tedarikçi,
           6 personel, 25 müşteri (+ adresleri), 58 ürün ve 58 sipariş
           (ödemeleri, stok hareketleri ve fiyat değişim kayıtlarıyla).
   Önce  : 01, 03, 04, 05, 06 çalıştırılmış olmalı ve tablolar BOŞ olmalı.
           (Tablolar doluysa betik bilerek hata verip durur. Sıfırlamak için
           01_tablolar.sql dosyasını yeniden çalıştırın, sonra bunu çalıştırın.)
   Nasıl : Dosyanın TAMAMINI seçip (Ctrl+A) bir kez çalıştırın. En sonda kayıt
           sayılarını ve bir stok tutarlılık kontrolünü gösterir.

   Notlar:
     * Marka ve model adları gerçektir. Fiyatlar, stoklar ve siparişler örnektir;
       güncel piyasa fiyatını yansıtmaz. Müşteri, personel ve tedarikçiler kurgusaldır.
     * Veri doğrudan INSERT ile değil, projedeki stored procedure'ler üzerinden girilir.
       Böylece trigger'lar çalışır: stok hareketleri, fiyat logu ve stok düşüşleri
       otomatik oluşur. (Tarihler geriye dönük görünsün diye sipariş/ödeme/hareket
       tarihleri sonradan UPDATE ile ayarlanır.)
     * Siparişler, rapor sorgularında farklı sonuçlar görünsün diye tasarlandı:
       - En çok ürün adedi alan müşteri : Ali Çelik (çok sayıda ucuz ürün)
       - En çok harcama yapan müşteri   : Kerem Yıldırım (pahalı bir gitar)
       - Hiç sipariş vermemiş 4 müşteri, iptal edilmiş 5 sipariş,
         fiyatı değişmiş ürünler (eski siparişler eski fiyatı korur).
   ===================================================================== */

USE Cagan_Music;
GO

SET NOCOUNT ON;

DROP TABLE IF EXISTS #Personel, #MusteriPlan, #AdresPlan, #UrunPlan, #FiyatPlan, #StokPlan, #SiparisPlan, #SiparisKalem;

/* Güvenlik: tablolar boş değilse devam etme */
IF EXISTS (SELECT 1 FROM dbo.KATEGORI) OR EXISTS (SELECT 1 FROM dbo.MARKA)
   OR EXISTS (SELECT 1 FROM dbo.MUSTERI) OR EXISTS (SELECT 1 FROM dbo.URUN)
   OR EXISTS (SELECT 1 FROM dbo.SIPARIS)
    THROW 50005, N'Tablolar boş değil. Önce 01_tablolar.sql dosyasını çalıştırın (tablolar sıfırlanır), sonra bu dosyayı çalıştırın.', 1;

DECLARE @id INT;

/* ---------------------------------------------------------------------
   1) KATEGORİLER
   --------------------------------------------------------------------- */
EXEC dbo.Kategori_Ekle @KategoriAdi = N'Elektro Gitar', @KategoriID = @id OUTPUT;
EXEC dbo.Kategori_Ekle @KategoriAdi = N'Akustik ve Klasik Gitar', @KategoriID = @id OUTPUT;
EXEC dbo.Kategori_Ekle @KategoriAdi = N'Bas Gitar', @KategoriID = @id OUTPUT;
EXEC dbo.Kategori_Ekle @KategoriAdi = N'Klavye ve Piyano', @KategoriID = @id OUTPUT;
EXEC dbo.Kategori_Ekle @KategoriAdi = N'Davul ve Perküsyon', @KategoriID = @id OUTPUT;
EXEC dbo.Kategori_Ekle @KategoriAdi = N'Gitar Amfisi', @KategoriID = @id OUTPUT;
EXEC dbo.Kategori_Ekle @KategoriAdi = N'Pedal ve Efekt', @KategoriID = @id OUTPUT;
EXEC dbo.Kategori_Ekle @KategoriAdi = N'Mikrofon ve Ses Kartı', @KategoriID = @id OUTPUT;
EXEC dbo.Kategori_Ekle @KategoriAdi = N'Aksesuar', @KategoriID = @id OUTPUT;

/* ---------------------------------------------------------------------
   2) MARKALAR
   --------------------------------------------------------------------- */
EXEC dbo.Marka_Ekle @MarkaAdi = N'Fender', @Ulke = N'ABD', @MarkaID = @id OUTPUT;
EXEC dbo.Marka_Ekle @MarkaAdi = N'Squier', @Ulke = N'ABD', @MarkaID = @id OUTPUT;
EXEC dbo.Marka_Ekle @MarkaAdi = N'Epiphone', @Ulke = N'ABD', @MarkaID = @id OUTPUT;
EXEC dbo.Marka_Ekle @MarkaAdi = N'Gibson', @Ulke = N'ABD', @MarkaID = @id OUTPUT;
EXEC dbo.Marka_Ekle @MarkaAdi = N'Ibanez', @Ulke = N'Japonya', @MarkaID = @id OUTPUT;
EXEC dbo.Marka_Ekle @MarkaAdi = N'Yamaha', @Ulke = N'Japonya', @MarkaID = @id OUTPUT;
EXEC dbo.Marka_Ekle @MarkaAdi = N'Cort', @Ulke = N'Güney Kore', @MarkaID = @id OUTPUT;
EXEC dbo.Marka_Ekle @MarkaAdi = N'Jackson', @Ulke = N'ABD', @MarkaID = @id OUTPUT;
EXEC dbo.Marka_Ekle @MarkaAdi = N'Takamine', @Ulke = N'Japonya', @MarkaID = @id OUTPUT;
EXEC dbo.Marka_Ekle @MarkaAdi = N'Taylor', @Ulke = N'ABD', @MarkaID = @id OUTPUT;
EXEC dbo.Marka_Ekle @MarkaAdi = N'Casio', @Ulke = N'Japonya', @MarkaID = @id OUTPUT;
EXEC dbo.Marka_Ekle @MarkaAdi = N'Roland', @Ulke = N'Japonya', @MarkaID = @id OUTPUT;
EXEC dbo.Marka_Ekle @MarkaAdi = N'Korg', @Ulke = N'Japonya', @MarkaID = @id OUTPUT;
EXEC dbo.Marka_Ekle @MarkaAdi = N'Pearl', @Ulke = N'Japonya', @MarkaID = @id OUTPUT;
EXEC dbo.Marka_Ekle @MarkaAdi = N'Zildjian', @Ulke = N'ABD', @MarkaID = @id OUTPUT;
EXEC dbo.Marka_Ekle @MarkaAdi = N'Meinl', @Ulke = N'Almanya', @MarkaID = @id OUTPUT;
EXEC dbo.Marka_Ekle @MarkaAdi = N'Vic Firth', @Ulke = N'ABD', @MarkaID = @id OUTPUT;
EXEC dbo.Marka_Ekle @MarkaAdi = N'Boss', @Ulke = N'Japonya', @MarkaID = @id OUTPUT;
EXEC dbo.Marka_Ekle @MarkaAdi = N'Orange', @Ulke = N'İngiltere', @MarkaID = @id OUTPUT;
EXEC dbo.Marka_Ekle @MarkaAdi = N'Blackstar', @Ulke = N'İngiltere', @MarkaID = @id OUTPUT;
EXEC dbo.Marka_Ekle @MarkaAdi = N'Marshall', @Ulke = N'İngiltere', @MarkaID = @id OUTPUT;
EXEC dbo.Marka_Ekle @MarkaAdi = N'Dunlop', @Ulke = N'ABD', @MarkaID = @id OUTPUT;
EXEC dbo.Marka_Ekle @MarkaAdi = N'Electro-Harmonix', @Ulke = N'ABD', @MarkaID = @id OUTPUT;
EXEC dbo.Marka_Ekle @MarkaAdi = N'MXR', @Ulke = N'ABD', @MarkaID = @id OUTPUT;
EXEC dbo.Marka_Ekle @MarkaAdi = N'Shure', @Ulke = N'ABD', @MarkaID = @id OUTPUT;
EXEC dbo.Marka_Ekle @MarkaAdi = N'Audio-Technica', @Ulke = N'Japonya', @MarkaID = @id OUTPUT;
EXEC dbo.Marka_Ekle @MarkaAdi = N'Focusrite', @Ulke = N'İngiltere', @MarkaID = @id OUTPUT;
EXEC dbo.Marka_Ekle @MarkaAdi = N'Behringer', @Ulke = N'Almanya', @MarkaID = @id OUTPUT;
EXEC dbo.Marka_Ekle @MarkaAdi = N'Ernie Ball', @Ulke = N'ABD', @MarkaID = @id OUTPUT;
EXEC dbo.Marka_Ekle @MarkaAdi = N'D''Addario', @Ulke = N'ABD', @MarkaID = @id OUTPUT;

/* ---------------------------------------------------------------------
   3) TEDARİKÇİLER
   --------------------------------------------------------------------- */
EXEC dbo.Tedarikci_Ekle @FirmaAdi = N'Akdeniz Müzik Dağıtım A.Ş.', @Telefon = N'0212 555 10 01', @Email = N'satis@akdenizmuzik.example.com', @TedarikciID = @id OUTPUT;
EXEC dbo.Tedarikci_Ekle @FirmaAdi = N'Başkent Enstrüman Ticaret Ltd. Şti.', @Telefon = N'0312 555 20 02', @Email = N'siparis@baskentenstruman.example.com', @TedarikciID = @id OUTPUT;
EXEC dbo.Tedarikci_Ekle @FirmaAdi = N'Ege Ses ve Müzik Ltd. Şti.', @Telefon = N'0232 555 30 03', @Email = N'info@egesesmuzik.example.com', @TedarikciID = @id OUTPUT;
EXEC dbo.Tedarikci_Ekle @FirmaAdi = N'Marmara Pro Audio San. ve Tic. A.Ş.', @Telefon = N'0216 555 40 04', @Email = N'satis@marmaraproaudio.example.com', @TedarikciID = @id OUTPUT;
EXEC dbo.Tedarikci_Ekle @FirmaAdi = N'Anadolu Aksesuar Pazarlama Ltd. Şti.', @Telefon = N'0224 555 50 05', @Email = N'iletisim@anadoluaksesuar.example.com', @TedarikciID = @id OUTPUT;

/* ---------------------------------------------------------------------
   4) PERSONEL
   --------------------------------------------------------------------- */
CREATE TABLE #Personel (Kod NVARCHAR(10) NOT NULL PRIMARY KEY, PersonelID INT NOT NULL);

EXEC dbo.Personel_Ekle @Ad = N'Murat', @Soyad = N'Demir', @Gorev = N'Mağaza Müdürü', @IseBaslamaTarihi = '2019-03-04', @PersonelID = @id OUTPUT;
INSERT #Personel (Kod, PersonelID) VALUES (N'P1', @id);
EXEC dbo.Personel_Ekle @Ad = N'Seher', @Soyad = N'Kılıç', @Gorev = N'Satış Danışmanı', @IseBaslamaTarihi = '2021-06-14', @PersonelID = @id OUTPUT;
INSERT #Personel (Kod, PersonelID) VALUES (N'P2', @id);
EXEC dbo.Personel_Ekle @Ad = N'Berkay', @Soyad = N'Taşkın', @Gorev = N'Satış Danışmanı', @IseBaslamaTarihi = '2022-02-01', @PersonelID = @id OUTPUT;
INSERT #Personel (Kod, PersonelID) VALUES (N'P3', @id);
EXEC dbo.Personel_Ekle @Ad = N'Ceren', @Soyad = N'Uysal', @Gorev = N'Kasiyer', @IseBaslamaTarihi = '2022-09-12', @PersonelID = @id OUTPUT;
INSERT #Personel (Kod, PersonelID) VALUES (N'P4', @id);
EXEC dbo.Personel_Ekle @Ad = N'Kaan', @Soyad = N'Özkan', @Gorev = N'Depo Sorumlusu', @IseBaslamaTarihi = '2020-11-23', @PersonelID = @id OUTPUT;
INSERT #Personel (Kod, PersonelID) VALUES (N'P5', @id);
EXEC dbo.Personel_Ekle @Ad = N'Deniz', @Soyad = N'Erkan', @Gorev = N'Satış Danışmanı', @IseBaslamaTarihi = '2023-05-08', @PersonelID = @id OUTPUT;
INSERT #Personel (Kod, PersonelID) VALUES (N'P6', @id);

/* ---------------------------------------------------------------------
   5) MÜŞTERİLER VE ADRESLERİ
   --------------------------------------------------------------------- */
CREATE TABLE #MusteriPlan (
    Kod NVARCHAR(10) NOT NULL PRIMARY KEY, Ad NVARCHAR(50) NOT NULL, Soyad NVARCHAR(50) NOT NULL,
    Email NVARCHAR(100) NOT NULL, Telefon NVARCHAR(20) NULL, KayitTarihi DATETIME2(0) NOT NULL,
    MusteriID INT NULL);

INSERT #MusteriPlan (Kod, Ad, Soyad, Email, Telefon, KayitTarihi) VALUES
    (N'M01', N'Ahmet', N'Yılmaz', N'ahmet.yilmaz@example.com', N'0532 555 01 10', '2026-10-13T13:00:00'),
    (N'M02', N'Ayşe', N'Korkmaz', N'ayse.korkmaz@example.org', N'0533 555 01 11', '2026-10-03T10:00:00'),
    (N'M03', N'Mehmet', N'Öztürk', N'mehmet.ozturk@example.net', N'0535 555 01 12', '2026-08-23T17:00:00'),
    (N'M04', N'Fatma', N'Aksoy', N'fatma.aksoy@example.com', N'0541 555 01 13', '2026-08-16T08:00:00'),
    (N'M05', N'Ali', N'Çelik', N'ali.celik@example.org', N'0542 555 01 14', '2026-07-28T07:00:00'),
    (N'M06', N'Zeynep', N'Kaya', N'zeynep.kaya@example.net', N'0505 555 01 15', '2026-10-04T14:00:00'),
    (N'M07', N'Mustafa', N'Şahin', N'mustafa.sahin@example.com', N'0506 555 01 16', '2026-10-30T17:00:00'),
    (N'M08', N'Elif', N'Doğan', N'elif.dogan@example.org', N'0532 555 01 17', '2026-08-15T18:00:00'),
    (N'M09', N'Hasan', N'Arslan', N'hasan.arslan@example.net', N'0533 555 01 18', '2026-12-05T10:00:00'),
    (N'M10', N'Büşra', N'Kurt', N'busra.kurt@example.com', N'0535 555 01 19', '2026-10-18T16:00:00'),
    (N'M11', N'Emre', N'Aydın', N'emre.aydin@example.org', N'0541 555 01 20', '2026-09-10T13:00:00'),
    (N'M12', N'Seda', N'Polat', N'seda.polat@example.net', N'0542 555 01 21', '2026-08-04T14:00:00'),
    (N'M13', N'Kerem', N'Yıldırım', N'kerem.yildirim@example.com', N'0505 555 01 22', '2026-09-22T09:00:00'),
    (N'M14', N'Derya', N'Erdoğan', N'derya.erdogan@example.org', N'0506 555 01 23', '2026-09-09T16:00:00'),
    (N'M15', N'Burak', N'Güneş', N'burak.gunes@example.net', N'0532 555 01 24', '2026-09-09T09:00:00'),
    (N'M16', N'Gizem', N'Aslan', N'gizem.aslan@example.com', N'0533 555 01 25', '2026-09-05T10:00:00'),
    (N'M17', N'Onur', N'Çetin', N'onur.cetin@example.org', N'0535 555 01 26', '2026-08-23T05:00:00'),
    (N'M18', N'Merve', N'Bulut', N'merve.bulut@example.net', N'0541 555 01 27', '2026-08-06T15:00:00'),
    (N'M19', N'Cem', N'Taş', N'cem.tas@example.com', N'0542 555 01 28', '2026-09-16T10:00:00'),
    (N'M20', N'Pınar', N'Acar', N'pinar.acar@example.org', N'0505 555 01 29', '2026-09-03T13:00:00'),
    (N'M21', N'Tolga', N'Özdemir', N'tolga.ozdemir@example.net', N'0506 555 01 30', '2026-08-10T05:00:00'),
    (N'M22', N'Nazlı', N'Yavuz', N'nazli.yavuz@example.com', N'0532 555 01 31', '2026-11-09T13:00:00'),
    (N'M23', N'Barış', N'Koç', N'baris.koc@example.org', N'0533 555 01 32', '2026-09-20T19:00:00'),
    (N'M24', N'Ece', N'Tekin', N'ece.tekin@example.net', N'0535 555 01 33', '2026-11-10T12:00:00'),
    (N'M25', N'Volkan', N'Erten', N'volkan.erten@example.com', N'0541 555 01 34', '2026-12-03T12:00:00');

CREATE TABLE #AdresPlan (
    Sno INT IDENTITY(1,1) PRIMARY KEY, MusteriKod NVARCHAR(10) NOT NULL, Baslik NVARCHAR(50) NOT NULL,
    Sehir NVARCHAR(50) NOT NULL, Ilce NVARCHAR(50) NOT NULL, AcikAdres NVARCHAR(200) NOT NULL,
    AdresID INT NULL);

INSERT #AdresPlan (MusteriKod, Baslik, Sehir, Ilce, AcikAdres) VALUES
    (N'M01', N'Ev', N'İstanbul', N'Kadıköy', N'Çınar Mah. Menekşe Sk. No:3 D:1'),
    (N'M02', N'Ev', N'Ankara', N'Çankaya', N'Gül Mah. Barış Sk. No:5 D:2'),
    (N'M02', N'İş', N'Ankara', N'Çankaya', N'Ofis, Sanayi Sitesi 3. Blok No:8'),
    (N'M03', N'Ev', N'İzmir', N'Karşıyaka', N'Papatya Mah. Akasya Sk. No:7 D:3'),
    (N'M04', N'Ev', N'Bursa', N'Nilüfer', N'Cumhuriyet Mah. Lale Sk. No:9 D:4'),
    (N'M05', N'Ev', N'İstanbul', N'Beşiktaş', N'Yeni Mah. Dere Sk. No:11 D:5'),
    (N'M05', N'İş', N'İstanbul', N'Beşiktaş', N'Müzik atölyesi, Sanayi Sitesi 6. Blok No:11'),
    (N'M06', N'Ev', N'Antalya', N'Muratpaşa', N'Bahçelievler Mah. Kardelen Sk. No:13 D:6'),
    (N'M07', N'Ev', N'Eskişehir', N'Tepebaşı', N'Fatih Mah. Gökçe Sk. No:15 D:1'),
    (N'M08', N'Ev', N'İstanbul', N'Üsküdar', N'İstiklal Mah. Çamlık Sk. No:17 D:2'),
    (N'M08', N'İş', N'İstanbul', N'Üsküdar', N'Ofis, Sanayi Sitesi 4. Blok No:14'),
    (N'M09', N'Ev', N'Konya', N'Selçuklu', N'Yıldız Mah. Menekşe Sk. No:19 D:3'),
    (N'M10', N'Ev', N'Trabzon', N'Ortahisar', N'Zafer Mah. Barış Sk. No:21 D:4'),
    (N'M11', N'Ev', N'Ankara', N'Yenimahalle', N'Çınar Mah. Akasya Sk. No:23 D:5'),
    (N'M11', N'İş', N'Ankara', N'Yenimahalle', N'Ofis, Sanayi Sitesi 2. Blok No:17'),
    (N'M12', N'Ev', N'İzmir', N'Bornova', N'Gül Mah. Lale Sk. No:25 D:6'),
    (N'M13', N'Ev', N'İstanbul', N'Şişli', N'Papatya Mah. Dere Sk. No:27 D:1'),
    (N'M13', N'İş', N'İstanbul', N'Şişli', N'Ofis, Sanayi Sitesi 4. Blok No:19'),
    (N'M14', N'Ev', N'Adana', N'Seyhan', N'Cumhuriyet Mah. Kardelen Sk. No:29 D:2'),
    (N'M15', N'Ev', N'Samsun', N'Atakum', N'Yeni Mah. Gökçe Sk. No:31 D:3'),
    (N'M16', N'Ev', N'İstanbul', N'Maltepe', N'Bahçelievler Mah. Çamlık Sk. No:33 D:4'),
    (N'M17', N'Ev', N'Kocaeli', N'İzmit', N'Fatih Mah. Menekşe Sk. No:35 D:5'),
    (N'M18', N'Ev', N'Mersin', N'Yenişehir', N'İstiklal Mah. Barış Sk. No:37 D:6'),
    (N'M19', N'Ev', N'Bursa', N'Osmangazi', N'Yıldız Mah. Akasya Sk. No:39 D:1'),
    (N'M20', N'Ev', N'Denizli', N'Pamukkale', N'Zafer Mah. Lale Sk. No:41 D:2'),
    (N'M21', N'Ev', N'Gaziantep', N'Şahinbey', N'Çınar Mah. Dere Sk. No:43 D:3'),
    (N'M22', N'Ev', N'Kayseri', N'Melikgazi', N'Gül Mah. Kardelen Sk. No:45 D:4'),
    (N'M23', N'Ev', N'Muğla', N'Menteşe', N'Papatya Mah. Gökçe Sk. No:47 D:5'),
    (N'M24', N'Ev', N'İstanbul', N'Bakırköy', N'Cumhuriyet Mah. Çamlık Sk. No:49 D:6'),
    (N'M25', N'Ev', N'Ankara', N'Etimesgut', N'Yeni Mah. Menekşe Sk. No:51 D:1');

DECLARE @mKod NVARCHAR(10), @mAd NVARCHAR(50), @mSoyad NVARCHAR(50), @mEmail NVARCHAR(100),
        @mTel NVARCHAR(20), @mKayit DATETIME2(0);

DECLARE cMusteri CURSOR LOCAL STATIC READ_ONLY FOR
    SELECT Kod, Ad, Soyad, Email, Telefon, KayitTarihi FROM #MusteriPlan ORDER BY Kod;
OPEN cMusteri;
FETCH NEXT FROM cMusteri INTO @mKod, @mAd, @mSoyad, @mEmail, @mTel, @mKayit;
WHILE @@FETCH_STATUS = 0
BEGIN
    EXEC dbo.Musteri_Ekle @Ad = @mAd, @Soyad = @mSoyad, @Email = @mEmail, @Telefon = @mTel, @MusteriID = @id OUTPUT;
    UPDATE dbo.MUSTERI SET KayitTarihi = @mKayit WHERE MusteriID = @id;
    UPDATE #MusteriPlan SET MusteriID = @id WHERE Kod = @mKod;
    FETCH NEXT FROM cMusteri INTO @mKod, @mAd, @mSoyad, @mEmail, @mTel, @mKayit;
END;
CLOSE cMusteri;
DEALLOCATE cMusteri;

DECLARE @aSno INT, @aMusteri INT, @aBaslik NVARCHAR(50), @aSehir NVARCHAR(50), @aIlce NVARCHAR(50), @aAcik NVARCHAR(200);

DECLARE cAdres CURSOR LOCAL STATIC READ_ONLY FOR
    SELECT a.Sno, m.MusteriID, a.Baslik, a.Sehir, a.Ilce, a.AcikAdres
    FROM #AdresPlan AS a JOIN #MusteriPlan AS m ON m.Kod = a.MusteriKod
    ORDER BY a.Sno;
OPEN cAdres;
FETCH NEXT FROM cAdres INTO @aSno, @aMusteri, @aBaslik, @aSehir, @aIlce, @aAcik;
WHILE @@FETCH_STATUS = 0
BEGIN
    EXEC dbo.Adres_Ekle @MusteriID = @aMusteri, @Baslik = @aBaslik, @Sehir = @aSehir, @Ilce = @aIlce,
                        @AcikAdres = @aAcik, @AdresID = @id OUTPUT;
    UPDATE #AdresPlan SET AdresID = @id WHERE Sno = @aSno;
    FETCH NEXT FROM cAdres INTO @aSno, @aMusteri, @aBaslik, @aSehir, @aIlce, @aAcik;
END;
CLOSE cAdres;
DEALLOCATE cAdres;

/* ---------------------------------------------------------------------
   6) ÜRÜNLER (başlangıç stoğu, Urun_Ekle ile stok hareketi olarak girilir)
   --------------------------------------------------------------------- */
CREATE TABLE #UrunPlan (
    Kod NVARCHAR(20) NOT NULL PRIMARY KEY, UrunAdi NVARCHAR(100) NOT NULL, Kategori NVARCHAR(50) NOT NULL,
    Marka NVARCHAR(50) NOT NULL, Tedarikci NVARCHAR(100) NOT NULL, Fiyat DECIMAL(10,2) NOT NULL,
    Stok INT NOT NULL, Aciklama NVARCHAR(500) NULL, UrunID INT NULL);

INSERT #UrunPlan (Kod, UrunAdi, Kategori, Marka, Tedarikci, Fiyat, Stok, Aciklama) VALUES
    (N'strat', N'Fender Player Stratocaster', N'Elektro Gitar', N'Fender', N'Akdeniz Müzik Dağıtım A.Ş.', 52900.00, 10, N'Meksika üretimi, 3 single-coil manyetikli klasik elektro gitar.'),
    (N'tele', N'Fender Player Telecaster', N'Elektro Gitar', N'Fender', N'Akdeniz Müzik Dağıtım A.Ş.', 52900.00, 9, N'Meksika üretimi, 2 single-coil manyetikli Telecaster modeli.'),
    (N'sqstrat', N'Squier Classic Vibe ''60s Stratocaster', N'Elektro Gitar', N'Squier', N'Akdeniz Müzik Dağıtım A.Ş.', 21900.00, 8, N'Vintage seslendirmeli, uygun fiyatlı Stratocaster.'),
    (N'sqtele', N'Squier Classic Vibe ''50s Telecaster', N'Elektro Gitar', N'Squier', N'Akdeniz Müzik Dağıtım A.Ş.', 21900.00, 10, N'Vintage seslendirmeli, uygun fiyatlı Telecaster.'),
    (N'epilp', N'Epiphone Les Paul Standard 50s', N'Elektro Gitar', N'Epiphone', N'Akdeniz Müzik Dağıtım A.Ş.', 29900.00, 3, N'Humbucker manyetikli Les Paul tarzı elektro gitar.'),
    (N'gibsonlp', N'Gibson Les Paul Standard 60s', N'Elektro Gitar', N'Gibson', N'Akdeniz Müzik Dağıtım A.Ş.', 215000.00, 2, N'Premium Les Paul modeli, sınırlı stok.'),
    (N'ibrg', N'Ibanez RG421', N'Elektro Gitar', N'Ibanez', N'Akdeniz Müzik Dağıtım A.Ş.', 24500.00, 9, N'İnce boyunlu, rock ve metal için elektro gitar.'),
    (N'ibgrx', N'Ibanez GRX70QA', N'Elektro Gitar', N'Ibanez', N'Akdeniz Müzik Dağıtım A.Ş.', 13900.00, 10, N'Başlangıç seviyesi elektro gitar.'),
    (N'yamp', N'Yamaha Pacifica 112V', N'Elektro Gitar', N'Yamaha', N'Başkent Enstrüman Ticaret Ltd. Şti.', 18900.00, 8, N'Çok yönlü, başlangıç ve orta seviye elektro gitar.'),
    (N'cortg', N'Cort G250', N'Elektro Gitar', N'Cort', N'Akdeniz Müzik Dağıtım A.Ş.', 14900.00, 10, N'Humbucker manyetikli elektro gitar.'),
    (N'jackson', N'Jackson JS22 Dinky', N'Elektro Gitar', N'Jackson', N'Akdeniz Müzik Dağıtım A.Ş.', 17500.00, 4, N'Hızlı boyunlu, rock ve metal odaklı elektro gitar.'),
    (N'yamf310', N'Yamaha F310', N'Akustik ve Klasik Gitar', N'Yamaha', N'Başkent Enstrüman Ticaret Ltd. Şti.', 8900.00, 14, N'Başlangıç için popüler akustik gitar.'),
    (N'yamfg800', N'Yamaha FG800', N'Akustik ve Klasik Gitar', N'Yamaha', N'Başkent Enstrüman Ticaret Ltd. Şti.', 17500.00, 11, N'Masif kapaklı akustik gitar.'),
    (N'cortad810', N'Cort AD810', N'Akustik ve Klasik Gitar', N'Cort', N'Akdeniz Müzik Dağıtım A.Ş.', 8500.00, 12, N'Dreadnought gövdeli akustik gitar.'),
    (N'fendcd60', N'Fender CD-60S', N'Akustik ve Klasik Gitar', N'Fender', N'Akdeniz Müzik Dağıtım A.Ş.', 14900.00, 8, N'Dreadnought gövdeli akustik gitar.'),
    (N'takgd30', N'Takamine GD30CE', N'Akustik ve Klasik Gitar', N'Takamine', N'Akdeniz Müzik Dağıtım A.Ş.', 22900.00, 4, N'Ses çıkışlı (elektro akustik) gitar.'),
    (N'taylgs', N'Taylor GS Mini', N'Akustik ve Klasik Gitar', N'Taylor', N'Akdeniz Müzik Dağıtım A.Ş.', 74900.00, 3, N'Seyahat boyu, yüksek kalite akustik gitar.'),
    (N'yamc40', N'Yamaha C40 Klasik Gitar', N'Akustik ve Klasik Gitar', N'Yamaha', N'Başkent Enstrüman Ticaret Ltd. Şti.', 7400.00, 15, N'Naylon telli, başlangıç seviyesi klasik gitar.'),
    (N'cortac100', N'Cort AC100', N'Akustik ve Klasik Gitar', N'Cort', N'Akdeniz Müzik Dağıtım A.Ş.', 8200.00, 8, N'Naylon telli klasik gitar.'),
    (N'fendpbass', N'Fender Player Precision Bass', N'Bas Gitar', N'Fender', N'Akdeniz Müzik Dağıtım A.Ş.', 56900.00, 3, N'Meksika üretimi Precision Bass.'),
    (N'sqjazz', N'Squier Affinity Jazz Bass', N'Bas Gitar', N'Squier', N'Akdeniz Müzik Dağıtım A.Ş.', 14900.00, 11, N'Uygun fiyatlı Jazz Bass.'),
    (N'ibsr300', N'Ibanez SR300E', N'Bas Gitar', N'Ibanez', N'Akdeniz Müzik Dağıtım A.Ş.', 25900.00, 4, N'Aktif devreli 4 telli bas gitar.'),
    (N'yamtrbx', N'Yamaha TRBX304', N'Bas Gitar', N'Yamaha', N'Başkent Enstrüman Ticaret Ltd. Şti.', 22500.00, 9, N'Aktif devreli 4 telli bas gitar.'),
    (N'yamp45', N'Yamaha P-45 Dijital Piyano', N'Klavye ve Piyano', N'Yamaha', N'Başkent Enstrüman Ticaret Ltd. Şti.', 27900.00, 10, N'88 tuşlu, ağırlıklı tuşlu dijital piyano.'),
    (N'yampsr', N'Yamaha PSR-E373', N'Klavye ve Piyano', N'Yamaha', N'Başkent Enstrüman Ticaret Ltd. Şti.', 14500.00, 8, N'61 tuşlu arranger klavye.'),
    (N'cascdp', N'Casio CDP-S110', N'Klavye ve Piyano', N'Casio', N'Başkent Enstrüman Ticaret Ltd. Şti.', 20900.00, 9, N'88 tuşlu ince gövdeli dijital piyano.'),
    (N'casct', N'Casio CT-S300', N'Klavye ve Piyano', N'Casio', N'Başkent Enstrüman Ticaret Ltd. Şti.', 9900.00, 9, N'61 tuşlu taşınabilir klavye.'),
    (N'rolfp10', N'Roland FP-10', N'Klavye ve Piyano', N'Roland', N'Başkent Enstrüman Ticaret Ltd. Şti.', 25500.00, 8, N'88 tuşlu taşınabilir dijital piyano.'),
    (N'korgb2', N'Korg B2', N'Klavye ve Piyano', N'Korg', N'Başkent Enstrüman Ticaret Ltd. Şti.', 23900.00, 4, N'88 tuşlu dijital piyano.'),
    (N'pearl', N'Pearl Roadshow Davul Seti', N'Davul ve Perküsyon', N'Pearl', N'Ege Ses ve Müzik Ltd. Şti.', 32500.00, 3, N'Başlangıç için komple akustik davul seti.'),
    (N'yamryd', N'Yamaha Rydeen Davul Seti', N'Davul ve Perküsyon', N'Yamaha', N'Ege Ses ve Müzik Ltd. Şti.', 38900.00, 3, N'Komple akustik davul seti.'),
    (N'roltd1', N'Roland TD-1DMK Elektronik Davul', N'Davul ve Perküsyon', N'Roland', N'Ege Ses ve Müzik Ltd. Şti.', 56500.00, 2, N'Mesh pedli elektronik davul seti.'),
    (N'zilcust', N'Zildjian A Custom 20 inç Ride', N'Davul ve Perküsyon', N'Zildjian', N'Ege Ses ve Müzik Ltd. Şti.', 17900.00, 8, N'20 inç ride zil.'),
    (N'meincajon', N'Meinl Headliner Cajon', N'Davul ve Perküsyon', N'Meinl', N'Ege Ses ve Müzik Ltd. Şti.', 5200.00, 10, N'Oturularak çalınan ahşap cajon.'),
    (N'vic5a', N'Vic Firth 5A Davul Çubuğu', N'Davul ve Perküsyon', N'Vic Firth', N'Ege Ses ve Müzik Ltd. Şti.', 950.00, 40, N'Hickory ağacından 5A davul çubuğu (çift).'),
    (N'fendfront', N'Fender Frontman 10G', N'Gitar Amfisi', N'Fender', N'Marmara Pro Audio San. ve Tic. A.Ş.', 4900.00, 12, N'10 watt çalışma amfisi.'),
    (N'katana', N'Boss Katana-50 MkII', N'Gitar Amfisi', N'Boss', N'Marmara Pro Audio San. ve Tic. A.Ş.', 15900.00, 10, N'50 watt, çok yönlü efektli gitar amfisi.'),
    (N'orange', N'Orange Crush 20RT', N'Gitar Amfisi', N'Orange', N'Marmara Pro Audio San. ve Tic. A.Ş.', 11900.00, 9, N'20 watt, reverb ve tunerlı amfi.'),
    (N'blackfly', N'Blackstar Fly 3', N'Gitar Amfisi', N'Blackstar', N'Marmara Pro Audio San. ve Tic. A.Ş.', 3900.00, 15, N'3 watt, taşınabilir mini amfi.'),
    (N'marshmg', N'Marshall MG30GFX', N'Gitar Amfisi', N'Marshall', N'Marmara Pro Audio San. ve Tic. A.Ş.', 9900.00, 10, N'30 watt, dahili efektli amfi.'),
    (N'ds1', N'Boss DS-1 Distortion', N'Pedal ve Efekt', N'Boss', N'Marmara Pro Audio San. ve Tic. A.Ş.', 5400.00, 14, N'Klasik distortion pedalı.'),
    (N'bd2', N'Boss BD-2 Blues Driver', N'Pedal ve Efekt', N'Boss', N'Marmara Pro Audio San. ve Tic. A.Ş.', 6500.00, 9, N'Overdrive pedalı.'),
    (N'ts9', N'Ibanez TS9 Tube Screamer', N'Pedal ve Efekt', N'Ibanez', N'Marmara Pro Audio San. ve Tic. A.Ş.', 6900.00, 9, N'Klasik overdrive pedalı.'),
    (N'bigmuff', N'Electro-Harmonix Big Muff Pi', N'Pedal ve Efekt', N'Electro-Harmonix', N'Marmara Pro Audio San. ve Tic. A.Ş.', 7900.00, 10, N'Fuzz/distortion pedalı.'),
    (N'crybaby', N'Dunlop Cry Baby GCB95 Wah', N'Pedal ve Efekt', N'Dunlop', N'Marmara Pro Audio San. ve Tic. A.Ş.', 6200.00, 8, N'Wah-wah pedalı.'),
    (N'carboncopy', N'MXR M169 Carbon Copy Delay', N'Pedal ve Efekt', N'MXR', N'Marmara Pro Audio San. ve Tic. A.Ş.', 9400.00, 9, N'Analog delay pedalı.'),
    (N'tu3', N'Boss TU-3 Tuner Pedalı', N'Pedal ve Efekt', N'Boss', N'Marmara Pro Audio San. ve Tic. A.Ş.', 4900.00, 12, N'Sahne tipi akort pedalı.'),
    (N'sm58', N'Shure SM58 Dinamik Mikrofon', N'Mikrofon ve Ses Kartı', N'Shure', N'Marmara Pro Audio San. ve Tic. A.Ş.', 6900.00, 15, N'Vokal için dinamik mikrofon.'),
    (N'sm57', N'Shure SM57 Enstrüman Mikrofonu', N'Mikrofon ve Ses Kartı', N'Shure', N'Marmara Pro Audio San. ve Tic. A.Ş.', 6600.00, 10, N'Enstrüman ve amfi kaydı için dinamik mikrofon.'),
    (N'at2020', N'Audio-Technica AT2020 Stüdyo Mikrofonu', N'Mikrofon ve Ses Kartı', N'Audio-Technica', N'Marmara Pro Audio San. ve Tic. A.Ş.', 5900.00, 8, N'Kondansatör stüdyo mikrofonu.'),
    (N'scarlett', N'Focusrite Scarlett 2i2 (4th Gen)', N'Mikrofon ve Ses Kartı', N'Focusrite', N'Marmara Pro Audio San. ve Tic. A.Ş.', 10900.00, 8, N'2 girişli USB ses kartı.'),
    (N'umu2', N'Behringer U-Phoria UM2', N'Mikrofon ve Ses Kartı', N'Behringer', N'Marmara Pro Audio San. ve Tic. A.Ş.', 1900.00, 14, N'2 girişli giriş seviyesi USB ses kartı.'),
    (N'slinky', N'Ernie Ball Regular Slinky 10-46 Tel Seti', N'Aksesuar', N'Ernie Ball', N'Anadolu Aksesuar Pazarlama Ltd. Şti.', 650.00, 80, N'Elektro gitar tel seti (010-046).'),
    (N'exl110', N'D''Addario EXL110 Elektro Gitar Teli', N'Aksesuar', N'D''Addario', N'Anadolu Aksesuar Pazarlama Ltd. Şti.', 600.00, 90, N'Elektro gitar tel seti (010-046).'),
    (N'tortex', N'Dunlop Tortex Standard 0.73 Pena (12''li)', N'Aksesuar', N'Dunlop', N'Anadolu Aksesuar Pazarlama Ltd. Şti.', 450.00, 120, N'12''li pena paketi.'),
    (N'strap', N'D''Addario Planet Waves Gitar Askısı', N'Aksesuar', N'D''Addario', N'Anadolu Aksesuar Pazarlama Ltd. Şti.', 750.00, 40, N'Ayarlanabilir gitar askısı.'),
    (N'pitchclip', N'Korg Pitchclip 2 Klipsli Akort Cihazı', N'Aksesuar', N'Korg', N'Anadolu Aksesuar Pazarlama Ltd. Şti.', 850.00, 30, N'Başlık tipi klipsli akort cihazı.'),
    (N'cable', N'Fender Professional Series Enstrüman Kablosu 3 m', N'Aksesuar', N'Fender', N'Anadolu Aksesuar Pazarlama Ltd. Şti.', 1450.00, 35, N'3 metre enstrüman kablosu.');

DECLARE @uKod NVARCHAR(20), @uAdi NVARCHAR(100), @uKategori NVARCHAR(50), @uMarka NVARCHAR(50),
        @uTedarikci NVARCHAR(100), @uFiyat DECIMAL(10,2), @uStok INT, @uAcik NVARCHAR(500),
        @katID INT, @markaID INT, @tedID INT;

DECLARE cUrun CURSOR LOCAL STATIC READ_ONLY FOR
    SELECT Kod, UrunAdi, Kategori, Marka, Tedarikci, Fiyat, Stok, Aciklama FROM #UrunPlan ORDER BY Kod;
OPEN cUrun;
FETCH NEXT FROM cUrun INTO @uKod, @uAdi, @uKategori, @uMarka, @uTedarikci, @uFiyat, @uStok, @uAcik;
WHILE @@FETCH_STATUS = 0
BEGIN
    SELECT @katID   = KategoriID  FROM dbo.KATEGORI  WHERE KategoriAdi = @uKategori;
    SELECT @markaID = MarkaID     FROM dbo.MARKA     WHERE MarkaAdi    = @uMarka;
    SELECT @tedID   = TedarikciID FROM dbo.TEDARIKCI WHERE FirmaAdi    = @uTedarikci;

    EXEC dbo.Urun_Ekle @UrunAdi = @uAdi, @KategoriID = @katID, @MarkaID = @markaID, @TedarikciID = @tedID,
                       @Fiyat = @uFiyat, @BaslangicStok = @uStok, @Aciklama = @uAcik, @UrunID = @id OUTPUT;
    UPDATE dbo.STOKHAREKET SET HareketTarihi = '2026-09-15T09:00:00' WHERE UrunID = @id;
    UPDATE #UrunPlan SET UrunID = @id WHERE Kod = @uKod;
    FETCH NEXT FROM cUrun INTO @uKod, @uAdi, @uKategori, @uMarka, @uTedarikci, @uFiyat, @uStok, @uAcik;
END;
CLOSE cUrun;
DEALLOCATE cUrun;

/* ---------------------------------------------------------------------
   7) FİYAT DEĞİŞİMLERİ VE STOK GİRİŞLERİ (planı, siparişler sırasında tarihine gelince uygulanır)
   --------------------------------------------------------------------- */
CREATE TABLE #FiyatPlan (
    Sno INT IDENTITY(1,1) PRIMARY KEY, Tarih DATETIME2(0) NOT NULL, UrunKod NVARCHAR(20) NOT NULL,
    YeniFiyat DECIMAL(10,2) NOT NULL, Islendi BIT NOT NULL DEFAULT 0);
CREATE TABLE #StokPlan (
    Sno INT IDENTITY(1,1) PRIMARY KEY, Tarih DATETIME2(0) NOT NULL, UrunKod NVARCHAR(20) NOT NULL,
    Adet INT NOT NULL, Islendi BIT NOT NULL DEFAULT 0);

INSERT #FiyatPlan (Tarih, UrunKod, YeniFiyat) VALUES
    ('2026-11-01T09:00:00', N'strat', 54900.00),
    ('2026-11-01T09:00:00', N'ds1', 5900.00),
    ('2026-11-01T09:00:00', N'sm58', 7400.00),
    ('2026-11-01T09:00:00', N'yamf310', 9500.00),
    ('2026-11-01T09:00:00', N'slinky', 700.00),
    ('2026-11-01T09:00:00', N'rolfp10', 26500.00),
    ('2026-11-27T09:00:00', N'katana', 14900.00),
    ('2026-11-27T09:00:00', N'casct', 9490.00),
    ('2026-11-27T09:00:00', N'yamp45', 26900.00),
    ('2026-12-02T09:00:00', N'katana', 15900.00);

INSERT #StokPlan (Tarih, UrunKod, Adet) VALUES
    ('2026-10-10T09:30:00', N'slinky', 40),
    ('2026-10-10T09:30:00', N'tortex', 60),
    ('2026-10-10T09:30:00', N'exl110', 30),
    ('2026-11-05T09:30:00', N'ds1', 6),
    ('2026-11-20T09:30:00', N'sm58', 8),
    ('2026-12-01T09:30:00', N'yamf310', 6);

/* ---------------------------------------------------------------------
   8) SİPARİŞ PLANI (siparişler tarih sırasıyla Siparis_Olustur ile girilir)
      TeslimTipi: Ev / Is = müşterinin kayıtlı adresi, Magaza = mağazadan teslim (adres yok)
   --------------------------------------------------------------------- */
CREATE TABLE #SiparisPlan (
    Sira INT NOT NULL PRIMARY KEY, MusteriKod NVARCHAR(10) NOT NULL, PersonelKod NVARCHAR(10) NOT NULL,
    Tarih DATETIME2(0) NOT NULL, TeslimTipi NVARCHAR(10) NOT NULL, OdemeTuru NVARCHAR(20) NOT NULL,
    Taksit TINYINT NOT NULL, Durum NVARCHAR(20) NOT NULL);
CREATE TABLE #SiparisKalem (
    Sira INT NOT NULL, UrunKod NVARCHAR(20) NOT NULL, Adet INT NOT NULL, PRIMARY KEY (Sira, UrunKod));

INSERT #SiparisPlan (Sira, MusteriKod, PersonelKod, Tarih, TeslimTipi, OdemeTuru, Taksit, Durum) VALUES
    (1, N'M21', N'P6', '2026-09-21T10:29:00', N'Ev', N'Kredi Karti', 6, N'Teslim Edildi'),
    (2, N'M05', N'P2', '2026-09-24T11:20:00', N'Is', N'Havale', 1, N'Teslim Edildi'),
    (3, N'M14', N'P3', '2026-09-25T18:03:00', N'Ev', N'Kredi Karti', 3, N'Teslim Edildi'),
    (4, N'M08', N'P1', '2026-09-25T19:24:00', N'Ev', N'Kredi Karti', 12, N'Teslim Edildi'),
    (5, N'M17', N'P6', '2026-09-30T10:59:00', N'Ev', N'Kredi Karti', 3, N'Teslim Edildi'),
    (6, N'M21', N'P4', '2026-09-30T12:43:00', N'Ev', N'Nakit', 1, N'Teslim Edildi'),
    (7, N'M03', N'P6', '2026-09-30T18:41:00', N'Ev', N'Nakit', 1, N'Teslim Edildi'),
    (8, N'M12', N'P3', '2026-09-30T18:44:00', N'Ev', N'Kredi Karti', 1, N'Teslim Edildi'),
    (9, N'M17', N'P3', '2026-09-30T19:14:00', N'Ev', N'Kredi Karti', 6, N'Teslim Edildi'),
    (10, N'M20', N'P6', '2026-10-01T17:18:00', N'Magaza', N'Kredi Karti', 6, N'Teslim Edildi'),
    (11, N'M18', N'P4', '2026-10-01T17:44:00', N'Ev', N'Nakit', 1, N'Teslim Edildi'),
    (12, N'M13', N'P1', '2026-10-03T13:15:00', N'Ev', N'Kredi Karti', 12, N'Teslim Edildi'),
    (13, N'M03', N'P6', '2026-10-05T15:02:00', N'Magaza', N'Havale', 1, N'Teslim Edildi'),
    (14, N'M04', N'P1', '2026-10-06T10:37:00', N'Ev', N'Kredi Karti', 3, N'Teslim Edildi'),
    (15, N'M17', N'P4', '2026-10-08T14:21:00', N'Ev', N'Kredi Karti', 6, N'Iptal'),
    (16, N'M16', N'P6', '2026-10-09T11:25:00', N'Ev', N'Kredi Karti', 1, N'Teslim Edildi'),
    (17, N'M14', N'P4', '2026-10-09T14:12:00', N'Ev', N'Nakit', 1, N'Teslim Edildi'),
    (18, N'M11', N'P3', '2026-10-10T17:13:00', N'Ev', N'Nakit', 1, N'Teslim Edildi'),
    (19, N'M17', N'P3', '2026-10-10T19:39:00', N'Ev', N'Kredi Karti', 6, N'Teslim Edildi'),
    (20, N'M19', N'P2', '2026-10-12T15:39:00', N'Ev', N'Nakit', 1, N'Teslim Edildi'),
    (21, N'M11', N'P3', '2026-10-16T17:50:00', N'Ev', N'Nakit', 1, N'Teslim Edildi'),
    (22, N'M02', N'P2', '2026-10-17T10:43:00', N'Ev', N'Kredi Karti', 9, N'Teslim Edildi'),
    (23, N'M11', N'P1', '2026-10-17T12:53:00', N'Ev', N'Kredi Karti', 3, N'Teslim Edildi'),
    (24, N'M05', N'P3', '2026-10-18T15:05:00', N'Is', N'Havale', 1, N'Teslim Edildi'),
    (25, N'M12', N'P6', '2026-10-30T10:36:00', N'Ev', N'Kredi Karti', 1, N'Teslim Edildi'),
    (26, N'M15', N'P2', '2026-10-31T14:53:00', N'Ev', N'Kredi Karti', 1, N'Teslim Edildi'),
    (27, N'M12', N'P4', '2026-11-02T12:22:00', N'Ev', N'Nakit', 1, N'Iptal'),
    (28, N'M03', N'P2', '2026-11-03T13:57:00', N'Ev', N'Kredi Karti', 3, N'Teslim Edildi'),
    (29, N'M18', N'P6', '2026-11-05T11:00:00', N'Ev', N'Kredi Karti', 3, N'Teslim Edildi'),
    (30, N'M15', N'P2', '2026-11-05T17:13:00', N'Ev', N'Nakit', 1, N'Teslim Edildi'),
    (31, N'M10', N'P6', '2026-11-05T17:23:00', N'Magaza', N'Nakit', 1, N'Teslim Edildi'),
    (32, N'M01', N'P4', '2026-11-06T15:13:00', N'Ev', N'Kredi Karti', 1, N'Teslim Edildi'),
    (33, N'M06', N'P6', '2026-11-09T17:01:00', N'Ev', N'Kredi Karti', 1, N'Teslim Edildi'),
    (34, N'M06', N'P3', '2026-11-10T10:26:00', N'Ev', N'Kredi Karti', 1, N'Iptal'),
    (35, N'M05', N'P2', '2026-11-12T12:40:00', N'Is', N'Kredi Karti', 3, N'Teslim Edildi'),
    (36, N'M02', N'P3', '2026-11-12T16:30:00', N'Ev', N'Kredi Karti', 6, N'Teslim Edildi'),
    (37, N'M18', N'P6', '2026-11-13T13:25:00', N'Ev', N'Kredi Karti', 1, N'Teslim Edildi'),
    (38, N'M12', N'P6', '2026-11-13T15:16:00', N'Magaza', N'Kredi Karti', 12, N'Teslim Edildi'),
    (39, N'M20', N'P1', '2026-11-14T13:51:00', N'Magaza', N'Nakit', 1, N'Teslim Edildi'),
    (40, N'M11', N'P6', '2026-11-14T18:25:00', N'Ev', N'Kredi Karti', 3, N'Iptal'),
    (41, N'M19', N'P2', '2026-11-17T11:59:00', N'Ev', N'Kredi Karti', 3, N'Teslim Edildi'),
    (42, N'M13', N'P3', '2026-11-22T17:30:00', N'Is', N'Kredi Karti', 9, N'Teslim Edildi'),
    (43, N'M18', N'P2', '2026-11-30T13:13:00', N'Ev', N'Havale', 1, N'Teslim Edildi'),
    (44, N'M16', N'P3', '2026-12-03T16:36:00', N'Ev', N'Nakit', 1, N'Teslim Edildi'),
    (45, N'M05', N'P6', '2026-12-06T16:10:00', N'Is', N'Kredi Karti', 3, N'Teslim Edildi'),
    (46, N'M14', N'P3', '2026-12-07T18:28:00', N'Magaza', N'Nakit', 1, N'Iptal'),
    (47, N'M14', N'P6', '2026-12-08T10:24:00', N'Ev', N'Kredi Karti', 1, N'Kargoda'),
    (48, N'M06', N'P3', '2026-12-08T18:13:00', N'Ev', N'Havale', 1, N'Kargoda'),
    (49, N'M09', N'P6', '2026-12-09T13:04:00', N'Ev', N'Kredi Karti', 12, N'Kargoda'),
    (50, N'M13', N'P2', '2026-12-09T14:00:00', N'Ev', N'Havale', 1, N'Kargoda'),
    (51, N'M08', N'P2', '2026-12-11T14:50:00', N'Ev', N'Kredi Karti', 6, N'Kargoda'),
    (52, N'M04', N'P2', '2026-12-11T17:15:00', N'Ev', N'Nakit', 1, N'Kargoda'),
    (53, N'M02', N'P2', '2026-12-12T14:17:00', N'Is', N'Kredi Karti', 3, N'Kargoda'),
    (54, N'M21', N'P2', '2026-12-12T14:34:00', N'Ev', N'Nakit', 1, N'Kargoda'),
    (55, N'M07', N'P3', '2026-12-12T17:40:00', N'Ev', N'Kredi Karti', 12, N'Kargoda'),
    (56, N'M16', N'P3', '2026-12-14T13:04:00', N'Ev', N'Nakit', 1, N'Hazirlaniyor'),
    (57, N'M06', N'P3', '2026-12-15T11:12:00', N'Ev', N'Havale', 1, N'Hazirlaniyor'),
    (58, N'M10', N'P1', '2026-12-15T15:27:00', N'Ev', N'Kredi Karti', 6, N'Hazirlaniyor');

INSERT #SiparisKalem (Sira, UrunKod, Adet) VALUES
    (1, N'ts9', 1),
    (1, N'cable', 1),
    (2, N'tortex', 24),
    (2, N'slinky', 10),
    (2, N'exl110', 6),
    (3, N'umu2', 2),
    (4, N'yamp', 1),
    (4, N'tortex', 2),
    (5, N'yamtrbx', 1),
    (6, N'tele', 1),
    (6, N'exl110', 3),
    (6, N'tortex', 3),
    (6, N'strap', 1),
    (7, N'carboncopy', 1),
    (7, N'cable', 1),
    (8, N'blackfly', 1),
    (9, N'fendcd60', 1),
    (9, N'tortex', 2),
    (9, N'strap', 1),
    (10, N'crybaby', 1),
    (11, N'blackfly', 2),
    (12, N'gibsonlp', 1),
    (12, N'cable', 2),
    (12, N'exl110', 2),
    (13, N'yamf310', 1),
    (13, N'strap', 1),
    (14, N'at2020', 1),
    (15, N'yampsr', 1),
    (16, N'vic5a', 3),
    (17, N'epilp', 1),
    (17, N'exl110', 1),
    (18, N'epilp', 1),
    (18, N'tortex', 3),
    (18, N'strap', 1),
    (19, N'sm57', 2),
    (20, N'tortex', 3),
    (21, N'slinky', 1),
    (22, N'sqjazz', 1),
    (22, N'tortex', 3),
    (22, N'cable', 1),
    (23, N'korgb2', 1),
    (24, N'tortex', 30),
    (24, N'vic5a', 12),
    (24, N'pitchclip', 5),
    (25, N'strap', 2),
    (26, N'sm58', 1),
    (27, N'tortex', 3),
    (28, N'epilp', 1),
    (28, N'slinky', 1),
    (28, N'strap', 1),
    (28, N'cable', 1),
    (29, N'casct', 1),
    (30, N'ibgrx', 1),
    (30, N'pitchclip', 1),
    (31, N'ibgrx', 1),
    (31, N'slinky', 3),
    (31, N'tortex', 2),
    (32, N'tortex', 1),
    (33, N'yamc40', 1),
    (34, N'vic5a', 3),
    (35, N'slinky', 15),
    (35, N'exl110', 10),
    (35, N'strap', 6),
    (36, N'fendpbass', 1),
    (36, N'tortex', 2),
    (37, N'ds1', 1),
    (38, N'katana', 1),
    (39, N'pitchclip', 3),
    (40, N'orange', 1),
    (41, N'sm58', 1),
    (42, N'strat', 1),
    (42, N'katana', 1),
    (42, N'tu3', 1),
    (43, N'crybaby', 1),
    (44, N'fendfront', 1),
    (45, N'tortex', 24),
    (45, N'cable', 8),
    (45, N'meincajon', 2),
    (46, N'exl110', 1),
    (47, N'blackfly', 1),
    (48, N'slinky', 1),
    (49, N'taylgs', 1),
    (49, N'strap', 1),
    (50, N'scarlett', 1),
    (50, N'sm58', 2),
    (51, N'ds1', 1),
    (52, N'fendfront', 1),
    (53, N'yampsr', 1),
    (54, N'pitchclip', 1),
    (55, N'ibgrx', 1),
    (55, N'slinky', 2),
    (56, N'strap', 3),
    (57, N'umu2', 2),
    (58, N'tu3', 1);

DECLARE @Kalemler dbo.SiparisKalemTip;
DECLARE @sira INT, @sMusteriKod NVARCHAR(10), @sPersonelKod NVARCHAR(10), @sTarih DATETIME2(0),
        @sTeslim NVARCHAR(10), @sOdeme NVARCHAR(20), @sTaksit TINYINT, @sDurum NVARCHAR(20),
        @musteriID INT, @personelID INT, @adresID INT, @siparisID INT,
        @fSno INT, @fKod NVARCHAR(20), @fYeni DECIMAL(10,2), @fTarih DATETIME2(0),
        @stSno INT, @stKod NVARCHAR(20), @stAdet INT, @stTarih DATETIME2(0),
        @urunID INT, @urunAdi NVARCHAR(100), @urunAcik NVARCHAR(500), @hareketID INT;

DECLARE cSiparis CURSOR LOCAL STATIC READ_ONLY FOR
    SELECT Sira, MusteriKod, PersonelKod, Tarih, TeslimTipi, OdemeTuru, Taksit, Durum
    FROM #SiparisPlan ORDER BY Sira;
OPEN cSiparis;
FETCH NEXT FROM cSiparis INTO @sira, @sMusteriKod, @sPersonelKod, @sTarih, @sTeslim, @sOdeme, @sTaksit, @sDurum;
WHILE @@FETCH_STATUS = 0
BEGIN
    /* (a) Bu siparişten önce yapılmış fiyat değişimleri (Urun_Guncelle, trigger fiyat logunu yazar) */
    WHILE EXISTS (SELECT 1 FROM #FiyatPlan WHERE Islendi = 0 AND Tarih <= @sTarih)
    BEGIN
        SELECT TOP (1) @fSno = Sno, @fKod = UrunKod, @fYeni = YeniFiyat, @fTarih = Tarih
        FROM #FiyatPlan WHERE Islendi = 0 AND Tarih <= @sTarih ORDER BY Tarih, Sno;

        SELECT @urunID = UrunID FROM #UrunPlan WHERE Kod = @fKod;
        SELECT @urunAdi = UrunAdi, @katID = KategoriID, @markaID = MarkaID, @tedID = TedarikciID, @urunAcik = Aciklama
        FROM dbo.URUN WHERE UrunID = @urunID;

        EXEC dbo.Urun_Guncelle @UrunID = @urunID, @UrunAdi = @urunAdi, @KategoriID = @katID, @MarkaID = @markaID,
                               @TedarikciID = @tedID, @Fiyat = @fYeni, @Aciklama = @urunAcik;

        UPDATE l SET DegisimTarihi = @fTarih
        FROM dbo.URUNFIYATLOG AS l
        WHERE l.LogID = (SELECT MAX(LogID) FROM dbo.URUNFIYATLOG WHERE UrunID = @urunID);

        UPDATE #FiyatPlan SET Islendi = 1 WHERE Sno = @fSno;
    END;

    /* (b) Bu siparişten önce yapılmış stok girişleri (StokHareket_Ekle) */
    WHILE EXISTS (SELECT 1 FROM #StokPlan WHERE Islendi = 0 AND Tarih <= @sTarih)
    BEGIN
        SELECT TOP (1) @stSno = Sno, @stKod = UrunKod, @stAdet = Adet, @stTarih = Tarih
        FROM #StokPlan WHERE Islendi = 0 AND Tarih <= @sTarih ORDER BY Tarih, Sno;

        SELECT @urunID = UrunID FROM #UrunPlan WHERE Kod = @stKod;
        EXEC dbo.StokHareket_Ekle @UrunID = @urunID, @HareketTipi = N'Giris', @Adet = @stAdet,
                                  @SiparisID = NULL, @HareketID = @hareketID OUTPUT;
        UPDATE dbo.STOKHAREKET SET HareketTarihi = @stTarih WHERE HareketID = @hareketID;
        UPDATE #StokPlan SET Islendi = 1 WHERE Sno = @stSno;
    END;

    /* (c) Siparişin kendisi */
    SELECT @musteriID = MusteriID FROM #MusteriPlan WHERE Kod = @sMusteriKod;
    SELECT @personelID = PersonelID FROM #Personel WHERE Kod = @sPersonelKod;

    SET @adresID = NULL;
    IF @sTeslim = N'Ev'
    BEGIN
        SELECT @adresID = AdresID FROM #AdresPlan WHERE MusteriKod = @sMusteriKod AND Baslik = N'Ev';
    END
    ELSE IF @sTeslim = N'Is'
    BEGIN
        SELECT @adresID = AdresID FROM #AdresPlan WHERE MusteriKod = @sMusteriKod AND Baslik <> N'Ev';
    END;

    DELETE FROM @Kalemler;
    INSERT @Kalemler (UrunID, Adet)
    SELECT u.UrunID, k.Adet
    FROM #SiparisKalem AS k JOIN #UrunPlan AS u ON u.Kod = k.UrunKod
    WHERE k.Sira = @sira;

    EXEC dbo.Siparis_Olustur @MusteriID = @musteriID, @PersonelID = @personelID, @AdresID = @adresID,
                             @OdemeTuru = @sOdeme, @TaksitSayisi = @sTaksit, @Kalemler = @Kalemler,
                             @SiparisID = @siparisID OUTPUT;

    IF @sDurum = N'Iptal'
    BEGIN
        EXEC dbo.Siparis_Iptal @SiparisID = @siparisID;
    END
    ELSE IF @sDurum <> N'Hazirlaniyor'
    BEGIN
        EXEC dbo.Siparis_Guncelle @SiparisID = @siparisID, @PersonelID = @personelID,
                                  @AdresID = @adresID, @Durum = @sDurum;
    END;

    /* Tarihleri geriye dönük ayarla (sipariş, ödeme ve stok hareketleri) */
    UPDATE dbo.SIPARIS SET SiparisTarihi = @sTarih WHERE SiparisID = @siparisID;
    UPDATE dbo.ODEME   SET OdemeTarihi   = @sTarih WHERE SiparisID = @siparisID;
    UPDATE dbo.STOKHAREKET
       SET HareketTarihi = CASE WHEN HareketTipi = N'Giris' THEN DATEADD(DAY, 1, @sTarih) ELSE @sTarih END
     WHERE SiparisID = @siparisID;

    FETCH NEXT FROM cSiparis INTO @sira, @sMusteriKod, @sPersonelKod, @sTarih, @sTeslim, @sOdeme, @sTaksit, @sDurum;
END;
CLOSE cSiparis;
DEALLOCATE cSiparis;

DROP TABLE IF EXISTS #Personel, #MusteriPlan, #AdresPlan, #UrunPlan, #FiyatPlan, #StokPlan, #SiparisPlan, #SiparisKalem;

/* ---------------------------------------------------------------------
   KONTROL: kayıt sayıları ve stok tutarlılığı
   Beklenen: KATEGORI 9, MARKA 30, TEDARIKCI 5, PERSONEL 6, MUSTERI 25, ADRES 30,
             URUN 58, SIPARIS 58, SIPARISDETAY 94, ODEME 58, STOKHAREKET 163, URUNFIYATLOG 10
   --------------------------------------------------------------------- */
SELECT N'KATEGORI' AS Tablo, COUNT(*) AS Satir FROM dbo.KATEGORI
UNION ALL SELECT N'MARKA', COUNT(*) FROM dbo.MARKA
UNION ALL SELECT N'TEDARIKCI', COUNT(*) FROM dbo.TEDARIKCI
UNION ALL SELECT N'PERSONEL', COUNT(*) FROM dbo.PERSONEL
UNION ALL SELECT N'MUSTERI', COUNT(*) FROM dbo.MUSTERI
UNION ALL SELECT N'ADRES', COUNT(*) FROM dbo.ADRES
UNION ALL SELECT N'URUN', COUNT(*) FROM dbo.URUN
UNION ALL SELECT N'SIPARIS', COUNT(*) FROM dbo.SIPARIS
UNION ALL SELECT N'SIPARISDETAY', COUNT(*) FROM dbo.SIPARISDETAY
UNION ALL SELECT N'ODEME', COUNT(*) FROM dbo.ODEME
UNION ALL SELECT N'STOKHAREKET', COUNT(*) FROM dbo.STOKHAREKET
UNION ALL SELECT N'URUNFIYATLOG', COUNT(*) FROM dbo.URUNFIYATLOG;

/* Stok defteri ile URUN.StokAdedi uyuşmuyorsa satır döner. 0 satır dönmesi beklenir. */
SELECT u.UrunID, u.UrunAdi, u.StokAdedi, h.BeklenenStok
FROM dbo.URUN AS u
CROSS APPLY (SELECT ISNULL(SUM(CASE WHEN HareketTipi = N'Giris' THEN Adet ELSE -Adet END), 0) AS BeklenenStok
             FROM dbo.STOKHAREKET WHERE UrunID = u.UrunID) AS h
WHERE u.StokAdedi <> h.BeklenenStok;
GO
