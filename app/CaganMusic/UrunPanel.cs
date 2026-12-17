using System.Data;
using System.Drawing;
using System.Windows.Forms;
using Microsoft.Data.SqlClient;

namespace CaganMusic
{
    /// <summary>
    /// Ürünler sekmesi. Kullandığı procedure'ler:
    /// Urun_Listele, Urun_Getir, Urun_Ekle, Urun_Guncelle, Urun_Sil
    /// ve açılır listeler için Kategori_Listele, Marka_Listele, Tedarikci_Listele.
    /// </summary>
    public partial class UrunPanel : UserControl
    {
        // Listeden seçili ürünün numarası. null ise form "yeni ürün" modundadır.
        private int? _seciliId = null;

        public UrunPanel()
        {
            InitializeComponent();
            Stil.Grid(dgvUrunler);
        }

        private void UrunPanel_Load(object sender, EventArgs e)
        {
            if (DesignMode)
            {
                return;
            }
            BeginInvoke(new Action(Baslat));
        }

        // Önce açılır listeleri doldurur, sonra ürünleri listeler.
        private void Baslat()
        {
            try
            {
                DataTable kategoriler = Db.Tablo("dbo.Kategori_Listele");

                // Süzme listesine en başa "Tüm kategoriler" satırı eklenir.
                DataTable filtre = kategoriler.Copy();
                DataRow tumu = filtre.NewRow();
                tumu["KategoriID"] = -1;
                tumu["KategoriAdi"] = "Tüm kategoriler";
                tumu["UrunSayisi"] = 0;
                filtre.Rows.InsertAt(tumu, 0);

                cmbFiltre.DisplayMember = "KategoriAdi";
                cmbFiltre.ValueMember = "KategoriID";
                cmbFiltre.DataSource = filtre;

                cmbKategori.DisplayMember = "KategoriAdi";
                cmbKategori.ValueMember = "KategoriID";
                cmbKategori.DataSource = kategoriler;

                cmbMarka.DisplayMember = "MarkaAdi";
                cmbMarka.ValueMember = "MarkaID";
                cmbMarka.DataSource = Db.Tablo("dbo.Marka_Listele");

                cmbTedarikci.DisplayMember = "FirmaAdi";
                cmbTedarikci.ValueMember = "TedarikciID";
                cmbTedarikci.DataSource = Db.Tablo("dbo.Tedarikci_Listele");
            }
            catch (Exception ex)
            {
                Mesaj.Hata(ex);
                return;
            }

            Listele();
        }

        // ---------- Listeleme, arama, kategori süzme ----------

        private void Listele()
        {
            try
            {
                string aranan = txtAra.Text.Trim();
                object secilen = cmbFiltre.SelectedValue;
                int kategoriId = secilen == null ? -1 : Convert.ToInt32(secilen);

                DataTable tablo = Db.Tablo("dbo.Urun_Listele",
                    Db.P("@Aranan", aranan.Length == 0 ? null : aranan),
                    Db.P("@KategoriID", kategoriId > 0 ? (object)kategoriId : null));

                dgvUrunler.DataSource = tablo;
                dgvUrunler.CurrentCell = null;
                dgvUrunler.ClearSelection();

                Stil.Sutun(dgvUrunler, "UrunID", "No", null);
                Stil.Sutun(dgvUrunler, "UrunAdi", "Ürün", null);
                Stil.Sutun(dgvUrunler, "KategoriAdi", "Kategori", null);
                Stil.Sutun(dgvUrunler, "MarkaAdi", "Marka", null);
                Stil.Sutun(dgvUrunler, "Tedarikci", "Tedarikçi", null);
                Stil.Sutun(dgvUrunler, "Fiyat", "Fiyat (TL)", "N2");
                Stil.Sutun(dgvUrunler, "StokAdedi", "Stok", null);
                Stil.Sutun(dgvUrunler, "Aciklama", "Açıklama", null);
                Stil.Agirlik(dgvUrunler, "UrunID", 28);
                Stil.Agirlik(dgvUrunler, "UrunAdi", 190);
                Stil.Agirlik(dgvUrunler, "Fiyat", 60);
                Stil.Agirlik(dgvUrunler, "StokAdedi", 35);
                Stil.Agirlik(dgvUrunler, "Aciklama", 130);
                Stil.SagaYasla(dgvUrunler, "Fiyat");
                Stil.SagaYasla(dgvUrunler, "StokAdedi");
                StokRenkleri();

                lblSayi.Text = tablo.Rows.Count + " ürün";
                Temizle(false);
            }
            catch (Exception ex)
            {
                Mesaj.Hata(ex);
            }
        }

        // Stoğu tükenen ürün kırmızı, az kalan (5 ve altı) turuncu görünür.
        private void StokRenkleri()
        {
            if (!dgvUrunler.Columns.Contains("StokAdedi"))
            {
                return;
            }

            Font kalin = new Font(dgvUrunler.Font, FontStyle.Bold);
            foreach (DataGridViewRow satir in dgvUrunler.Rows)
            {
                int stok = Convert.ToInt32(satir.Cells["StokAdedi"].Value);
                if (stok == 0)
                {
                    satir.Cells["StokAdedi"].Style.ForeColor = Color.Firebrick;
                    satir.Cells["StokAdedi"].Style.Font = kalin;
                }
                else if (stok <= 5)
                {
                    satir.Cells["StokAdedi"].Style.ForeColor = Color.DarkOrange;
                }
            }
        }

        private void btnAra_Click(object sender, EventArgs e)
        {
            Listele();
        }

        private void btnTumu_Click(object sender, EventArgs e)
        {
            txtAra.Clear();
            cmbFiltre.SelectedIndex = 0;
            Listele();
        }

