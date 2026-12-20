using System.Data;
using System.Windows.Forms;
using Microsoft.Data.SqlClient;

namespace CaganMusic
{
    /// <summary>
    /// Müşteriler sekmesi. Kullandığı procedure'ler:
    /// Musteri_Listele, Musteri_Ekle, Musteri_Guncelle, Musteri_Sil.
    /// </summary>
    public partial class MusteriPanel : UserControl
    {
        // Listeden seçili müşterinin numarası. null ise form "yeni müşteri" modundadır.
        private int? _seciliId = null;

        public MusteriPanel()
        {
            InitializeComponent();
            Stil.Grid(dgvMusteriler);
        }

        private void MusteriPanel_Load(object sender, EventArgs e)
        {
            if (DesignMode)
            {
                return;
            }
            // Liste, panel ekrana geldikten sonra yüklensin; böylece ilk satır kendiliğinden seçili gelmez.
            BeginInvoke(new Action(Listele));
        }

        // ---------- Listeleme ve arama ----------

        private void Listele()
        {
            try
            {
                string aranan = txtAra.Text.Trim();
                DataTable tablo = Db.Tablo("dbo.Musteri_Listele",
                    Db.P("@Aranan", aranan.Length == 0 ? null : aranan));

                dgvMusteriler.DataSource = tablo;
                dgvMusteriler.CurrentCell = null;
                dgvMusteriler.ClearSelection();

                Stil.Sutun(dgvMusteriler, "MusteriID", "No", null);
                Stil.Sutun(dgvMusteriler, "Email", "E-posta", null);
                Stil.Sutun(dgvMusteriler, "KayitTarihi", "Kayıt Tarihi", "dd.MM.yyyy HH:mm");
                if (dgvMusteriler.Columns.Contains("MusteriID"))
                {
                    dgvMusteriler.Columns["MusteriID"].FillWeight = 30;
                }

                lblSayi.Text = tablo.Rows.Count + " müşteri";
                Temizle(false);
            }
            catch (Exception ex)
            {
                Mesaj.Hata(ex);
            }
        }

        private void btnAra_Click(object sender, EventArgs e)
        {
            Listele();
        }

        private void btnTumu_Click(object sender, EventArgs e)
        {
            txtAra.Clear();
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

        private void dgvMusteriler_SelectionChanged(object sender, EventArgs e)
        {
            if (dgvMusteriler.SelectedRows.Count == 0)
            {
                return;
            }

            DataGridViewRow satir = dgvMusteriler.SelectedRows[0];
            _seciliId = Convert.ToInt32(satir.Cells["MusteriID"].Value);
            txtAd.Text = Convert.ToString(satir.Cells["Ad"].Value);
            txtSoyad.Text = Convert.ToString(satir.Cells["Soyad"].Value);
            txtEmail.Text = Convert.ToString(satir.Cells["Email"].Value);
            txtTelefon.Text = Convert.ToString(satir.Cells["Telefon"].Value);

            lblFormBaslik.Text = "Müşteri #" + _seciliId + " düzenleniyor";
            btnKaydet.Text = "Güncelle";
            btnSil.Enabled = true;
            lblIpucu.Text = "Bilgileri değiştirip Güncelle düğmesine basın.";
        }

        private void Temizle(bool odakVer)
        {
            _seciliId = null;
            txtAd.Clear();
            txtSoyad.Clear();
            txtEmail.Clear();
            txtTelefon.Clear();
            lblFormBaslik.Text = "Yeni müşteri";
            btnKaydet.Text = "Ekle";
            btnSil.Enabled = false;
            lblIpucu.Text = "Listeden bir müşteri seçince bilgileri buraya gelir.";
            if (odakVer)
            {
                dgvMusteriler.ClearSelection();
                txtAd.Focus();
            }
        }

        private void btnYeni_Click(object sender, EventArgs e)
        {
            Temizle(true);
        }

        // ---------- Ekle / Güncelle / Sil ----------

        private void btnKaydet_Click(object sender, EventArgs e)
        {
            string ad = txtAd.Text.Trim();
            string soyad = txtSoyad.Text.Trim();
            string email = txtEmail.Text.Trim();
            string telefon = txtTelefon.Text.Trim();
            object telefonDeger = telefon.Length == 0 ? null : telefon;

            try
            {
                if (_seciliId == null)
                {
                    SqlParameter yeniId = Db.Cikis("@MusteriID", SqlDbType.Int);
                    Db.Calistir("dbo.Musteri_Ekle",
                        Db.P("@Ad", ad),
                        Db.P("@Soyad", soyad),
                        Db.P("@Email", email),
                        Db.P("@Telefon", telefonDeger),
                        yeniId);
                    Mesaj.Bilgi("Müşteri eklendi. Müşteri no: " + yeniId.Value);
                }
                else
                {
                    Db.Calistir("dbo.Musteri_Guncelle",
                        Db.P("@MusteriID", _seciliId.Value),
                        Db.P("@Ad", ad),
                        Db.P("@Soyad", soyad),
                        Db.P("@Email", email),
                        Db.P("@Telefon", telefonDeger));
                    Mesaj.Bilgi("Müşteri güncellendi.");
                }
                Listele();
            }
            catch (Exception ex)
            {
                // Boş alan, geçersiz e-posta, tekrar eden e-posta gibi durumlarda
                // procedure'ün THROW mesajı (50001, 50003) kullanıcıya gösterilir.
                Mesaj.Hata(ex);
            }
        }

        private void btnSil_Click(object sender, EventArgs e)
        {
            if (_seciliId == null)
            {
                return;
            }

            string ad = txtAd.Text + " " + txtSoyad.Text;
            if (!Mesaj.Onay(ad + " silinsin mi?"))
            {
                return;
            }

            try
            {
                Db.Calistir("dbo.Musteri_Sil", Db.P("@MusteriID", _seciliId.Value));
                Mesaj.Bilgi("Müşteri silindi.");
                Listele();
            }
            catch (Exception ex)
            {
                // Siparişi olan müşteri silinemez (50004): mesaj aynen gösterilir.
                Mesaj.Hata(ex);
            }
        }
    }
}
