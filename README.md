# 🎸 Çağan Music DB

Bir **müzik aletleri mağazasının** müşteri, ürün, sipariş, ödeme ve stok süreçlerini yöneten, MSSQL tabanlı ilişkisel veritabanı projesi. Veritabanındaki tüm işlemler **stored procedure**'lerle yapılır; stok ve fiyat takibi **trigger**'larla otomatik tutulur; veritabanını C# **Windows Forms** uygulaması üzerinden kullanabilirsiniz.

*Veri Tabanı Yönetim Sistemleri dersi dönem projesidir.*

| | |
|---|---|
| **12** tablo, hepsi birbirine bağlı | **65** stored procedure |
| **6** trigger | **15** index |
| **3** view, **13** özel sorgu | **18** adımlık otomatik test |

## İçindekiler

1. [Ders gereksinimleri ve karşılıkları](#ders-gereksinimleri-ve-karşılıkları)
2. [Uygulama ekran görüntüleri](#uygulama-ekran-görüntüleri)
3. [Veritabanı yapısı ve ilişki diyagramı](#veritabanı-yapısı-ve-ilişki-diyagramı)
4. [Tasarım kararları](#tasarım-kararları)
5. [Stored procedure'ler](#stored-procedureler)
6. [Trigger'lar](#triggerlar)
7. [Index'ler](#indexler)
8. [View'lar ve özel sorgular](#viewlar-ve-özel-sorgular)
9. [C# Windows Forms uygulaması](#c-windows-forms-uygulaması)
10. [Kurulum ve çalıştırma](#kurulum-ve-çalıştırma)
11. [Test](#test)
12. [Klasör yapısı](#klasör-yapısı)
13. [Bilinen sınırlar](#bilinen-sınırlar)

---

## Ders gereksinimleri ve karşılıkları

| Gereksinim | Projedeki karşılığı |
|---|---|
| En az 3 tablo | **12 tablo** (`sql/01_tablolar.sql`) |
| Tabloların hepsi birbiriyle ilişkili | Bütün tablolar yabancı anahtarlarla bağlı, bağımsız tablo yok ([ilişki diyagramı](#veritabanı-yapısı-ve-ilişki-diyagramı)) |
| İlişki diyagramı | `diagram/er-diyagrami.png` |
| Tüm CRUD işlemleri stored procedure ile | **65 procedure**; ekle, listele, getir, güncelle, sil ([liste](#stored-procedureler)) |
| Trigger ve index | **6 trigger** (`sql/06_triggers.sql`), **15 index** (`sql/07_indexler.sql`) |
| Özel sorgular (en pahalı ürün, en çok ürün alan müşteri) | `sql/08_ozel_sorgular.sql` ([sonuçlar](#viewlar-ve-özel-sorgular)) |
| Otomasyonun görsel programlama ile gösterilmesi | C# Windows Forms uygulaması (`app/`); formlar Visual Studio tasarım ekranında açılır |
| GitHub ve görsel README | Bu depo |

---

## Uygulama ekran görüntüleri

Uygulama, veritabanına yalnızca stored procedure çağırarak bağlanır. Aşağıdaki görüntüler örnek verilerle alınmıştır.

> **Not:** Görüntülerdeki "Cagan Music" yazısı uygulamanın önceki adıdır; güncel sürümde "Çağan Music" yazar. Fark yalnızca ekranda görünen addadır, uygulamanın ve veritabanının çalışmasını etkilemez. Veritabanı (`Cagan_Music`) ve proje (`CaganMusic`) adları bilerek Türkçe karaktersiz bırakılmıştır.

### Müşteriler
Arama, ekleme, güncelleme ve silme. Listeden bir müşteri seçilince form düzenleme moduna geçer ("Müşteri #1004 düzenleniyor"). Siparişi olan müşteri silinmeye çalışılırsa veritabanının uyarısı gösterilir.

![Müşteriler sekmesi](docs/ekran-goruntuleri/01-musteriler.png)

### Ürünler
Ada göre arama, kategoriye göre süzme. Stoğu biten ürün kırmızı, azalan ürün turuncu görünür. Stok bu ekrandan değiştirilmez; sadece sipariş ve stok hareketleriyle değişir.

![Ürünler sekmesi](docs/ekran-goruntuleri/02-urunler.png)

### Siparişler
Durum ve müşteriye göre süzme (durumlar renkli gösterilir); seçilen siparişin ürünleri, ödeme bilgisi, personel / durum / teslim adresi güncelleme, iptal (stoklar otomatik iade edilir) ve silme. Teslim edilmiş sipariş iptal edilemez, yalnızca iptal edilmiş sipariş silinebilir.

![Siparişler sekmesi](docs/ekran-goruntuleri/03-siparisler.png)

### Yeni sipariş (sepet)
Müşteri, personel, teslim adresi ve ödeme türü seçilir; ürünler sepete eklenir. "Siparişi Oluştur" tek bir procedure çağrısıyla sipariş, kalemler ve ödemeyi birlikte kaydeder. Stok yetmezse hiçbiri kaydedilmez.

![Yeni sipariş penceresi](docs/ekran-goruntuleri/04-yeni-siparis.png)

### Raporlar
Açılır listeden bir rapor seçilir: en pahalı ürün, en çok ürün alan müşteri, en çok harcama yapan müşteri, aylık ciro, kategori ve personel bazında satış, en çok satan ürünler, stoğu azalan ürünler, hiç sipariş vermemiş müşteriler, stok hareketleri ve fiyat değişim geçmişi. Rapora göre yıl, ürün sayısı, stok eşiği veya ürün seçilebilir. Her rapor tek bir procedure çağrısıdır (`Rapor_*`, `StokHareket_Listele`, `UrunFiyatLog_Listele`); toplamlar tablonun altındaki satırda gösterilir. Cirolar iptal edilmiş siparişleri hariç tutar.

![Raporlar sekmesi](docs/ekran-goruntuleri/05-raporlar.png)

---

## Veritabanı yapısı ve ilişki diyagramı

![İlişki diyagramı](diagram/er-diyagrami.png)

### Tablolar

| Tablo | Ne tutar | Öne çıkan kurallar |
|---|---|---|
| `KATEGORI` | Ürün kategorileri (Elektro Gitar, Klavye, Davul...) | Ad tekil (UNIQUE) |
| `MARKA` | Markalar ve ülkeleri | Ad tekil |
| `TEDARIKCI` | Ürünleri sağlayan firmalar | |
| `MUSTERI` | Müşteri bilgileri | E-posta tekil ve biçim kontrollü; kayıt tarihi otomatik |
| `PERSONEL` | Mağaza çalışanları ve görevleri | |
| `ADRES` | Müşterinin teslim adresleri | Bir müşterinin birden çok adresi olabilir |
| `URUN` | Satılan ürünler, fiyat ve stok | Fiyat ve stok negatif olamaz |
| `SIPARIS` | Sipariş başlığı: müşteri, personel, adres, durum | Durum: Hazirlaniyor, Kargoda, Teslim Edildi, Iptal. Adres boşsa mağazadan teslim |
| `SIPARISDETAY` | Siparişteki ürünler (kalemler) | `BirimFiyat` satış anındaki fiyatı saklar; aynı ürün siparişte tek satır |
| `ODEME` | Siparişin ödemesi | Tür: Nakit, Kredi Karti, Havale. Taksit 1–12 ve sadece kredi kartıyla |
| `STOKHAREKET` | Her stok giriş/çıkışı | Değiştirilemez günlük (denetim kaydı) |
| `URUNFIYATLOG` | Her fiyat değişikliğinin eski/yeni değeri | Trigger doldurur; değiştirilemez |

### İlişkiler

| Alt tablo | Üst tablo | Anlamı |
|---|---|---|
| `ADRES` | `MUSTERI` | Bir müşterinin birden çok adresi var |
| `URUN` | `KATEGORI`, `MARKA`, `TEDARIKCI` | Her ürünün bir kategorisi, markası ve tedarikçisi var |
| `SIPARIS` | `MUSTERI`, `PERSONEL`, `ADRES` | Siparişi kim verdi, kim aldı, nereye gidecek (adres isteğe bağlı) |
| `SIPARISDETAY` | `SIPARIS`, `URUN` | Siparişin kalemleri. Sipariş silinirse kalemleri de silinir (CASCADE) |
| `ODEME` | `SIPARIS` | Siparişin ödemesi |
| `STOKHAREKET` | `URUN`, `SIPARIS` | Stok hareketi hangi ürüne ve (varsa) hangi siparişe ait. Sipariş silinirse sipariş alanı boşalır, stok geçmişi kalır (SET NULL) |
| `URUNFIYATLOG` | `URUN` | Fiyat geçmişi |

---

## Tasarım kararları

1. **Stok bir defter gibi tutulur.** `URUN.StokAdedi` sadece `STOKHAREKET` tablosuna satır eklenince, tek bir trigger tarafından değişir. Sipariş kalemi eklenirse *Çıkış*, kalem silinirse veya sipariş iptal edilirse *Giriş* (iade) hareketi yazılır. Procedure'ler stoğa doğrudan dokunmaz, böylece stok iki kez düşmez ve her değişimin kaydı kalır. Stok negatife düşemez.
2. **Satış fiyatı sabitlenir.** Sipariş kaleminin birim fiyatı, ürünün o andaki fiyatından procedure içinde alınır (kullanıcıdan alınmaz). Ürün fiyatı sonradan değişse de eski siparişlerin tutarı değişmez. Fiyat her değiştiğinde eski ve yeni değer `URUNFIYATLOG`'a yazılır.
3. **Sipariş tek adımda oluşur.** `Siparis_Olustur`, sepeti `dbo.SiparisKalemTip` adlı tablo tipiyle alır. Sipariş, kalemler ve ödeme tek bir transaction içinde kaydedilir; stok yetmezse hiçbiri kaydedilmez.
4. **Hata mesajları standarttır.** Procedure'ler iş kuralı ihlallerinde `THROW` ile numaralı, Türkçe ve anlaşılır bir mesaj verir. Uygulama bu mesajları olduğu gibi kullanıcıya gösterir.
5. **Günlük tabloları değiştirilemez.** `STOKHAREKET` için sadece ekleme ve okuma, `URUNFIYATLOG` için sadece okuma procedure'i vardır (fiyat günlüğünü trigger yazar); güncelleme ve silme bilerek yoktur.
6. **İptal edilmiş sipariş geri açılmaz**, teslim edilmiş siparişin durumu değiştirilemez (iptal de edilemez), sadece iptal edilmiş sipariş silinebilir.

---

## Stored procedure'ler

Adlandırma: `Tablo_Islem` (örneğin `Urun_Ekle`, `Siparis_Listele`). Toplam **65 procedure**:

| Dosya | Adet | Kapsam |
|---|---|---|
| `sql/03_sp_musteri_urun.sql` | 10 | Müşteri ve Ürün: Ekle, Listele, Getir, Guncelle, Sil |
| `sql/04_sp_katalog.sql` | 25 | Kategori, Marka, Tedarikçi, Personel, Adres: Ekle, Listele, Getir, Guncelle, Sil |
| `sql/05_sp_siparis.sql` | 21 | Sipariş, sipariş kalemi, ödeme, stok hareketi, fiyat geçmişi (+ `Siparis_Olustur`, `Siparis_Iptal`) |
| `sql/08_ozel_sorgular.sql` | 9 | `Rapor_*`: en pahalı ürün, en çok alan/harcayan müşteri, aylık ciro, kategori satışı, en çok satanlar, personel satışı, düşük stok, sipariş vermeyen müşteriler |

### Hata kodları

| Kod | Anlamı | Örnek |
|---|---|---|
| 50001 | Geçersiz veya boş girdi | Boş ad, hatalı e-posta, taksit sayısı 12'den büyük |
| 50002 | Kayıt bulunamadı | Olmayan müşteri numarası |
| 50003 | Aynı kayıt zaten var | Aynı e-posta ile ikinci müşteri |
| 50004 | İlişkili kayıt olduğu için silinemez | Siparişi olan müşteri, satılmış ürün |
| 50005 | İş kuralı ihlali | Yetersiz stok, iptal edilmiş siparişi değiştirme |

### Kullanım örneği

```sql
-- Sepetle sipariş oluşturma (stok otomatik düşer)
DECLARE @kalemler dbo.SiparisKalemTip, @sip INT;
INSERT @kalemler (UrunID, Adet)
VALUES ((SELECT UrunID FROM dbo.URUN WHERE UrunAdi = N'Boss DS-1 Distortion'), 1);

EXEC dbo.Siparis_Olustur @MusteriID = 1, @PersonelID = 2, @OdemeTuru = N'Kredi Karti',
                         @TaksitSayisi = 3, @Kalemler = @kalemler, @SiparisID = @sip OUTPUT;

EXEC dbo.Siparis_Getir @SiparisID = @sip;
```

> Not: Örnek veride müşteri ve personel numaraları `1`'den başlamayabilir. Gerçek numaraları `EXEC dbo.Musteri_Listele;` ve `EXEC dbo.Personel_Listele;` ile görebilirsiniz.

---

## Trigger'lar

| Trigger | Tablo | Ne yapar |
|---|---|---|
| `TR_STOKHAREKET_StokGuncelle` | `STOKHAREKET` | Hareket eklenince `URUN.StokAdedi`'ni günceller; stok negatife düşerse işlemi reddeder |
| `TR_SIPARISDETAY_Ekle` | `SIPARISDETAY` | Kalem eklenince stoktan düşer (*Çıkış* hareketi yazar) |
| `TR_SIPARISDETAY_Guncelle` | `SIPARISDETAY` | Adet değişince farkı stoğa yansıtır |
| `TR_SIPARISDETAY_Sil` | `SIPARISDETAY` | Kalem silinince stoğu iade eder (*Giriş* hareketi yazar) |
| `TR_SIPARIS_Durum` | `SIPARIS` | Sipariş iptal edilince tüm kalemlerin stoğunu iade eder; iptal edilmiş siparişin yeniden açılmasını engeller |
| `TR_URUN_FiyatLog` | `URUN` | Fiyat değişince eski ve yeni fiyatı `URUNFIYATLOG`'a yazar |

---

## Index'ler

Birincil anahtar ve UNIQUE kısıtları zaten otomatik index oluşturur. Yabancı anahtar sütunları otomatik indekslenmez; bu yüzden JOIN, filtreleme ve sıralama yapılan sütunlara **15 index** eklendi (`sql/07_indexler.sql`):

| Tablo | Index'ler | Amaç |
|---|---|---|
| `URUN` | `IX_URUN_KategoriID`, `IX_URUN_MarkaID`, `IX_URUN_TedarikciID`, `IX_URUN_Fiyat` | Kategori/marka/tedarikçiye göre listeleme; fiyata göre sıralama ("en pahalı ürün") |
| `MUSTERI` | `IX_MUSTERI_SoyadAd` | Müşteri arama ve soyada göre sıralama |
| `ADRES` | `IX_ADRES_MusteriID` | Müşterinin adreslerini bulma |
| `SIPARIS` | `IX_SIPARIS_MusteriID`, `IX_SIPARIS_PersonelID`, `IX_SIPARIS_AdresID`, `IX_SIPARIS_SiparisTarihi` | Müşteri/personel bazlı sipariş listesi; tarih aralığı ve aylık ciro |
| `SIPARISDETAY` | `IX_SIPARISDETAY_UrunID` | Ürün bazlı toplamlar ("en çok satan ürün") |
| `ODEME` | `IX_ODEME_SiparisID` | Siparişin ödemesini bulma |
| `STOKHAREKET` | `IX_STOKHAREKET_UrunID`, `IX_STOKHAREKET_SiparisID` | Ürünün stok geçmişi |
| `URUNFIYATLOG` | `IX_URUNFIYATLOG_UrunID` | Ürünün fiyat geçmişi |

![Index listesi](docs/ekran-goruntuleri/sql-05-index-listesi.png)

### Index'in etkisi (öncesi / sonrası)

Örnek veride yalnızca 94 sipariş kalemi olduğu için index farkı orada ölçülemeyecek kadar küçüktür. Bu yüzden `sql/09_index_olcum.sql`, geçici bir deneme tablosuna **200.000 sipariş kalemi** yazar ve aynı iki sorguyu önce index yokken, sonra index varken çalıştırır. Gerçek tablolara dokunmaz, iş bitince deneme tablosunu siler.

| Sorgu | Index yok (okunan sayfa) | Index var (okunan sayfa) | Süre (yaklaşık) |
|---|---|---|---|
| A: Tek siparişin kalemleri (`WHERE SiparisID = 12345`) | 845 | **4** | 25 ms → 0 ms |
| B: Bir ürünün toplam adedi ve cirosu (`WHERE UrunID = ...`) | 845 | **15** | 28 ms → 8 ms |

Index yokken iki sorgu da tabloyu baştan sona tarar (845 sayfa); index varken doğrudan ilgili satırlara gider. Sayfa sayısı (*logical reads*) her çalıştırmada aynı çıkar; süreler makineye ve ana göre değişebilir.

![Index öncesi ve sonrası ölçüm](docs/ekran-goruntuleri/sql-06-index-olcum.png)

---

## View'lar ve özel sorgular

`sql/08_ozel_sorgular.sql` içinde 3 view ve 13 özel sorgu vardır:

| View | Ne gösterir |
|---|---|
| `vw_SiparisOzet` | Sipariş başına müşteri, personel, kalem sayısı, toplam adet ve tutar |
| `vw_UrunSatis` | Ürün başına satılan adet ve ciro (iptaller hariç) |
| `vw_MusteriHarcama` | Müşteri başına sipariş sayısı, adet ve toplam harcama (iptaller hariç) |

### En pahalı ürün

```sql
SELECT TOP (1) WITH TIES
       u.UrunID, u.UrunAdi, k.KategoriAdi, mk.MarkaAdi, u.Fiyat
FROM dbo.URUN AS u
JOIN dbo.KATEGORI AS k  ON k.KategoriID = u.KategoriID
JOIN dbo.MARKA    AS mk ON mk.MarkaID   = u.MarkaID
ORDER BY u.Fiyat DESC;
```

Sonuç: **Gibson Les Paul Standard 60s** (Elektro Gitar, Gibson), 215.000 TL.

![En pahalı ürün](docs/ekran-goruntuleri/sql-01-en-pahali-urun.png)

### En çok ürün satın alan müşteri

```sql
SELECT TOP (1) WITH TIES
       MusteriID, Musteri, Email, SiparisSayisi, ToplamAdet, ToplamHarcama
FROM dbo.vw_MusteriHarcama
WHERE ToplamAdet > 0
ORDER BY ToplamAdet DESC;
```

Sonuç: **Ali Çelik**, 4 siparişte toplam 152 adet ürün (103.850 TL). Çok sayıda ucuz ürün (pena, tel, çubuk) aldığı için adet sıralamasında birinci.

![En çok ürün alan müşteri](docs/ekran-goruntuleri/sql-02-en-cok-urun-alan-musteri.png)

### En çok harcama yapan müşteri

```sql
SELECT TOP (1) WITH TIES
       MusteriID, Musteri, Email, SiparisSayisi, ToplamAdet, ToplamHarcama
FROM dbo.vw_MusteriHarcama
WHERE ToplamHarcama > 0
ORDER BY ToplamHarcama DESC;
```

Sonuç: **Kerem Yıldırım**, 3 siparişte 320.500 TL. Fark kasıtlıdır: en çok ürün alan müşteri ile en çok harcayan müşteri farklı kişilerdir.

![En çok harcama yapan müşteri](docs/ekran-goruntuleri/sql-03-en-cok-harcayan-musteri.png)

### Diğer sorgular

Aylık ciro, kategori bazında satış, en çok satan 5 ürün, hiç sipariş vermemiş müşteriler, stoğu azalan ürünler, personel bazında satış, ortalama sipariş tutarı, her müşterinin son siparişi, marka bazında ürün sayısı ve ortalama fiyat, tedarikçi bazında stok değeri. Hepsi `sql/08_ozel_sorgular.sql` dosyasındadır. İlk altısı ayrıca `Rapor_*` procedure'ü olarak da bulunur ve uygulamanın Raporlar sekmesinden çalıştırılabilir. Tüm cirolar **iptal edilmiş siparişleri hariç tutar**.

---

## C# Windows Forms uygulaması

`app/` klasöründeki uygulama, veritabanının görsel arayüzüdür.

- **Teknoloji:** C# Windows Forms, .NET 10 (`net10.0-windows`), `Microsoft.Data.SqlClient`.
- **SQL yazmaz:** Uygulamadaki tüm veritabanı işlemleri `CommandType.StoredProcedure` ile procedure çağırarak yapılır. İş kuralları (stok, iptal, taksit vb.) veritabanında olduğu için arayüz bunları atlayamaz.
- **Hata mesajları:** Procedure'lerin `THROW` ile verdiği Türkçe mesajlar (50001–50005) kullanıcıya uyarı olarak gösterilir.
- **Yapı:** Tek ana pencere ve sekmeler. Her sekme kendi `UserControl` paneli (`MusteriPanel`, `UrunPanel`, `SiparisPanel`, `RaporPanel`); yeni sipariş penceresi ayrı bir form (`YeniSiparisForm`). Ortak kod: `Db.cs` (bağlantı ve procedure çağırma), `Yardimci.cs` (mesaj kutuları, tablo görünümü), `Listeler.cs` (açılır listeler).
- **Raporlar sekmesi:** Salt okunur. Açılır listeden bir rapor seçilir: 9 `Rapor_*` procedure'i, stok hareketleri ve fiyat değişim geçmişi. Rapora göre yıl, ürün sayısı, stok eşiği veya ürün seçilebilir; sonuç tabloda, toplamlar altta bir özet satırında görünür. Böylece dersin istediği iki özel sorgu (en pahalı ürün, en çok ürün alan müşteri) uygulamadan da çalıştırılabilir.
- **Görsel programlama:** Tüm formlar Visual Studio'nun tasarım ekranında (Design görünümü) açılır ve sürükle-bırak ile düzenlenebilir.
- **Bağlantı:** Windows kimlik doğrulaması kullanılır; bağlantı cümlesinde şifre yoktur.

---

## Kurulum ve çalıştırma

### Gereksinimler

- Microsoft SQL Server ve SQL Server Management Studio (SSMS). Geliştirme ve testler SQL Server 2025 (17.0 RTM) üzerinde yapıldı; `CREATE OR ALTER` kullanıldığı için en az SQL Server 2016 SP1 gerekir.
- Uygulama için Windows, .NET 10 SDK ve **Visual Studio 2026** (18.0 veya üstü, ".NET masaüstü geliştirme" iş yükü). Visual Studio 2022, `net10.0` hedefini resmî olarak desteklemez.

### 1) Veritabanını kurma

SSMS'te `sql/` klasöründeki dosyaları **şu sırayla** açıp çalıştırın (her biri için `Ctrl+A`, ardından `F5`):

| Sıra | Dosya | Ne yapar |
|---|---|---|
| 1 | `01_tablolar.sql` | `Cagan_Music` veritabanını ve 12 tabloyu kurar. **Tabloları silip baştan oluşturur.** |
| 2 | `03_sp_musteri_urun.sql` | Müşteri ve ürün procedure'leri |
| 3 | `04_sp_katalog.sql` | Katalog procedure'leri |
| 4 | `05_sp_siparis.sql` | Sipariş, ödeme ve stok procedure'leri, tablo tipi |
| 5 | `06_triggers.sql` | Trigger'lar |
| 6 | `07_indexler.sql` | Index'ler |
| 7 | `02_ornek_veri.sql` | Örnek veriler (gerçek marka ve modellerle; fiyat ve stoklar örnektir). Procedure'ler üzerinden girilir, bu yüzden `03`–`06` numaralı dosyalar çalıştırılmış olmalıdır |
| 8 | `08_ozel_sorgular.sql` | View'lar, özel sorgular ve rapor procedure'leri |
| 9 | `99_test_senaryosu.sql` | İsteğe bağlı: otomatik test |
| 10 | `09_index_olcum.sql` | İsteğe bağlı: index'in etkisini ölçer (geçici tablo kurar ve siler) |

### 2) Uygulamayı çalıştırma

1. `app/CaganMusic.sln` dosyasını Visual Studio'da açın.
2. SQL Server'ınız `localhost` (varsayılan örnek) değilse `app/CaganMusic/Db.cs` içindeki bağlantı cümlesindeki `Server=` değerini değiştirin (örneğin `localhost\SQLEXPRESS`).
3. `F5` ile çalıştırın. Pencerenin altında "Bağlı: ..." yazısını görmelisiniz.

---

## Test

`sql/99_test_senaryosu.sql`, kendi test kayıtlarını oluşturup sonunda temizleyen 18 adımlık otomatik bir testtir. Şunları doğrular: stok düşme ve iade, fiyat günlüğü, eski siparişin fiyatının korunması, yetersiz stok reddi, iptal edilmiş siparişin yeniden açılamaması, 50003/50004/50005 hata kodları, silme sonrası stok geçmişinin korunması. Mevcut verilerinize dokunmaz (yalnızca adı `TEST` ile başlayan kayıtları kullanır).

![Test sonucu](docs/ekran-goruntuleri/sql-04-test-sonucu.png)

---

## Klasör yapısı

```
cagan-music-db/
├── sql/        SQL betikleri (tablolar, örnek veri, procedure'ler, trigger'lar, index'ler, sorgular, test)
├── diagram/    İlişki diyagramı
├── app/        C# Windows Forms uygulaması
├── docs/       README görselleri (ekran görüntüleri)
└── README.md
```

---

## Bilinen sınırlar

- `ODEME.Tutar` sipariş oluşturulurken hesaplanır. Sonradan kalem eklenir veya silinirse ödeme tutarı otomatik güncellenmez; raporlar tutarı kalemlerden hesaplar.
- Örnek veri, gerçek marka ve modellerle hazırlanmıştır; fiyatlar, stoklar, siparişler, müşteriler, personel ve tedarikçiler kurgusaldır.
- Uygulama 65 procedure'ün 33'ünü kullanır. Kategori, marka, tedarikçi, personel ve adres kayıtlarını ekleme/düzenleme, var olan siparişin kalemlerini ve ödemesini değiştirme ve elle stok girişi için ekran yoktur; bu işlemler ilgili procedure'lerle (örneğin `Adres_Ekle`, `StokHareket_Ekle`) SSMS'ten yapılır.
- Uygulama tek kullanıcılı bir masaüstü programıdır; oturum açma ve yetkilendirme yoktur.
- `01_tablolar.sql` yeniden çalıştırılırsa tüm veriler silinir; SSMS'te çizilmiş ilişki diyagramı da bozulacağı için yeniden çizilmesi gerekir.
