# 🎸 Cagan Music DB

Müzik aletleri mağazası için tasarlanmış, MSSQL tabanlı sipariş ve stok yönetimi veritabanı projesi.

## Proje hakkında

Bu proje, **Veri Tabanı Yönetim Sistemleri** dersi kapsamında hazırlanmaktadır. Bir müzik aletleri mağazasının müşteri, ürün, sipariş, ödeme ve stok süreçlerini yöneten ilişkisel bir veritabanı kurulur. Veritabanı üzerindeki tüm işlemler stored procedure'lerle yapılır ve sonuçlar görsel bir arayüzle gösterilir.

## Teknolojiler

- Microsoft SQL Server (MSSQL)
- SQL Server Management Studio (SSMS)
- Görsel arayüz için C# Windows Forms
- Git ve GitHub

## Veritabanı yapısı

> İlişki diyagramı ve tablo açıklamaları ilerleyen aşamalarda eklenecektir.

Planlanan tablolar: Kategori, Marka, Tedarikci, Musteri, Adres, Personel, Urun, Siparis, SiparisDetay, Odeme, StokHareket.

## Klasör yapısı

```
cagan-music-db/
├── sql/        SQL script'leri (tablolar, veriler, procedure'ler, trigger'lar)
├── diagram/    Veritabanı ilişki diyagramı
├── app/        Görsel arayüz projesi
├── docs/       README için ekran görüntüleri
└── README.md
```

## İlerleme

- [x] 1. Repo iskeleti ve README taslağı
- [ ] 2. Tabloların oluşturulması
- [ ] 3. İlişki diyagramı
- [ ] 4. Örnek veriler
- [ ] 5. Müşteri ve ürün CRUD procedure'ları
- [ ] 6. Sipariş ve ödeme CRUD procedure'ları
- [ ] 7. Trigger'lar
- [ ] 8. Index'ler
- [ ] 9. Özel sorgular ve view'lar
- [ ] 10. Görsel arayüz