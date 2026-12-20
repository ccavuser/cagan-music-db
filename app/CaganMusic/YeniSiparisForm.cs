using System.Data;
using System.Drawing;
using System.Windows.Forms;
using Microsoft.Data.SqlClient;

namespace CaganMusic
{
    /// <summary>
    /// Yeni sipariş penceresi (sepet). Müşteri, personel, teslim adresi ve ödeme seçilir,
    /// ürünler sepete eklenir; "Siparişi Oluştur" tek bir Siparis_Olustur çağrısı yapar.
    /// Sepet, SQL'deki dbo.SiparisKalemTip tablo tipiyle gönderilir. Sipariş, kalemler ve ödeme
    /// veritabanında tek transaction içinde oluşur; stok yetmezse hiçbiri kaydedilmez.
    /// </summary>
    public partial class YeniSiparisForm : Form
    {
        private DataTable _urunler;                        // UrunID, Metin, UrunAdi, Fiyat, Stok
        private readonly DataTable _sepet = new DataTable(); // UrunID, UrunAdi, BirimFiyat, Adet, AraToplam

        /// <summary>Sipariş oluşturulduysa yeni siparişin numarası.</summary>
        public int YeniSiparisId { get; private set; }

        public YeniSiparisForm()
        {
            InitializeComponent();
            Stil.Grid(dgvSepet);
        }

        private void YeniSiparisForm_Load(object sender, EventArgs e)
        {
            if (DesignMode)
            {
                return;
            }

            try
            {
                cmbMusteri.DisplayMember = "Metin";
                cmbMusteri.ValueMember = "MusteriID";
                cmbMusteri.DataSource = Liste.Musteriler(false);

                cmbPersonel.DisplayMember = "Metin";
                cmbPersonel.ValueMember = "PersonelID";
                cmbPersonel.DataSource = Liste.Personeller();

                cmbAdres.DisplayMember = "Metin";
                cmbAdres.ValueMember = "AdresID";
                cmbAdres.DataSource = Liste.Adresler(0);

                cmbOdeme.DisplayMember = "Metin";
                cmbOdeme.ValueMember = "Deger";
                cmbOdeme.DataSource = Liste.OdemeTurleri();

                _urunler = Liste.Urunler();
                cmbUrun.DisplayMember = "Metin";
                cmbUrun.ValueMember = "UrunID";
                cmbUrun.DataSource = _urunler;
            }
            catch (Exception ex)
            {
                Mesaj.Hata(ex);
            }

            // Müşteri, personel ve ürün bilerek boş başlar: kullanıcı kendisi seçer.
            cmbMusteri.SelectedIndex = -1;
            cmbPersonel.SelectedIndex = -1;
            cmbUrun.SelectedIndex = -1;

            SepetHazirla();
            TaksitDurumu();
            ToplamYaz();
        }

        // Sepet bellekte tutulan bir tablodur; veritabanına sadece "Siparişi Oluştur" ile gider.
        private void SepetHazirla()
        {
            _sepet.Columns.Add("UrunID", typeof(int));
            _sepet.Columns.Add("UrunAdi", typeof(string));
            _sepet.Columns.Add("BirimFiyat", typeof(decimal));
            _sepet.Columns.Add("Adet", typeof(int));
            _sepet.Columns.Add("AraToplam", typeof(decimal), "BirimFiyat * Adet");

            dgvSepet.DataSource = _sepet;
            dgvSepet.CurrentCell = null;
            dgvSepet.ClearSelection();

            Stil.Gizle(dgvSepet, "UrunID");
            Stil.Sutun(dgvSepet, "UrunAdi", "Ürün", null);
            Stil.Sutun(dgvSepet, "BirimFiyat", "Birim Fiyat (TL)", "N2");
            Stil.Sutun(dgvSepet, "Adet", "Adet", null);
            Stil.Sutun(dgvSepet, "AraToplam", "Ara Toplam (TL)", "N2");
            Stil.Agirlik(dgvSepet, "UrunAdi", 260);
            Stil.Agirlik(dgvSepet, "Adet", 40);
            Stil.SagaYasla(dgvSepet, "BirimFiyat");
            Stil.SagaYasla(dgvSepet, "Adet");
            Stil.SagaYasla(dgvSepet, "AraToplam");
        }

        // Toplam, sepetteki liste fiyatlarından hesaplanan tahmindir; kesin tutarı procedure hesaplar.
        private void ToplamYaz()
        {
            object toplam = _sepet.Compute("SUM(AraToplam)", "");
            object adet = _sepet.Compute("SUM(Adet)", "");
            decimal t = toplam == DBNull.Value ? 0m : Convert.ToDecimal(toplam);
            int a = adet == DBNull.Value ? 0 : Convert.ToInt32(adet);
            lblToplam.Text = "Toplam: " + t.ToString("N2") + " TL   (" + _sepet.Rows.Count + " kalem, " + a + " adet)";
        }

        // Taksit sadece kredi kartıyla yapılabilir: diğer türlerde kutu pasif ve 1'dir.
        private void TaksitDurumu()
        {
            bool kart = Convert.ToString(cmbOdeme.SelectedValue) == "Kredi Karti";
            nudTaksit.Enabled = kart;
            if (!kart)
            {
                nudTaksit.Value = 1;
            }
        }

