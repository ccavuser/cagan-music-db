namespace CaganMusic
{
    partial class UrunPanel
    {
        /// <summary>
        /// Gerekli tasarımcı değişkeni.
        /// </summary>
        private System.ComponentModel.IContainer components = null;

        /// <summary>
        /// Kullanılan tüm kaynakları temizleyin.
        /// </summary>
        protected override void Dispose(bool disposing)
        {
            if (disposing && (components != null))
            {
                components.Dispose();
            }
            base.Dispose(disposing);
        }

        #region Component Designer generated code

        /// <summary>
        /// Tasarımcı desteği için gerekli metot - bu metodun
        /// içeriğini kod düzenleyicisi ile değiştirmeyin.
        /// </summary>
        private void InitializeComponent()
        {
            this.pnlUst = new System.Windows.Forms.Panel();
            this.lblSayi = new System.Windows.Forms.Label();
            this.btnTumu = new System.Windows.Forms.Button();
            this.btnAra = new System.Windows.Forms.Button();
            this.cmbFiltre = new System.Windows.Forms.ComboBox();
            this.lblFiltre = new System.Windows.Forms.Label();
            this.txtAra = new System.Windows.Forms.TextBox();
            this.lblAra = new System.Windows.Forms.Label();
            this.pnlAlt = new System.Windows.Forms.Panel();
            this.lblIpucu = new System.Windows.Forms.Label();
            this.btnSil = new System.Windows.Forms.Button();
            this.btnKaydet = new System.Windows.Forms.Button();
            this.btnYeni = new System.Windows.Forms.Button();
            this.txtAciklama = new System.Windows.Forms.TextBox();
            this.lblAciklama = new System.Windows.Forms.Label();
            this.nudStok = new System.Windows.Forms.NumericUpDown();
            this.lblStok = new System.Windows.Forms.Label();
            this.nudFiyat = new System.Windows.Forms.NumericUpDown();
            this.lblFiyat = new System.Windows.Forms.Label();
            this.cmbTedarikci = new System.Windows.Forms.ComboBox();
            this.lblTedarikci = new System.Windows.Forms.Label();
            this.cmbMarka = new System.Windows.Forms.ComboBox();
            this.lblMarka = new System.Windows.Forms.Label();
            this.cmbKategori = new System.Windows.Forms.ComboBox();
            this.lblKategori = new System.Windows.Forms.Label();
            this.txtUrunAdi = new System.Windows.Forms.TextBox();
            this.lblUrunAdi = new System.Windows.Forms.Label();
            this.lblFormBaslik = new System.Windows.Forms.Label();
            this.dgvUrunler = new System.Windows.Forms.DataGridView();
            this.pnlUst.SuspendLayout();
            this.pnlAlt.SuspendLayout();
            ((System.ComponentModel.ISupportInitialize)(this.nudStok)).BeginInit();
            ((System.ComponentModel.ISupportInitialize)(this.nudFiyat)).BeginInit();
            ((System.ComponentModel.ISupportInitialize)(this.dgvUrunler)).BeginInit();
            this.SuspendLayout();
            //
            // pnlUst
            //
            this.pnlUst.BackColor = System.Drawing.Color.White;
            this.pnlUst.Controls.Add(this.lblSayi);
            this.pnlUst.Controls.Add(this.btnTumu);
            this.pnlUst.Controls.Add(this.btnAra);
            this.pnlUst.Controls.Add(this.cmbFiltre);
            this.pnlUst.Controls.Add(this.lblFiltre);
            this.pnlUst.Controls.Add(this.txtAra);
            this.pnlUst.Controls.Add(this.lblAra);
            this.pnlUst.Dock = System.Windows.Forms.DockStyle.Top;
            this.pnlUst.Location = new System.Drawing.Point(0, 0);
            this.pnlUst.Name = "pnlUst";
            this.pnlUst.Size = new System.Drawing.Size(1000, 56);
            this.pnlUst.TabIndex = 2;
            //
            // lblSayi
            //
            this.lblSayi.Anchor = ((System.Windows.Forms.AnchorStyles)((System.Windows.Forms.AnchorStyles.Top | System.Windows.Forms.AnchorStyles.Right)));
            this.lblSayi.ForeColor = System.Drawing.Color.FromArgb(96, 125, 139);
            this.lblSayi.Location = new System.Drawing.Point(850, 20);
            this.lblSayi.Name = "lblSayi";
            this.lblSayi.Size = new System.Drawing.Size(134, 20);
            this.lblSayi.TabIndex = 6;
            this.lblSayi.Text = "0 ürün";
            this.lblSayi.TextAlign = System.Drawing.ContentAlignment.MiddleRight;
            //
            // btnTumu
            //
            this.btnTumu.BackColor = System.Drawing.Color.FromArgb(96, 125, 139);
            this.btnTumu.Cursor = System.Windows.Forms.Cursors.Hand;
            this.btnTumu.FlatAppearance.BorderSize = 0;
            this.btnTumu.FlatStyle = System.Windows.Forms.FlatStyle.Flat;
            this.btnTumu.ForeColor = System.Drawing.Color.White;
            this.btnTumu.Location = new System.Drawing.Point(696, 14);
            this.btnTumu.Name = "btnTumu";
            this.btnTumu.Size = new System.Drawing.Size(130, 28);
            this.btnTumu.TabIndex = 3;
            this.btnTumu.Text = "Tümünü Göster";
            this.btnTumu.UseVisualStyleBackColor = false;
            this.btnTumu.Click += new System.EventHandler(this.btnTumu_Click);
            //
            // btnAra
            //
            this.btnAra.BackColor = System.Drawing.Color.FromArgb(0, 121, 107);
            this.btnAra.Cursor = System.Windows.Forms.Cursors.Hand;
            this.btnAra.FlatAppearance.BorderSize = 0;
            this.btnAra.FlatStyle = System.Windows.Forms.FlatStyle.Flat;
            this.btnAra.ForeColor = System.Drawing.Color.White;
            this.btnAra.Location = new System.Drawing.Point(606, 14);
            this.btnAra.Name = "btnAra";
            this.btnAra.Size = new System.Drawing.Size(80, 28);
            this.btnAra.TabIndex = 2;
            this.btnAra.Text = "Ara";
            this.btnAra.UseVisualStyleBackColor = false;
            this.btnAra.Click += new System.EventHandler(this.btnAra_Click);
            //
            // cmbFiltre
            //
            this.cmbFiltre.DropDownStyle = System.Windows.Forms.ComboBoxStyle.DropDownList;
            this.cmbFiltre.FormattingEnabled = true;
            this.cmbFiltre.Location = new System.Drawing.Point(396, 16);
            this.cmbFiltre.Name = "cmbFiltre";
            this.cmbFiltre.Size = new System.Drawing.Size(200, 23);
            this.cmbFiltre.TabIndex = 1;
            this.cmbFiltre.SelectionChangeCommitted += new System.EventHandler(this.cmbFiltre_SelectionChangeCommitted);
            //
            // lblFiltre
            //
            this.lblFiltre.AutoSize = true;
            this.lblFiltre.Location = new System.Drawing.Point(330, 20);
            this.lblFiltre.Name = "lblFiltre";
            this.lblFiltre.Size = new System.Drawing.Size(55, 15);
            this.lblFiltre.TabIndex = 5;
            this.lblFiltre.Text = "Kategori:";
            //
            // txtAra
            //
            this.txtAra.Location = new System.Drawing.Point(56, 16);
            this.txtAra.Name = "txtAra";
            this.txtAra.PlaceholderText = "Ürün adı yazın";
            this.txtAra.Size = new System.Drawing.Size(260, 23);
            this.txtAra.TabIndex = 0;
            this.txtAra.KeyDown += new System.Windows.Forms.KeyEventHandler(this.txtAra_KeyDown);
            //
            // lblAra
            //
            this.lblAra.AutoSize = true;
            this.lblAra.Location = new System.Drawing.Point(16, 20);
            this.lblAra.Name = "lblAra";
            this.lblAra.Size = new System.Drawing.Size(28, 15);
            this.lblAra.TabIndex = 4;
            this.lblAra.Text = "Ara:";
            //
            // pnlAlt
            //
            this.pnlAlt.BackColor = System.Drawing.Color.FromArgb(245, 247, 248);
            this.pnlAlt.Controls.Add(this.lblIpucu);
            this.pnlAlt.Controls.Add(this.btnSil);
            this.pnlAlt.Controls.Add(this.btnKaydet);
            this.pnlAlt.Controls.Add(this.btnYeni);
            this.pnlAlt.Controls.Add(this.txtAciklama);
            this.pnlAlt.Controls.Add(this.lblAciklama);
            this.pnlAlt.Controls.Add(this.nudStok);
            this.pnlAlt.Controls.Add(this.lblStok);
            this.pnlAlt.Controls.Add(this.nudFiyat);
            this.pnlAlt.Controls.Add(this.lblFiyat);
            this.pnlAlt.Controls.Add(this.cmbTedarikci);
            this.pnlAlt.Controls.Add(this.lblTedarikci);
            this.pnlAlt.Controls.Add(this.cmbMarka);
            this.pnlAlt.Controls.Add(this.lblMarka);
            this.pnlAlt.Controls.Add(this.cmbKategori);
            this.pnlAlt.Controls.Add(this.lblKategori);
            this.pnlAlt.Controls.Add(this.txtUrunAdi);
            this.pnlAlt.Controls.Add(this.lblUrunAdi);
            this.pnlAlt.Controls.Add(this.lblFormBaslik);
            this.pnlAlt.Dock = System.Windows.Forms.DockStyle.Bottom;
            this.pnlAlt.Location = new System.Drawing.Point(0, 380);
            this.pnlAlt.Name = "pnlAlt";
            this.pnlAlt.Size = new System.Drawing.Size(1000, 220);
            this.pnlAlt.TabIndex = 1;
            //
            // lblIpucu
            //
            this.lblIpucu.AutoSize = true;
            this.lblIpucu.ForeColor = System.Drawing.Color.FromArgb(96, 125, 139);
            this.lblIpucu.Location = new System.Drawing.Point(404, 173);
            this.lblIpucu.Name = "lblIpucu";
            this.lblIpucu.Size = new System.Drawing.Size(420, 15);
            this.lblIpucu.TabIndex = 18;
            this.lblIpucu.Text = "Mevcut stok bu ekrandan değişmez; sipariş ve stok hareketleriyle güncellenir.";
            //
            // btnSil
            //
            this.btnSil.BackColor = System.Drawing.Color.FromArgb(198, 40, 40);
            this.btnSil.Cursor = System.Windows.Forms.Cursors.Hand;
            this.btnSil.Enabled = false;
            this.btnSil.FlatAppearance.BorderSize = 0;
            this.btnSil.FlatStyle = System.Windows.Forms.FlatStyle.Flat;
            this.btnSil.ForeColor = System.Drawing.Color.White;
            this.btnSil.Location = new System.Drawing.Point(286, 164);
            this.btnSil.Name = "btnSil";
            this.btnSil.Size = new System.Drawing.Size(100, 34);
            this.btnSil.TabIndex = 9;
            this.btnSil.Text = "Sil";
            this.btnSil.UseVisualStyleBackColor = false;
            this.btnSil.Click += new System.EventHandler(this.btnSil_Click);
            //
            // btnKaydet
            //
            this.btnKaydet.BackColor = System.Drawing.Color.FromArgb(0, 121, 107);
            this.btnKaydet.Cursor = System.Windows.Forms.Cursors.Hand;
            this.btnKaydet.FlatAppearance.BorderSize = 0;
            this.btnKaydet.FlatStyle = System.Windows.Forms.FlatStyle.Flat;
            this.btnKaydet.ForeColor = System.Drawing.Color.White;
            this.btnKaydet.Location = new System.Drawing.Point(156, 164);
            this.btnKaydet.Name = "btnKaydet";
            this.btnKaydet.Size = new System.Drawing.Size(120, 34);
            this.btnKaydet.TabIndex = 8;
            this.btnKaydet.Text = "Ekle";
            this.btnKaydet.UseVisualStyleBackColor = false;
            this.btnKaydet.Click += new System.EventHandler(this.btnKaydet_Click);
            //
            // btnYeni
            //
            this.btnYeni.BackColor = System.Drawing.Color.FromArgb(96, 125, 139);
            this.btnYeni.Cursor = System.Windows.Forms.Cursors.Hand;
            this.btnYeni.FlatAppearance.BorderSize = 0;
            this.btnYeni.FlatStyle = System.Windows.Forms.FlatStyle.Flat;
            this.btnYeni.ForeColor = System.Drawing.Color.White;
            this.btnYeni.Location = new System.Drawing.Point(16, 164);
            this.btnYeni.Name = "btnYeni";
            this.btnYeni.Size = new System.Drawing.Size(130, 34);
            this.btnYeni.TabIndex = 7;
            this.btnYeni.Text = "Yeni / Temizle";
            this.btnYeni.UseVisualStyleBackColor = false;
            this.btnYeni.Click += new System.EventHandler(this.btnYeni_Click);
            //
            // txtAciklama
            //
            this.txtAciklama.Location = new System.Drawing.Point(308, 120);
            this.txtAciklama.MaxLength = 500;
            this.txtAciklama.Name = "txtAciklama";
            this.txtAciklama.Size = new System.Drawing.Size(676, 23);
            this.txtAciklama.TabIndex = 6;
            //
            // lblAciklama
            //
            this.lblAciklama.AutoSize = true;
            this.lblAciklama.Location = new System.Drawing.Point(308, 100);
            this.lblAciklama.Name = "lblAciklama";
            this.lblAciklama.Size = new System.Drawing.Size(55, 15);
            this.lblAciklama.TabIndex = 17;
            this.lblAciklama.Text = "Açıklama";
            //
            // nudStok
            //
            this.nudStok.Location = new System.Drawing.Point(162, 120);
            this.nudStok.Maximum = new decimal(new int[] {
            1000000,
            0,
            0,
            0});
            this.nudStok.Name = "nudStok";
            this.nudStok.Size = new System.Drawing.Size(130, 23);
            this.nudStok.TabIndex = 5;
            //
            // lblStok
            //
            this.lblStok.AutoSize = true;
            this.lblStok.Location = new System.Drawing.Point(162, 100);
            this.lblStok.Name = "lblStok";
            this.lblStok.Size = new System.Drawing.Size(92, 15);
            this.lblStok.TabIndex = 16;
            this.lblStok.Text = "Başlangıç stoğu";
            //
            // nudFiyat
            //
            this.nudFiyat.DecimalPlaces = 2;
            this.nudFiyat.Increment = new decimal(new int[] {
            100,
            0,
            0,
            0});
            this.nudFiyat.Location = new System.Drawing.Point(16, 120);
            this.nudFiyat.Maximum = new decimal(new int[] {
            99999999,
            0,
            0,
            0});
            this.nudFiyat.Name = "nudFiyat";
            this.nudFiyat.Size = new System.Drawing.Size(130, 23);
            this.nudFiyat.TabIndex = 4;
            this.nudFiyat.ThousandsSeparator = true;
            //
            // lblFiyat
            //
            this.lblFiyat.AutoSize = true;
            this.lblFiyat.Location = new System.Drawing.Point(16, 100);
            this.lblFiyat.Name = "lblFiyat";
            this.lblFiyat.Size = new System.Drawing.Size(58, 15);
            this.lblFiyat.TabIndex = 15;
            this.lblFiyat.Text = "Fiyat (TL)";
            //
            // cmbTedarikci
            //
            this.cmbTedarikci.DropDownStyle = System.Windows.Forms.ComboBoxStyle.DropDownList;
            this.cmbTedarikci.FormattingEnabled = true;
            this.cmbTedarikci.Location = new System.Drawing.Point(754, 64);
            this.cmbTedarikci.Name = "cmbTedarikci";
            this.cmbTedarikci.Size = new System.Drawing.Size(230, 23);
            this.cmbTedarikci.TabIndex = 3;
            //
            // lblTedarikci
            //
            this.lblTedarikci.AutoSize = true;
            this.lblTedarikci.Location = new System.Drawing.Point(754, 44);
            this.lblTedarikci.Name = "lblTedarikci";
            this.lblTedarikci.Size = new System.Drawing.Size(58, 15);
            this.lblTedarikci.TabIndex = 14;
            this.lblTedarikci.Text = "Tedarikçi";
            //
            // cmbMarka
            //
            this.cmbMarka.DropDownStyle = System.Windows.Forms.ComboBoxStyle.DropDownList;
            this.cmbMarka.FormattingEnabled = true;
            this.cmbMarka.Location = new System.Drawing.Point(568, 64);
            this.cmbMarka.Name = "cmbMarka";
            this.cmbMarka.Size = new System.Drawing.Size(170, 23);
            this.cmbMarka.TabIndex = 2;
            //
            // lblMarka
            //
            this.lblMarka.AutoSize = true;
            this.lblMarka.Location = new System.Drawing.Point(568, 44);
            this.lblMarka.Name = "lblMarka";
            this.lblMarka.Size = new System.Drawing.Size(38, 15);
            this.lblMarka.TabIndex = 13;
            this.lblMarka.Text = "Marka";
            //
            // cmbKategori
            //
            this.cmbKategori.DropDownStyle = System.Windows.Forms.ComboBoxStyle.DropDownList;
            this.cmbKategori.FormattingEnabled = true;
            this.cmbKategori.Location = new System.Drawing.Point(362, 64);
            this.cmbKategori.Name = "cmbKategori";
            this.cmbKategori.Size = new System.Drawing.Size(190, 23);
            this.cmbKategori.TabIndex = 1;
            //
            // lblKategori
            //
            this.lblKategori.AutoSize = true;
            this.lblKategori.Location = new System.Drawing.Point(362, 44);
            this.lblKategori.Name = "lblKategori";
            this.lblKategori.Size = new System.Drawing.Size(52, 15);
            this.lblKategori.TabIndex = 12;
            this.lblKategori.Text = "Kategori";
            //
            // txtUrunAdi
            //
            this.txtUrunAdi.Location = new System.Drawing.Point(16, 64);
            this.txtUrunAdi.MaxLength = 100;
            this.txtUrunAdi.Name = "txtUrunAdi";
            this.txtUrunAdi.Size = new System.Drawing.Size(330, 23);
            this.txtUrunAdi.TabIndex = 0;
            //
            // lblUrunAdi
            //
            this.lblUrunAdi.AutoSize = true;
            this.lblUrunAdi.Location = new System.Drawing.Point(16, 44);
            this.lblUrunAdi.Name = "lblUrunAdi";
            this.lblUrunAdi.Size = new System.Drawing.Size(54, 15);
            this.lblUrunAdi.TabIndex = 11;
            this.lblUrunAdi.Text = "Ürün adı";
            //
            // lblFormBaslik
            //
            this.lblFormBaslik.AutoSize = true;
            this.lblFormBaslik.Font = new System.Drawing.Font("Segoe UI", 11F, System.Drawing.FontStyle.Bold);
            this.lblFormBaslik.ForeColor = System.Drawing.Color.FromArgb(38, 50, 56);
            this.lblFormBaslik.Location = new System.Drawing.Point(14, 12);
            this.lblFormBaslik.Name = "lblFormBaslik";
            this.lblFormBaslik.Size = new System.Drawing.Size(76, 20);
            this.lblFormBaslik.TabIndex = 10;
            this.lblFormBaslik.Text = "Yeni ürün";
            //
            // dgvUrunler
            //
            this.dgvUrunler.AllowUserToAddRows = false;
            this.dgvUrunler.AllowUserToDeleteRows = false;
            this.dgvUrunler.AllowUserToResizeRows = false;
            this.dgvUrunler.AutoSizeColumnsMode = System.Windows.Forms.DataGridViewAutoSizeColumnsMode.Fill;
            this.dgvUrunler.BackgroundColor = System.Drawing.Color.White;
            this.dgvUrunler.BorderStyle = System.Windows.Forms.BorderStyle.None;
            this.dgvUrunler.ColumnHeadersHeightSizeMode = System.Windows.Forms.DataGridViewColumnHeadersHeightSizeMode.AutoSize;
            this.dgvUrunler.Dock = System.Windows.Forms.DockStyle.Fill;
            this.dgvUrunler.Location = new System.Drawing.Point(0, 56);
            this.dgvUrunler.MultiSelect = false;
            this.dgvUrunler.Name = "dgvUrunler";
            this.dgvUrunler.ReadOnly = true;
            this.dgvUrunler.RowHeadersVisible = false;
            this.dgvUrunler.SelectionMode = System.Windows.Forms.DataGridViewSelectionMode.FullRowSelect;
            this.dgvUrunler.Size = new System.Drawing.Size(1000, 324);
            this.dgvUrunler.TabIndex = 0;
            this.dgvUrunler.SelectionChanged += new System.EventHandler(this.dgvUrunler_SelectionChanged);
            //
            // UrunPanel
            //
            this.AutoScaleDimensions = new System.Drawing.SizeF(7F, 15F);
            this.AutoScaleMode = System.Windows.Forms.AutoScaleMode.Font;
            this.Controls.Add(this.dgvUrunler);
            this.Controls.Add(this.pnlAlt);
            this.Controls.Add(this.pnlUst);
            this.Name = "UrunPanel";
            this.Size = new System.Drawing.Size(1000, 600);
            this.Load += new System.EventHandler(this.UrunPanel_Load);
            this.pnlUst.ResumeLayout(false);
            this.pnlUst.PerformLayout();
            this.pnlAlt.ResumeLayout(false);
            this.pnlAlt.PerformLayout();
            ((System.ComponentModel.ISupportInitialize)(this.nudStok)).EndInit();
            ((System.ComponentModel.ISupportInitialize)(this.nudFiyat)).EndInit();
            ((System.ComponentModel.ISupportInitialize)(this.dgvUrunler)).EndInit();
            this.ResumeLayout(false);

        }

        #endregion

        private System.Windows.Forms.Panel pnlUst;
        private System.Windows.Forms.Label lblSayi;
        private System.Windows.Forms.Button btnTumu;
        private System.Windows.Forms.Button btnAra;
        private System.Windows.Forms.ComboBox cmbFiltre;
        private System.Windows.Forms.Label lblFiltre;
        private System.Windows.Forms.TextBox txtAra;
        private System.Windows.Forms.Label lblAra;
        private System.Windows.Forms.Panel pnlAlt;
        private System.Windows.Forms.Label lblIpucu;
        private System.Windows.Forms.Button btnSil;
        private System.Windows.Forms.Button btnKaydet;
        private System.Windows.Forms.Button btnYeni;
        private System.Windows.Forms.TextBox txtAciklama;
        private System.Windows.Forms.Label lblAciklama;
        private System.Windows.Forms.NumericUpDown nudStok;
        private System.Windows.Forms.Label lblStok;
        private System.Windows.Forms.NumericUpDown nudFiyat;
        private System.Windows.Forms.Label lblFiyat;
        private System.Windows.Forms.ComboBox cmbTedarikci;
        private System.Windows.Forms.Label lblTedarikci;
        private System.Windows.Forms.ComboBox cmbMarka;
        private System.Windows.Forms.Label lblMarka;
        private System.Windows.Forms.ComboBox cmbKategori;
        private System.Windows.Forms.Label lblKategori;
        private System.Windows.Forms.TextBox txtUrunAdi;
        private System.Windows.Forms.Label lblUrunAdi;
        private System.Windows.Forms.Label lblFormBaslik;
        private System.Windows.Forms.DataGridView dgvUrunler;
    }
}
