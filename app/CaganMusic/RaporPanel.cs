using System.Data;
using System.Drawing;
using System.Globalization;
using System.Windows.Forms;
using Microsoft.Data.SqlClient;

namespace CaganMusic
{
    /// <summary>
    /// Raporlar sekmesi (salt okunur). Açılır listeden bir rapor seçilir, sonuç tabloda görünür.
    /// Kullandığı procedure'ler: Rapor_EnPahaliUrun, Rapor_EnCokUrunAlanMusteri,
    /// Rapor_EnCokHarcayanMusteri, Rapor_AylikCiro, Rapor_KategoriSatis, Rapor_EnCokSatanUrunler,
    /// Rapor_PersonelSatis, Rapor_DusukStok, Rapor_SiparisVermeyenMusteriler,
    /// ayrıca StokHareket_Listele ve UrunFiyatLog_Listele. Arayüzde SQL yazılmaz.
    /// </summary>
    public partial class RaporPanel : UserControl
    {
        // Raporun hangi parametreyi istediği.
        private enum ParamTuru { Yok, Yil, Adet, Esik, Urun }

        // Açılır listedeki bir rapor: görünen ad, procedure, açıklama ve parametre türü.
        private class RaporTanim
        {
            public string Ad { get; set; }
            public string Prosedur { get; set; }
            public string Aciklama { get; set; }
            public ParamTuru Param { get; set; }
        }

        private static readonly CultureInfo Tr = new CultureInfo("tr-TR");

        private List<RaporTanim> _raporlar = new List<RaporTanim>();
        private RaporTanim _aktif = null;
        private readonly Font _kalin;

        public RaporPanel()
        {
            InitializeComponent();
            Stil.Grid(dgvRapor);
            _kalin = new Font(dgvRapor.Font, FontStyle.Bold);
        }

        private void RaporPanel_Load(object sender, EventArgs e)
        {
            if (DesignMode)
            {
                return;
            }
            BeginInvoke(new Action(Baslat));
        }

        private void Ekle(string ad, string prosedur, ParamTuru param, string aciklama)
        {
            RaporTanim r = new RaporTanim();
            r.Ad = ad;
            r.Prosedur = prosedur;
            r.Param = param;
            r.Aciklama = aciklama;
            _raporlar.Add(r);
        }

        // Rapor listesini ve ürün listesini doldurur, ilk raporu gösterir.
        private void Baslat()
        {
            try
            {
                _raporlar.Clear();
                Ekle("En pahalı ürün", "dbo.Rapor_EnPahaliUrun", ParamTuru.Yok,
                    "Fiyatı en yüksek ürün. Aynı fiyatta birden çok ürün varsa hepsi listelenir.");
                Ekle("En çok ürün alan müşteri", "dbo.Rapor_EnCokUrunAlanMusteri", ParamTuru.Yok,
                    "Toplam adet olarak en çok ürün satın alan müşteri. İptal edilen siparişler sayılmaz.");
                Ekle("En çok harcama yapan müşteri", "dbo.Rapor_EnCokHarcayanMusteri", ParamTuru.Yok,
                    "Toplam tutar olarak en çok harcayan müşteri. İptal edilen siparişler sayılmaz.");
                Ekle("Aylık ciro", "dbo.Rapor_AylikCiro", ParamTuru.Yil,
                    "Ay ay sipariş sayısı ve ciro. İptal edilen siparişler hariçtir. Yıl 0 yapılırsa tüm yıllar gelir.");
                Ekle("Kategori bazında satış", "dbo.Rapor_KategoriSatis", ParamTuru.Yok,
                    "Kategori başına satılan adet ve ciro (iptaller hariç). Cirosu en yüksek kategori üstte.");
                Ekle("En çok satan ürünler", "dbo.Rapor_EnCokSatanUrunler", ParamTuru.Adet,
                    "Satılan adedi en yüksek ürünler. Kaç ürün gösterileceğini aşağıdan seçebilirsiniz.");
                Ekle("Personel bazında satış", "dbo.Rapor_PersonelSatis", ParamTuru.Yok,
                    "Her personelin aldığı sipariş sayısı ve ciro (iptaller hariç).");
                Ekle("Stoğu azalan ürünler", "dbo.Rapor_DusukStok", ParamTuru.Esik,
                    "Stoğu seçilen eşikte ya da altında olan ürünler. Stoğu biten kırmızı, diğerleri turuncu görünür.");
                Ekle("Hiç sipariş vermemiş müşteriler", "dbo.Rapor_SiparisVermeyenMusteriler", ParamTuru.Yok,
                    "Kayıtlı olup henüz hiç sipariş vermemiş müşteriler.");
                Ekle("Stok hareketleri", "dbo.StokHareket_Listele", ParamTuru.Urun,
                    "Her stok girişi ve çıkışı (stok defteri). Ürün seçerseniz sadece onun hareketleri gelir. Stok yalnızca bu hareketlerle değişir.");
                Ekle("Fiyat değişim geçmişi", "dbo.UrunFiyatLog_Listele", ParamTuru.Urun,
                    "Ürün fiyatı her değiştiğinde trigger'ın yazdığı kayıtlar. Zam kırmızı, indirim yeşil görünür.");

                cmbRapor.DisplayMember = "Ad";
                cmbRapor.DataSource = _raporlar;

                DataTable urunler = new DataTable();
                urunler.Columns.Add("UrunID", typeof(int));
                urunler.Columns.Add("Metin", typeof(string));
                urunler.Rows.Add(-1, "Tüm ürünler");
                foreach (DataRow r in Liste.Urunler().Rows)
                {
                    urunler.Rows.Add(Convert.ToInt32(r["UrunID"]), Convert.ToString(r["UrunAdi"]));
                }
                cmbUrun.DisplayMember = "Metin";
                cmbUrun.ValueMember = "UrunID";
                cmbUrun.DataSource = urunler;
            }
            catch (Exception ex)
            {
                Mesaj.Hata(ex);
                return;
            }

            RaporSecildi();
        }