        // Müşteri seçilince teslim adresi listesi o müşterinin adresleriyle yenilenir.
        private void cmbMusteri_SelectionChangeCommitted(object sender, EventArgs e)
        {
            try
            {
                int musteriId = cmbMusteri.SelectedValue == null ? 0 : Convert.ToInt32(cmbMusteri.SelectedValue);
                cmbAdres.DataSource = Liste.Adresler(musteriId);
                cmbAdres.SelectedIndex = 0;
            }
            catch (Exception ex)
            {
                Mesaj.Hata(ex);
            }
        }

        private void cmbOdeme_SelectionChangeCommitted(object sender, EventArgs e)
        {
            TaksitDurumu();
        }

        // ---------- Sepet ----------

        private void btnSepeteEkle_Click(object sender, EventArgs e)
        {
            if (cmbUrun.SelectedValue == null)
            {
                Mesaj.Bilgi("Lütfen bir ürün seçin.");
                return;
            }

            int urunId = Convert.ToInt32(cmbUrun.SelectedValue);
            int adet = (int)nudAdet.Value;
            DataRow urun = _urunler.Select("UrunID = " + urunId)[0];
            int stok = Convert.ToInt32(urun["Stok"]);

            // Aynı ürün ikinci kez eklenirse yeni satır açılmaz, adet artar (siparişte ürün tek satırdır).
            DataRow[] mevcutSatir = _sepet.Select("UrunID = " + urunId);
            int mevcut = mevcutSatir.Length > 0 ? Convert.ToInt32(mevcutSatir[0]["Adet"]) : 0;

            if (mevcut + adet > stok)
            {
                Mesaj.Bilgi("Stok yetersiz. '" + Convert.ToString(urun["UrunAdi"]) + "' için stok: " + stok
                    + (mevcut > 0 ? " (sepette zaten " + mevcut + " adet var)." : "."));
                return;
            }

            if (mevcutSatir.Length > 0)
            {
                mevcutSatir[0]["Adet"] = mevcut + adet;
            }
            else
            {
                DataRow yeni = _sepet.NewRow();
                yeni["UrunID"] = urunId;
                yeni["UrunAdi"] = Convert.ToString(urun["UrunAdi"]);
                yeni["BirimFiyat"] = Convert.ToDecimal(urun["Fiyat"]);
                yeni["Adet"] = adet;
                _sepet.Rows.Add(yeni);
            }

            nudAdet.Value = 1;
            dgvSepet.ClearSelection();
            ToplamYaz();
        }

        private void btnCikar_Click(object sender, EventArgs e)
        {
            if (dgvSepet.SelectedRows.Count == 0)
            {
                Mesaj.Bilgi("Sepetten çıkarmak için bir satır seçin.");
                return;
            }

            DataRowView satir = dgvSepet.SelectedRows[0].DataBoundItem as DataRowView;
            if (satir != null)
            {
                _sepet.Rows.Remove(satir.Row);
                ToplamYaz();
            }
        }

        private void btnBosalt_Click(object sender, EventArgs e)
        {
            if (_sepet.Rows.Count == 0)
            {
                return;
            }
            if (Mesaj.Onay("Sepetteki tüm ürünler çıkarılsın mı?"))
            {
                _sepet.Rows.Clear();
                ToplamYaz();
            }
        }

        // ---------- Siparişi oluştur ----------

        private void btnOlustur_Click(object sender, EventArgs e)
        {
            if (cmbMusteri.SelectedValue == null)
            {
                Mesaj.Bilgi("Lütfen müşteriyi seçin.");
                return;
            }
            if (cmbPersonel.SelectedValue == null)
            {
                Mesaj.Bilgi("Lütfen siparişi alan personeli seçin.");
                return;
            }
            if (_sepet.Rows.Count == 0)
            {
                Mesaj.Bilgi("Sepet boş. Önce en az bir ürün ekleyin.");
                return;
            }

            // Sepet, SQL'deki dbo.SiparisKalemTip tablo tipine uygun (UrunID, Adet) tablosu olarak gönderilir.
            DataTable kalemler = new DataTable();
            kalemler.Columns.Add("UrunID", typeof(int));
            kalemler.Columns.Add("Adet", typeof(int));
            foreach (DataRow r in _sepet.Rows)
            {
                kalemler.Rows.Add(r["UrunID"], r["Adet"]);
            }

            SqlParameter kalemParametresi = new SqlParameter("@Kalemler", SqlDbType.Structured);
            kalemParametresi.TypeName = "dbo.SiparisKalemTip";
            kalemParametresi.Value = kalemler;

            SqlParameter yeniId = Db.Cikis("@SiparisID", SqlDbType.Int);
            int adres = Convert.ToInt32(cmbAdres.SelectedValue);

            try
            {
                Db.Calistir("dbo.Siparis_Olustur",
                    Db.P("@MusteriID", cmbMusteri.SelectedValue),
                    Db.P("@PersonelID", cmbPersonel.SelectedValue),
                    Db.P("@AdresID", adres > 0 ? (object)adres : null),
                    Db.P("@OdemeTuru", cmbOdeme.SelectedValue),
                    Db.P("@TaksitSayisi", (byte)nudTaksit.Value),
                    kalemParametresi,
                    yeniId);

                YeniSiparisId = Convert.ToInt32(yeniId.Value);
                Mesaj.Bilgi("Sipariş oluşturuldu. Sipariş no: " + YeniSiparisId
                    + "\r\nÜrünlerin stokları otomatik olarak düşüldü.");
                DialogResult = DialogResult.OK;
            }
            catch (Exception ex)
            {
                // Örneğin yetersiz stok (50005): hiçbir şey kaydedilmez, sepet pencerede kalır.
                Mesaj.Hata(ex);
            }
        }
    }
}
