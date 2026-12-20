using System.Data;
using System.Drawing;
using System.Windows.Forms;

namespace CaganMusic
{
    /// <summary>
    /// Siparişler sekmesi. Kullandığı procedure'ler:
    /// Siparis_Listele, Siparis_Getir, SiparisDetay_Listele, Odeme_Listele,
    /// Siparis_Guncelle, Siparis_Iptal, Siparis_Sil
    /// ve yeni sipariş penceresi (YeniSiparisForm) üzerinden Siparis_Olustur.
    /// </summary>
    public partial class SiparisPanel : UserControl
    {
        // Listeden seçili siparişin numarası ve durumu. null ise hiçbir sipariş seçili değildir.
        private int? _seciliId = null;
        private string _seciliDurum = null;

        // Liste yeniden doldurulurken seçim olayının gereksiz veritabanı çağrısı yapmasını engeller.
        private bool _bagliyor = false;

        public SiparisPanel()
        {
            InitializeComponent();
            Stil.Grid(dgvSiparisler);
            Stil.Grid(dgvKalemler);
        }

        private void SiparisPanel_Load(object sender, EventArgs e)
        {
            if (DesignMode)
            {
                return;
            }
            BeginInvoke(new Action(Baslat));
        }

        // Önce açılır listeleri doldurur, sonra siparişleri listeler.
        private void Baslat()
        {
            try
            {
                cmbDurumFiltre.DisplayMember = "Metin";
                cmbDurumFiltre.ValueMember = "Deger";
                cmbDurumFiltre.DataSource = Liste.Durumlar(true);

                cmbMusteriFiltre.DisplayMember = "Metin";
                cmbMusteriFiltre.ValueMember = "MusteriID";
                cmbMusteriFiltre.DataSource = Liste.Musteriler(true);

                cmbDurum.DisplayMember = "Metin";
                cmbDurum.ValueMember = "Deger";
                cmbDurum.DataSource = Liste.Durumlar(false);

                cmbPersonel.DisplayMember = "Metin";
                cmbPersonel.ValueMember = "PersonelID";
                cmbPersonel.DataSource = Liste.Personeller();
            }
            catch (Exception ex)
            {
                Mesaj.Hata(ex);
                return;
            }

            Listele(null);
        }

        // ---------- Listeleme ve süzme ----------

        // seciliKalsin verilirse o sipariş (listede varsa) yeniden seçilir.
        private void Listele(int? seciliKalsin)
        {
            try
            {
                string durum = Convert.ToString(cmbDurumFiltre.SelectedValue);
                object secilen = cmbMusteriFiltre.SelectedValue;
                int musteriId = secilen == null ? -1 : Convert.ToInt32(secilen);

                DataTable tablo = Db.Tablo("dbo.Siparis_Listele",
                    Db.P("@MusteriID", musteriId > 0 ? (object)musteriId : null),
                    Db.P("@Durum", string.IsNullOrEmpty(durum) ? null : durum));

                _bagliyor = true;
                dgvSiparisler.DataSource = tablo;
                dgvSiparisler.CurrentCell = null;
                dgvSiparisler.ClearSelection();
                _bagliyor = false;

                Stil.Sutun(dgvSiparisler, "SiparisID", "No", null);
                Stil.Sutun(dgvSiparisler, "SiparisTarihi", "Tarih", "dd.MM.yyyy HH:mm");
                Stil.Sutun(dgvSiparisler, "Musteri", "Müşteri", null);
                Stil.Sutun(dgvSiparisler, "Personel", "Personel", null);
                Stil.Sutun(dgvSiparisler, "Durum", "Durum", null);
                Stil.Sutun(dgvSiparisler, "ToplamAdet", "Adet", null);
                Stil.Sutun(dgvSiparisler, "ToplamTutar", "Tutar (TL)", "N2");
                Stil.Agirlik(dgvSiparisler, "SiparisID", 30);
                Stil.Agirlik(dgvSiparisler, "SiparisTarihi", 80);
                Stil.Agirlik(dgvSiparisler, "Musteri", 120);
                Stil.Agirlik(dgvSiparisler, "Personel", 110);
                Stil.Agirlik(dgvSiparisler, "Durum", 70);
                Stil.Agirlik(dgvSiparisler, "ToplamAdet", 35);
                Stil.Agirlik(dgvSiparisler, "ToplamTutar", 70);
                Stil.SagaYasla(dgvSiparisler, "ToplamAdet");
                Stil.SagaYasla(dgvSiparisler, "ToplamTutar");

                lblSayi.Text = tablo.Rows.Count + " sipariş";
                Temizle();

                if (seciliKalsin != null)
                {
                    Sec(seciliKalsin.Value);
                }
            }
            catch (Exception ex)
            {
                _bagliyor = false;
                Mesaj.Hata(ex);
            }
        }