        // ---------- Rapor seçimi ----------

        // Seçilen raporun parametre kutularını gösterir, açıklamayı yazar ve raporu çalıştırır.
        private void RaporSecildi()
        {
            _aktif = cmbRapor.SelectedItem as RaporTanim;
            if (_aktif == null)
            {
                return;
            }

            bool yil = _aktif.Param == ParamTuru.Yil;
            bool deger = _aktif.Param == ParamTuru.Adet || _aktif.Param == ParamTuru.Esik;
            bool urun = _aktif.Param == ParamTuru.Urun;

            lblYil.Visible = yil;
            nudYil.Visible = yil;
            lblDeger.Visible = deger;
            nudDeger.Visible = deger;
            lblUrun.Visible = urun;
            cmbUrun.Visible = urun;

            if (_aktif.Param == ParamTuru.Adet)
            {
                lblDeger.Text = "Ürün sayısı:";
                nudDeger.Value = 5;
            }
            else if (_aktif.Param == ParamTuru.Esik)
            {
                lblDeger.Text = "Stok eşiği:";
                nudDeger.Value = 5;
            }

            lblAciklama.Text = _aktif.Aciklama;
            Goster();
        }

        private void cmbRapor_SelectionChangeCommitted(object sender, EventArgs e)
        {
            RaporSecildi();
        }

        private void cmbUrun_SelectionChangeCommitted(object sender, EventArgs e)
        {
            Goster();
        }

        private void btnGoster_Click(object sender, EventArgs e)
        {
            Goster();
        }

        // ---------- Raporu çalıştırma ----------

        private SqlParameter[] Parametreler(RaporTanim r)
        {
            switch (r.Param)
            {
                case ParamTuru.Yil:
                    int yil = Convert.ToInt32(nudYil.Value);
                    return new SqlParameter[] { Db.P("@Yil", yil > 0 ? (object)yil : null) };
                case ParamTuru.Adet:
                    int adet = Math.Max(1, Convert.ToInt32(nudDeger.Value));
                    return new SqlParameter[] { Db.P("@Adet", adet) };
                case ParamTuru.Esik:
                    return new SqlParameter[] { Db.P("@Esik", Convert.ToInt32(nudDeger.Value)) };
                case ParamTuru.Urun:
                    int urunId = cmbUrun.SelectedValue == null ? -1 : Convert.ToInt32(cmbUrun.SelectedValue);
                    return new SqlParameter[] { Db.P("@UrunID", urunId > 0 ? (object)urunId : null) };
                default:
                    return new SqlParameter[0];
            }
        }