        private void cmbFiltre_SelectionChangeCommitted(object sender, EventArgs e)
        {
            Listele();
        }

        private void txtAra_KeyDown(object sender, KeyEventArgs e)
        {
            if (e.KeyCode == Keys.Enter)
            {
                e.SuppressKeyPress = true;
                Listele();
            }
        }

        // ---------- Seçim ve form ----------

        private void dgvUrunler_SelectionChanged(object sender, EventArgs e)
        {
            if (dgvUrunler.SelectedRows.Count == 0)
            {
                return;
            }

            int id = Convert.ToInt32(dgvUrunler.SelectedRows[0].Cells["UrunID"].Value);
            try
            {
                // Listede kategori/marka/tedarikçi numaraları yok; Urun_Getir ile alınır.
                DataTable tablo = Db.Tablo("dbo.Urun_Getir", Db.P("@UrunID", id));
                if (tablo.Rows.Count == 0)
                {
                    return;
                }

                DataRow r = tablo.Rows[0];
                _seciliId = id;
                txtUrunAdi.Text = Convert.ToString(r["UrunAdi"]);
                cmbKategori.SelectedValue = Convert.ToInt32(r["KategoriID"]);
                cmbMarka.SelectedValue = Convert.ToInt32(r["MarkaID"]);
                cmbTedarikci.SelectedValue = Convert.ToInt32(r["TedarikciID"]);
                nudFiyat.Value = Convert.ToDecimal(r["Fiyat"]);
                nudStok.Value = Convert.ToDecimal(r["StokAdedi"]);
                txtAciklama.Text = Convert.ToString(r["Aciklama"]);

                lblFormBaslik.Text = "Ürün #" + id + " düzenleniyor";
                lblStok.Text = "Mevcut stok";
                nudStok.Enabled = false;   // stok bu ekrandan değişmez
                btnKaydet.Text = "Güncelle";
                btnSil.Enabled = true;
            }
            catch (Exception ex)
            {
                Mesaj.Hata(ex);
            }
        }

        private void Temizle(bool odakVer)
        {
            _seciliId = null;
            txtUrunAdi.Clear();
            cmbKategori.SelectedIndex = -1;
            cmbMarka.SelectedIndex = -1;
            cmbTedarikci.SelectedIndex = -1;
            nudFiyat.Value = 0;
            nudStok.Value = 0;
            nudStok.Enabled = true;
            txtAciklama.Clear();
            lblFormBaslik.Text = "Yeni ürün";
            lblStok.Text = "Başlangıç stoğu";
            btnKaydet.Text = "Ekle";
            btnSil.Enabled = false;
            if (odakVer)
            {
                dgvUrunler.ClearSelection();
                txtUrunAdi.Focus();
            }
        }

        private void btnYeni_Click(object sender, EventArgs e)
        {
            Temizle(true);
        }

        // ---------- Ekle / Güncelle / Sil ----------

        private void btnKaydet_Click(object sender, EventArgs e)
        {
            if (cmbKategori.SelectedValue == null || cmbMarka.SelectedValue == null || cmbTedarikci.SelectedValue == null)
            {
                Mesaj.Bilgi("Lütfen kategori, marka ve tedarikçi seçin.");
                return;
            }

            string ad = txtUrunAdi.Text.Trim();
            string aciklama = txtAciklama.Text.Trim();
            object aciklamaDeger = aciklama.Length == 0 ? null : aciklama;

            try
            {
                if (_seciliId == null)
                {
                    SqlParameter yeniId = Db.Cikis("@UrunID", SqlDbType.Int);
                    Db.Calistir("dbo.Urun_Ekle",
                        Db.P("@UrunAdi", ad),
                        Db.P("@KategoriID", cmbKategori.SelectedValue),
                        Db.P("@MarkaID", cmbMarka.SelectedValue),
                        Db.P("@TedarikciID", cmbTedarikci.SelectedValue),
                        Db.P("@Fiyat", nudFiyat.Value),
                        Db.P("@BaslangicStok", (int)nudStok.Value),
                        Db.P("@Aciklama", aciklamaDeger),
                        yeniId);
                    Mesaj.Bilgi("Ürün eklendi. Ürün no: " + yeniId.Value);
                }
                else
                {
                    Db.Calistir("dbo.Urun_Guncelle",
                        Db.P("@UrunID", _seciliId.Value),
                        Db.P("@UrunAdi", ad),
                        Db.P("@KategoriID", cmbKategori.SelectedValue),
                        Db.P("@MarkaID", cmbMarka.SelectedValue),
                        Db.P("@TedarikciID", cmbTedarikci.SelectedValue),
                        Db.P("@Fiyat", nudFiyat.Value),
                        Db.P("@Aciklama", aciklamaDeger));
                    Mesaj.Bilgi("Ürün güncellendi. Fiyat değiştiyse eski ve yeni fiyat otomatik olarak fiyat geçmişine yazıldı.");
                }
                Listele();
            }
            catch (Exception ex)
            {
                // Boş ürün adı, negatif fiyat gibi durumlarda procedure'ün THROW mesajı gösterilir.
                Mesaj.Hata(ex);
            }
        }

        private void btnSil_Click(object sender, EventArgs e)
        {
            if (_seciliId == null)
            {
                return;
            }

            if (!Mesaj.Onay("'" + txtUrunAdi.Text + "' ürünü silinsin mi?"))
            {
                return;
            }

            try
            {
                Db.Calistir("dbo.Urun_Sil", Db.P("@UrunID", _seciliId.Value));
                Mesaj.Bilgi("Ürün silindi.");
                Listele();
            }
            catch (Exception ex)
            {
                // Satış kaydı olan ürün silinemez (50004): mesaj aynen gösterilir.
                Mesaj.Hata(ex);
            }
        }
    }
}