        // Listede verilen numaralı siparişi seçer (seçim olayı ayrıntıları yükler).
        private void Sec(int siparisId)
        {
            foreach (DataGridViewRow satir in dgvSiparisler.Rows)
            {
                if (Convert.ToInt32(satir.Cells["SiparisID"].Value) == siparisId)
                {
                    dgvSiparisler.CurrentCell = satir.Cells["SiparisID"];
                    if (!satir.Displayed)
                    {
                        dgvSiparisler.FirstDisplayedScrollingRowIndex = satir.Index;
                    }
                    return;
                }
            }
        }

        // Durum sütununu Türkçe yazar ve duruma göre renklendirir (veri değişmez, sadece görünüm).
        private void dgvSiparisler_CellFormatting(object sender, DataGridViewCellFormattingEventArgs e)
        {
            if (e.RowIndex < 0 || e.Value == null)
            {
                return;
            }
            if (dgvSiparisler.Columns[e.ColumnIndex].Name != "Durum")
            {
                return;
            }

            string durum = Convert.ToString(e.Value);
            e.Value = Liste.DurumMetni(durum);
            e.FormattingApplied = true;
            switch (durum)
            {
                case "Iptal":
                    e.CellStyle.ForeColor = Color.Gray;
                    break;
                case "Teslim Edildi":
                    e.CellStyle.ForeColor = Color.SeaGreen;
                    break;
                case "Kargoda":
                    e.CellStyle.ForeColor = Color.SteelBlue;
                    break;
                case "Hazirlaniyor":
                    e.CellStyle.ForeColor = Color.DarkOrange;
                    break;
            }
        }

        private void cmbDurumFiltre_SelectionChangeCommitted(object sender, EventArgs e)
        {
            Listele(null);
        }

        private void cmbMusteriFiltre_SelectionChangeCommitted(object sender, EventArgs e)
        {
            Listele(null);
        }

        private void btnYenile_Click(object sender, EventArgs e)
        {
            Listele(_seciliId);
        }

        private void btnTumu_Click(object sender, EventArgs e)
        {
            cmbDurumFiltre.SelectedIndex = 0;
            cmbMusteriFiltre.SelectedIndex = 0;
            Listele(null);
        }

        // ---------- Seçim ve ayrıntılar ----------

        private void dgvSiparisler_SelectionChanged(object sender, EventArgs e)
        {
            if (_bagliyor || dgvSiparisler.SelectedRows.Count == 0)
            {
                return;
            }

            int id = Convert.ToInt32(dgvSiparisler.SelectedRows[0].Cells["SiparisID"].Value);
            try
            {
                DataTable tablo = Db.Tablo("dbo.Siparis_Getir", Db.P("@SiparisID", id));
                if (tablo.Rows.Count == 0)
                {
                    return;
                }

                DataRow r = tablo.Rows[0];
                int musteriId = Convert.ToInt32(r["MusteriID"]);
                string durum = Convert.ToString(r["Durum"]);

                // Ödeme bilgisi (tür ve taksit) ayrı procedure'den gelir.
                string odemeMetni = "Ödeme: -";
                DataTable odeme = Db.Tablo("dbo.Odeme_Listele", Db.P("@SiparisID", id));
                if (odeme.Rows.Count > 0)
                {
                    DataRow o = odeme.Rows[0];
                    int taksit = Convert.ToInt32(o["TaksitSayisi"]);
                    odemeMetni = "Ödeme: " + Liste.OdemeMetni(Convert.ToString(o["OdemeTuru"]));
                    if (taksit > 1)
                    {
                        odemeMetni += ", " + taksit + " taksit (aylık " + Convert.ToDecimal(o["TaksitTutari"]).ToString("N2") + " TL)";
                    }
                }

                _seciliId = id;
                _seciliDurum = durum;
                lblDuzenBaslik.Text = "Sipariş #" + id;
                lblBilgi.Text = "Müşteri: " + Convert.ToString(r["Musteri"])
                    + "\r\nTarih: " + Convert.ToDateTime(r["SiparisTarihi"]).ToString("dd.MM.yyyy HH:mm")
                    + "     Toplam: " + Convert.ToDecimal(r["ToplamTutar"]).ToString("N2") + " TL"
                    + "\r\n" + odemeMetni;

                // Siparişin ürünleri
                dgvKalemler.DataSource = Db.Tablo("dbo.SiparisDetay_Listele", Db.P("@SiparisID", id));
                dgvKalemler.CurrentCell = null;
                dgvKalemler.ClearSelection();
                Stil.Gizle(dgvKalemler, "DetayID", "SiparisID", "UrunID");
                Stil.Sutun(dgvKalemler, "UrunAdi", "Ürün", null);
                Stil.Sutun(dgvKalemler, "Adet", "Adet", null);
                Stil.Sutun(dgvKalemler, "BirimFiyat", "Birim Fiyat (TL)", "N2");
                Stil.Sutun(dgvKalemler, "AraToplam", "Ara Toplam (TL)", "N2");
                Stil.Agirlik(dgvKalemler, "UrunAdi", 200);
                Stil.Agirlik(dgvKalemler, "Adet", 40);
                Stil.SagaYasla(dgvKalemler, "Adet");
                Stil.SagaYasla(dgvKalemler, "BirimFiyat");
                Stil.SagaYasla(dgvKalemler, "AraToplam");

                // Düzenleme alanı: personel, teslim adresi (müşterinin adresleri) ve durum
                cmbAdres.DisplayMember = "Metin";
                cmbAdres.ValueMember = "AdresID";
                cmbAdres.DataSource = Liste.Adresler(musteriId);
                cmbAdres.SelectedValue = r["AdresID"] == DBNull.Value ? 0 : Convert.ToInt32(r["AdresID"]);
                cmbPersonel.SelectedValue = Convert.ToInt32(r["PersonelID"]);
                cmbDurum.SelectedValue = durum;

                // İptal edilmiş sipariş değiştirilemez, sadece silinebilir.
                bool iptal = durum == "Iptal";
                cmbPersonel.Enabled = !iptal;
                cmbAdres.Enabled = !iptal;
                cmbDurum.Enabled = !iptal;
                btnGuncelle.Enabled = !iptal;
                btnIptal.Enabled = durum == "Hazirlaniyor" || durum == "Kargoda";
                btnSil.Enabled = iptal;
            }
            catch (Exception ex)
            {
                Mesaj.Hata(ex);
            }
        }