        private void Goster()
        {
            if (_aktif == null)
            {
                return;
            }

            try
            {
                DataTable tablo = Db.Tablo(_aktif.Prosedur, Parametreler(_aktif));

                // Aylık ciroda "Eylül 2026" gibi okunaklı bir dönem sütunu eklenir.
                if (_aktif.Prosedur == "dbo.Rapor_AylikCiro")
                {
                    tablo.Columns.Add("Donem", typeof(string));
                    foreach (DataRow r in tablo.Rows)
                    {
                        r["Donem"] = Tr.DateTimeFormat.GetMonthName(Convert.ToInt32(r["Ay"])) + " " + Convert.ToString(r["Yil"]);
                    }
                }

                dgvRapor.DataSource = tablo;
                dgvRapor.CurrentCell = null;
                dgvRapor.ClearSelection();
                Bicimle(_aktif.Prosedur);

                lblSayi.Text = tablo.Rows.Count + " satır";
                lblOzet.Text = Ozet(_aktif.Prosedur, tablo);
            }
            catch (Exception ex)
            {
                Mesaj.Hata(ex);
            }
        }

        // ---------- Görünüm ----------

        // Seçili raporun sütunlarını Türkçeleştirir, para ve tarih biçimlerini verir.
        private void Bicimle(string prosedur)
        {
            DataGridView g = dgvRapor;
            switch (prosedur)
            {
                case "dbo.Rapor_EnPahaliUrun":
                    Stil.Sutun(g, "UrunID", "No", null);
                    Stil.Sutun(g, "UrunAdi", "Ürün", null);
                    Stil.Sutun(g, "KategoriAdi", "Kategori", null);
                    Stil.Sutun(g, "MarkaAdi", "Marka", null);
                    Stil.Sutun(g, "Fiyat", "Fiyat (TL)", "N2");
                    Stil.Agirlik(g, "UrunID", 30);
                    Stil.Agirlik(g, "UrunAdi", 160);
                    Stil.SagaYasla(g, "Fiyat");
                    break;

                case "dbo.Rapor_EnCokUrunAlanMusteri":
                case "dbo.Rapor_EnCokHarcayanMusteri":
                    Stil.Sutun(g, "MusteriID", "No", null);
                    Stil.Sutun(g, "Musteri", "Müşteri", null);
                    Stil.Sutun(g, "Email", "E-posta", null);
                    Stil.Sutun(g, "SiparisSayisi", "Sipariş sayısı", null);
                    Stil.Sutun(g, "ToplamAdet", "Toplam adet", null);
                    Stil.Sutun(g, "ToplamHarcama", "Toplam harcama (TL)", "N2");
                    Stil.Agirlik(g, "MusteriID", 30);
                    Stil.Agirlik(g, "Email", 130);
                    Stil.SagaYasla(g, "SiparisSayisi");
                    Stil.SagaYasla(g, "ToplamAdet");
                    Stil.SagaYasla(g, "ToplamHarcama");
                    break;

                case "dbo.Rapor_AylikCiro":
                    Stil.Gizle(g, "Yil", "Ay");
                    Stil.Sutun(g, "Donem", "Dönem", null);
                    Stil.Sutun(g, "SiparisSayisi", "Sipariş sayısı", null);
                    Stil.Sutun(g, "Ciro", "Ciro (TL)", "N2");
                    if (g.Columns.Contains("Donem"))
                    {
                        g.Columns["Donem"].DisplayIndex = 0;
                    }
                    Stil.SagaYasla(g, "SiparisSayisi");
                    Stil.SagaYasla(g, "Ciro");
                    break;

                case "dbo.Rapor_KategoriSatis":
                    Stil.Sutun(g, "KategoriAdi", "Kategori", null);
                    Stil.Sutun(g, "SatilanAdet", "Satılan adet", null);
                    Stil.Sutun(g, "Ciro", "Ciro (TL)", "N2");
                    Stil.Agirlik(g, "KategoriAdi", 150);
                    Stil.SagaYasla(g, "SatilanAdet");
                    Stil.SagaYasla(g, "Ciro");
                    break;

                case "dbo.Rapor_EnCokSatanUrunler":
                    Stil.Sutun(g, "UrunID", "No", null);
                    Stil.Sutun(g, "UrunAdi", "Ürün", null);
                    Stil.Sutun(g, "KategoriAdi", "Kategori", null);
                    Stil.Sutun(g, "SatilanAdet", "Satılan adet", null);
                    Stil.Sutun(g, "Ciro", "Ciro (TL)", "N2");
                    Stil.Agirlik(g, "UrunID", 30);
                    Stil.Agirlik(g, "UrunAdi", 170);
                    Stil.SagaYasla(g, "SatilanAdet");
                    Stil.SagaYasla(g, "Ciro");
                    break;

                case "dbo.Rapor_PersonelSatis":
                    Stil.Sutun(g, "PersonelID", "No", null);
                    Stil.Sutun(g, "Personel", "Personel", null);
                    Stil.Sutun(g, "Gorev", "Görev", null);
                    Stil.Sutun(g, "SiparisSayisi", "Sipariş sayısı", null);
                    Stil.Sutun(g, "Ciro", "Ciro (TL)", "N2");
                    Stil.Agirlik(g, "PersonelID", 30);
                    Stil.SagaYasla(g, "SiparisSayisi");
                    Stil.SagaYasla(g, "Ciro");
                    break;

                case "dbo.Rapor_DusukStok":
                    Stil.Sutun(g, "UrunID", "No", null);
                    Stil.Sutun(g, "UrunAdi", "Ürün", null);
                    Stil.Sutun(g, "KategoriAdi", "Kategori", null);
                    Stil.Sutun(g, "Tedarikci", "Tedarikçi", null);
                    Stil.Sutun(g, "StokAdedi", "Stok", null);
                    Stil.Agirlik(g, "UrunID", 30);
                    Stil.Agirlik(g, "UrunAdi", 170);
                    Stil.Agirlik(g, "StokAdedi", 40);
                    Stil.SagaYasla(g, "StokAdedi");
                    break;

                case "dbo.Rapor_SiparisVermeyenMusteriler":
                    Stil.Sutun(g, "MusteriID", "No", null);
                    Stil.Sutun(g, "Ad", "Ad", null);
                    Stil.Sutun(g, "Soyad", "Soyad", null);
                    Stil.Sutun(g, "Email", "E-posta", null);
                    Stil.Sutun(g, "KayitTarihi", "Kayıt tarihi", "dd.MM.yyyy HH:mm");
                    Stil.Agirlik(g, "MusteriID", 30);
                    Stil.Agirlik(g, "Email", 130);
                    break;

                case "dbo.StokHareket_Listele":
                    Stil.Gizle(g, "UrunID");
                    Stil.Sutun(g, "HareketID", "No", null);
                    Stil.Sutun(g, "UrunAdi", "Ürün", null);
                    Stil.Sutun(g, "SiparisID", "Sipariş no", null);
                    Stil.Sutun(g, "HareketTipi", "Hareket", null);
                    Stil.Sutun(g, "Adet", "Adet", null);
                    Stil.Sutun(g, "HareketTarihi", "Tarih", "dd.MM.yyyy HH:mm");
                    Stil.Agirlik(g, "HareketID", 30);
                    Stil.Agirlik(g, "UrunAdi", 170);
                    Stil.Agirlik(g, "SiparisID", 45);
                    Stil.Agirlik(g, "HareketTipi", 50);
                    Stil.Agirlik(g, "Adet", 35);
                    Stil.SagaYasla(g, "Adet");
                    break;

                case "dbo.UrunFiyatLog_Listele":
                    Stil.Gizle(g, "UrunID");
                    Stil.Sutun(g, "LogID", "No", null);
                    Stil.Sutun(g, "UrunAdi", "Ürün", null);
                    Stil.Sutun(g, "EskiFiyat", "Eski fiyat (TL)", "N2");
                    Stil.Sutun(g, "YeniFiyat", "Yeni fiyat (TL)", "N2");
                    Stil.Sutun(g, "Fark", "Fark (TL)", "N2");
                    Stil.Sutun(g, "DegisimTarihi", "Tarih", "dd.MM.yyyy HH:mm");
                    Stil.Sutun(g, "Kullanici", "Kullanıcı", null);
                    Stil.Agirlik(g, "LogID", 30);
                    Stil.Agirlik(g, "UrunAdi", 170);
                    Stil.SagaYasla(g, "EskiFiyat");
                    Stil.SagaYasla(g, "YeniFiyat");
                    Stil.SagaYasla(g, "Fark");
                    break;
            }
        }

