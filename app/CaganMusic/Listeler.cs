using System.Data;

namespace CaganMusic
{
    /// <summary>
    /// Açılır listeler (ComboBox) için hazır tablolar. Veriler procedure'lerden gelir;
    /// her tabloda bir anahtar sütunu ve görünen metin sütunu ("Metin") bulunur.
    /// </summary>
    public static class Liste
    {
        /// <summary>Veritabanındaki sipariş durumunu ekranda Türkçe gösterir.</summary>
        public static string DurumMetni(string durum)
        {
            switch (durum)
            {
                case "Hazirlaniyor": return "Hazırlanıyor";
                case "Iptal": return "İptal";
                default: return durum;
            }
        }

        /// <summary>Veritabanındaki ödeme türünü ekranda Türkçe gösterir.</summary>
        public static string OdemeMetni(string tur)
        {
            return tur == "Kredi Karti" ? "Kredi Kartı" : tur;
        }

        /// <summary>Sipariş durumları. Anahtar sütunu "Deger" (veritabanındaki yazılış), tümü satırının değeri boştur.</summary>
        public static DataTable Durumlar(bool tumuSatiri)
        {
            DataTable t = new DataTable();
            t.Columns.Add("Deger", typeof(string));
            t.Columns.Add("Metin", typeof(string));
            if (tumuSatiri)
            {
                t.Rows.Add("", "Tüm durumlar");
            }
            foreach (string d in new string[] { "Hazirlaniyor", "Kargoda", "Teslim Edildi", "Iptal" })
            {
                t.Rows.Add(d, DurumMetni(d));
            }
            return t;
        }

        /// <summary>Ödeme türleri. Anahtar sütunu "Deger".</summary>
        public static DataTable OdemeTurleri()
        {
            DataTable t = new DataTable();
            t.Columns.Add("Deger", typeof(string));
            t.Columns.Add("Metin", typeof(string));
            foreach (string d in new string[] { "Nakit", "Kredi Karti", "Havale" })
            {
                t.Rows.Add(d, OdemeMetni(d));
            }
            return t;
        }

        /// <summary>Müşteriler (Musteri_Listele). Anahtar sütunu "MusteriID"; tümü satırının numarası -1'dir.</summary>
        public static DataTable Musteriler(bool tumuSatiri)
        {
            DataTable kaynak = Db.Tablo("dbo.Musteri_Listele");
            DataTable t = new DataTable();
            t.Columns.Add("MusteriID", typeof(int));
            t.Columns.Add("Metin", typeof(string));
            if (tumuSatiri)
            {
                t.Rows.Add(-1, "Tüm müşteriler");
            }
            foreach (DataRow r in kaynak.Rows)
            {
                t.Rows.Add(Convert.ToInt32(r["MusteriID"]),
                    Convert.ToString(r["Ad"]) + " " + Convert.ToString(r["Soyad"]));
            }
            return t;
        }

        /// <summary>Personel (Personel_Listele). Anahtar sütunu "PersonelID".</summary>
        public static DataTable Personeller()
        {
            DataTable kaynak = Db.Tablo("dbo.Personel_Listele");
            DataTable t = new DataTable();
            t.Columns.Add("PersonelID", typeof(int));
            t.Columns.Add("Metin", typeof(string));
            foreach (DataRow r in kaynak.Rows)
            {
                t.Rows.Add(Convert.ToInt32(r["PersonelID"]),
                    Convert.ToString(r["Ad"]) + " " + Convert.ToString(r["Soyad"]));
            }
            return t;
        }

        /// <summary>
        /// Bir müşterinin teslim adresleri (Adres_Listele). İlk satır her zaman "Mağazadan teslim"dir
        /// ve numarası 0'dır (siparişte adres boş kalır). musteriId 0 ya da küçükse sadece o satır gelir.
        /// </summary>
        public static DataTable Adresler(int musteriId)
        {
            DataTable t = new DataTable();
            t.Columns.Add("AdresID", typeof(int));
            t.Columns.Add("Metin", typeof(string));
            t.Rows.Add(0, "Mağazadan teslim");
            if (musteriId > 0)
            {
                DataTable kaynak = Db.Tablo("dbo.Adres_Listele", Db.P("@MusteriID", musteriId));
                foreach (DataRow r in kaynak.Rows)
                {
                    t.Rows.Add(Convert.ToInt32(r["AdresID"]),
                        Convert.ToString(r["Baslik"]) + " - " + Convert.ToString(r["Sehir"]) + " / " + Convert.ToString(r["Ilce"]));
                }
            }
            return t;
        }

        /// <summary>Ürünler (Urun_Listele): numara, görünen metin, ad, fiyat ve mevcut stok.</summary>
        public static DataTable Urunler()
        {
            DataTable kaynak = Db.Tablo("dbo.Urun_Listele");
            DataTable t = new DataTable();
            t.Columns.Add("UrunID", typeof(int));
            t.Columns.Add("Metin", typeof(string));
            t.Columns.Add("UrunAdi", typeof(string));
            t.Columns.Add("Fiyat", typeof(decimal));
            t.Columns.Add("Stok", typeof(int));
            foreach (DataRow r in kaynak.Rows)
            {
                string ad = Convert.ToString(r["UrunAdi"]);
                decimal fiyat = Convert.ToDecimal(r["Fiyat"]);
                int stok = Convert.ToInt32(r["StokAdedi"]);
                t.Rows.Add(Convert.ToInt32(r["UrunID"]),
                    ad + "  -  " + fiyat.ToString("N2") + " TL  (stok: " + stok + ")",
                    ad, fiyat, stok);
            }
            return t;
        }
    }
}