        // Düzenleme alanını boş ve pasif hale getirir.
        private void Temizle()
        {
            _seciliId = null;
            _seciliDurum = null;
            lblDuzenBaslik.Text = "Bir sipariş seçin";
            lblBilgi.Text = "";
            dgvKalemler.DataSource = null;
            cmbAdres.DataSource = null;
            cmbPersonel.SelectedIndex = -1;
            cmbDurum.SelectedIndex = -1;
            cmbPersonel.Enabled = false;
            cmbAdres.Enabled = false;
            cmbDurum.Enabled = false;
            btnGuncelle.Enabled = false;
            btnIptal.Enabled = false;
            btnSil.Enabled = false;
        }

        // ---------- Yeni sipariş, güncelle, iptal, sil ----------

        private void btnYeni_Click(object sender, EventArgs e)
        {
            using (YeniSiparisForm form = new YeniSiparisForm())
            {
                if (form.ShowDialog(this) == DialogResult.OK)
                {
                    Listele(form.YeniSiparisId);
                }
            }
        }

        private void btnGuncelle_Click(object sender, EventArgs e)
        {
            if (_seciliId == null)
            {
                return;
            }

            string yeniDurum = Convert.ToString(cmbDurum.SelectedValue);
            if (yeniDurum == "Iptal" && _seciliDurum != "Iptal")
            {
                if (!Mesaj.Onay("Sipariş iptal edilecek ve ürünlerin stokları iade edilecek. Devam edilsin mi?"))
                {
                    return;
                }
            }

            int adres = Convert.ToInt32(cmbAdres.SelectedValue);
            int id = _seciliId.Value;
            try
            {
                Db.Calistir("dbo.Siparis_Guncelle",
                    Db.P("@SiparisID", id),
                    Db.P("@PersonelID", cmbPersonel.SelectedValue),
                    Db.P("@AdresID", adres > 0 ? (object)adres : null),
                    Db.P("@Durum", yeniDurum));
                Mesaj.Bilgi("Sipariş güncellendi.");
                Listele(id);
            }
            catch (Exception ex)
            {
                // Örneğin teslim edilmiş sipariş iptal edilemez (50005): mesaj aynen gösterilir.
                Mesaj.Hata(ex);
            }
        }

        private void btnIptal_Click(object sender, EventArgs e)
        {
            if (_seciliId == null)
            {
                return;
            }

            int id = _seciliId.Value;
            if (!Mesaj.Onay("Sipariş #" + id + " iptal edilsin mi? Ürünlerin stokları iade edilir."))
            {
                return;
            }

            try
            {
                Db.Calistir("dbo.Siparis_Iptal", Db.P("@SiparisID", id));
                Mesaj.Bilgi("Sipariş iptal edildi, ürünlerin stokları iade edildi.");
                Listele(id);
            }
            catch (Exception ex)
            {
                Mesaj.Hata(ex);
            }
        }

        private void btnSil_Click(object sender, EventArgs e)
        {
            if (_seciliId == null)
            {
                return;
            }

            int id = _seciliId.Value;
            if (!Mesaj.Onay("Sipariş #" + id + " silinsin mi? Ürün kalemleri ve ödeme kaydı da silinir, stok geçmişi korunur. Bu işlem geri alınamaz."))
            {
                return;
            }

            try
            {
                Db.Calistir("dbo.Siparis_Sil", Db.P("@SiparisID", id));
                Mesaj.Bilgi("Sipariş silindi.");
                Listele(null);
            }
            catch (Exception ex)
            {
                // Sadece iptal edilmiş sipariş silinebilir (50005).
                Mesaj.Hata(ex);
            }
        }
    }
}