        // Bazı raporlarda hücreleri renklendirir ya da veritabanındaki yazılışı Türkçe gösterir.
        private void dgvRapor_CellFormatting(object sender, DataGridViewCellFormattingEventArgs e)
        {
            if (_aktif == null || e.RowIndex < 0 || e.Value == null || e.Value == DBNull.Value)
            {
                return;
            }

            string kolon = dgvRapor.Columns[e.ColumnIndex].Name;

            if (_aktif.Prosedur == "dbo.StokHareket_Listele" && kolon == "HareketTipi")
            {
                string tip = Convert.ToString(e.Value);
                if (tip == "Giris")
                {
                    e.Value = "Giriş";
                    e.CellStyle.ForeColor = Stil.Vurgu;
                    e.FormattingApplied = true;
                }
                else if (tip == "Cikis")
                {
                    e.Value = "Çıkış";
                    e.CellStyle.ForeColor = Color.Firebrick;
                    e.FormattingApplied = true;
                }
            }
            else if (_aktif.Prosedur == "dbo.Rapor_DusukStok" && kolon == "StokAdedi")
            {
                int stok = Convert.ToInt32(e.Value);
                if (stok == 0)
                {
                    e.CellStyle.ForeColor = Color.Firebrick;
                    e.CellStyle.Font = _kalin;
                }
                else
                {
                    e.CellStyle.ForeColor = Color.DarkOrange;
                }
            }
            else if (_aktif.Prosedur == "dbo.UrunFiyatLog_Listele" && kolon == "Fark")
            {
                decimal fark = Convert.ToDecimal(e.Value);
                e.CellStyle.ForeColor = fark > 0 ? Color.Firebrick : Stil.Vurgu;
            }
        }

        // ---------- Alt özet satırı ----------

        private static decimal Toplam(DataTable t, string sutun)
        {
            decimal toplam = 0;
            if (!t.Columns.Contains(sutun))
            {
                return toplam;
            }
            foreach (DataRow r in t.Rows)
            {
                if (r[sutun] != DBNull.Value)
                {
                    toplam += Convert.ToDecimal(r[sutun]);
                }
            }
            return toplam;
        }

        private static string Ozet(string prosedur, DataTable t)
        {
            switch (prosedur)
            {
                case "dbo.Rapor_AylikCiro":
                    return "Toplam: " + Toplam(t, "SiparisSayisi").ToString("N0") + " sipariş, "
                        + Toplam(t, "Ciro").ToString("N2") + " TL ciro (iptal edilen siparişler hariç)";
                case "dbo.Rapor_KategoriSatis":
                    return "Toplam: " + Toplam(t, "SatilanAdet").ToString("N0") + " adet, "
                        + Toplam(t, "Ciro").ToString("N2") + " TL ciro";
                case "dbo.Rapor_EnCokSatanUrunler":
                    return "Bu ürünlerin toplamı: " + Toplam(t, "SatilanAdet").ToString("N0") + " adet, "
                        + Toplam(t, "Ciro").ToString("N2") + " TL ciro";
                case "dbo.Rapor_PersonelSatis":
                    return "Toplam: " + Toplam(t, "SiparisSayisi").ToString("N0") + " sipariş, "
                        + Toplam(t, "Ciro").ToString("N2") + " TL ciro";
                case "dbo.Rapor_DusukStok":
                    return t.Rows.Count + " ürünün stoğu seçilen eşikte ya da altında";
                case "dbo.Rapor_SiparisVermeyenMusteriler":
                    return t.Rows.Count + " müşteri henüz sipariş vermemiş";
                default:
                    return "";
            }
        }
    }
}
