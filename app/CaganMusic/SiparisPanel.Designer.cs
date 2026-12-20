namespace CaganMusic
{
    partial class SiparisPanel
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
            this.btnYeni = new System.Windows.Forms.Button();
            this.lblSayi = new System.Windows.Forms.Label();
            this.btnTumu = new System.Windows.Forms.Button();
            this.btnYenile = new System.Windows.Forms.Button();
            this.cmbMusteriFiltre = new System.Windows.Forms.ComboBox();
            this.lblMusteriF = new System.Windows.Forms.Label();
            this.cmbDurumFiltre = new System.Windows.Forms.ComboBox();
            this.lblDurumF = new System.Windows.Forms.Label();
            this.pnlAlt = new System.Windows.Forms.Panel();
            this.pnlKalem = new System.Windows.Forms.Panel();
            this.dgvKalemler = new System.Windows.Forms.DataGridView();
            this.lblKalemBaslik = new System.Windows.Forms.Label();
            this.pnlDuzen = new System.Windows.Forms.Panel();
            this.btnSil = new System.Windows.Forms.Button();
            this.btnIptal = new System.Windows.Forms.Button();
            this.btnGuncelle = new System.Windows.Forms.Button();
            this.cmbAdres = new System.Windows.Forms.ComboBox();
            this.lblAdres = new System.Windows.Forms.Label();
            this.cmbDurum = new System.Windows.Forms.ComboBox();
            this.lblDurumD = new System.Windows.Forms.Label();
            this.cmbPersonel = new System.Windows.Forms.ComboBox();
            this.lblPersonel = new System.Windows.Forms.Label();
            this.lblBilgi = new System.Windows.Forms.Label();
            this.lblDuzenBaslik = new System.Windows.Forms.Label();
            this.dgvSiparisler = new System.Windows.Forms.DataGridView();
            this.pnlUst.SuspendLayout();
            this.pnlAlt.SuspendLayout();
            this.pnlKalem.SuspendLayout();
            ((System.ComponentModel.ISupportInitialize)(this.dgvKalemler)).BeginInit();
            this.pnlDuzen.SuspendLayout();
            ((System.ComponentModel.ISupportInitialize)(this.dgvSiparisler)).BeginInit();
            this.SuspendLayout();
            //
            // pnlUst
            //
            this.pnlUst.BackColor = System.Drawing.Color.White;
            this.pnlUst.Controls.Add(this.btnYeni);
            this.pnlUst.Controls.Add(this.lblSayi);
            this.pnlUst.Controls.Add(this.btnTumu);
            this.pnlUst.Controls.Add(this.btnYenile);
            this.pnlUst.Controls.Add(this.cmbMusteriFiltre);
            this.pnlUst.Controls.Add(this.lblMusteriF);
            this.pnlUst.Controls.Add(this.cmbDurumFiltre);
            this.pnlUst.Controls.Add(this.lblDurumF);
            this.pnlUst.Dock = System.Windows.Forms.DockStyle.Top;
            this.pnlUst.Location = new System.Drawing.Point(0, 0);
            this.pnlUst.Name = "pnlUst";
            this.pnlUst.Size = new System.Drawing.Size(1000, 56);
            this.pnlUst.TabIndex = 2;
            //
            // btnYeni
            //
            this.btnYeni.Anchor = ((System.Windows.Forms.AnchorStyles)((System.Windows.Forms.AnchorStyles.Top | System.Windows.Forms.AnchorStyles.Right)));
            this.btnYeni.BackColor = System.Drawing.Color.FromArgb(0, 121, 107);
            this.btnYeni.Cursor = System.Windows.Forms.Cursors.Hand;
            this.btnYeni.FlatAppearance.BorderSize = 0;
            this.btnYeni.FlatStyle = System.Windows.Forms.FlatStyle.Flat;
            this.btnYeni.ForeColor = System.Drawing.Color.White;
            this.btnYeni.Location = new System.Drawing.Point(840, 14);
            this.btnYeni.Name = "btnYeni";
            this.btnYeni.Size = new System.Drawing.Size(144, 28);
            this.btnYeni.TabIndex = 5;
            this.btnYeni.Text = "+ Yeni Sipariş";
            this.btnYeni.UseVisualStyleBackColor = false;
            this.btnYeni.Click += new System.EventHandler(this.btnYeni_Click);
            //
            // lblSayi
            //
            this.lblSayi.Anchor = ((System.Windows.Forms.AnchorStyles)((System.Windows.Forms.AnchorStyles.Top | System.Windows.Forms.AnchorStyles.Right)));
            this.lblSayi.ForeColor = System.Drawing.Color.FromArgb(96, 125, 139);
            this.lblSayi.Location = new System.Drawing.Point(750, 20);
            this.lblSayi.Name = "lblSayi";
            this.lblSayi.Size = new System.Drawing.Size(84, 20);
            this.lblSayi.TabIndex = 7;
            this.lblSayi.Text = "0 sipariş";
            this.lblSayi.TextAlign = System.Drawing.ContentAlignment.MiddleRight;
            //
            // btnTumu
            //
            this.btnTumu.BackColor = System.Drawing.Color.FromArgb(96, 125, 139);
            this.btnTumu.Cursor = System.Windows.Forms.Cursors.Hand;
            this.btnTumu.FlatAppearance.BorderSize = 0;
            this.btnTumu.FlatStyle = System.Windows.Forms.FlatStyle.Flat;
            this.btnTumu.ForeColor = System.Drawing.Color.White;
            this.btnTumu.Location = new System.Drawing.Point(618, 14);
            this.btnTumu.Name = "btnTumu";
            this.btnTumu.Size = new System.Drawing.Size(120, 28);
            this.btnTumu.TabIndex = 4;
            this.btnTumu.Text = "Filtreyi Temizle";
            this.btnTumu.UseVisualStyleBackColor = false;
            this.btnTumu.Click += new System.EventHandler(this.btnTumu_Click);
            //
            // btnYenile
            //
            this.btnYenile.BackColor = System.Drawing.Color.FromArgb(96, 125, 139);
            this.btnYenile.Cursor = System.Windows.Forms.Cursors.Hand;
            this.btnYenile.FlatAppearance.BorderSize = 0;
            this.btnYenile.FlatStyle = System.Windows.Forms.FlatStyle.Flat;
            this.btnYenile.ForeColor = System.Drawing.Color.White;
            this.btnYenile.Location = new System.Drawing.Point(528, 14);
            this.btnYenile.Name = "btnYenile";
            this.btnYenile.Size = new System.Drawing.Size(80, 28);
            this.btnYenile.TabIndex = 3;
            this.btnYenile.Text = "Yenile";
            this.btnYenile.UseVisualStyleBackColor = false;
            this.btnYenile.Click += new System.EventHandler(this.btnYenile_Click);
            //
            // cmbMusteriFiltre
            //
            this.cmbMusteriFiltre.DropDownStyle = System.Windows.Forms.ComboBoxStyle.DropDownList;
            this.cmbMusteriFiltre.FormattingEnabled = true;
            this.cmbMusteriFiltre.Location = new System.Drawing.Point(292, 16);
            this.cmbMusteriFiltre.Name = "cmbMusteriFiltre";
            this.cmbMusteriFiltre.Size = new System.Drawing.Size(220, 23);
            this.cmbMusteriFiltre.TabIndex = 1;
            this.cmbMusteriFiltre.SelectionChangeCommitted += new System.EventHandler(this.cmbMusteriFiltre_SelectionChangeCommitted);
            //
            // lblMusteriF
            //
            this.lblMusteriF.AutoSize = true;
            this.lblMusteriF.Location = new System.Drawing.Point(232, 20);
            this.lblMusteriF.Name = "lblMusteriF";
            this.lblMusteriF.Size = new System.Drawing.Size(51, 15);
            this.lblMusteriF.TabIndex = 6;
            this.lblMusteriF.Text = "Müşteri:";
            //
            // cmbDurumFiltre
            //
            this.cmbDurumFiltre.DropDownStyle = System.Windows.Forms.ComboBoxStyle.DropDownList;
            this.cmbDurumFiltre.FormattingEnabled = true;
            this.cmbDurumFiltre.Location = new System.Drawing.Point(66, 16);
            this.cmbDurumFiltre.Name = "cmbDurumFiltre";
            this.cmbDurumFiltre.Size = new System.Drawing.Size(150, 23);
            this.cmbDurumFiltre.TabIndex = 0;
            this.cmbDurumFiltre.SelectionChangeCommitted += new System.EventHandler(this.cmbDurumFiltre_SelectionChangeCommitted);
            //
            // lblDurumF
            //
            this.lblDurumF.AutoSize = true;
            this.lblDurumF.Location = new System.Drawing.Point(16, 20);
            this.lblDurumF.Name = "lblDurumF";
            this.lblDurumF.Size = new System.Drawing.Size(44, 15);
            this.lblDurumF.TabIndex = 8;
            this.lblDurumF.Text = "Durum:";
            //
            // pnlAlt
            //
            this.pnlAlt.BackColor = System.Drawing.Color.FromArgb(245, 247, 248);
            this.pnlAlt.Controls.Add(this.pnlKalem);
            this.pnlAlt.Controls.Add(this.pnlDuzen);
            this.pnlAlt.Dock = System.Windows.Forms.DockStyle.Bottom;
            this.pnlAlt.Location = new System.Drawing.Point(0, 348);
            this.pnlAlt.Name = "pnlAlt";
            this.pnlAlt.Size = new System.Drawing.Size(1000, 252);
            this.pnlAlt.TabIndex = 1;
            //
            // pnlKalem
            //
            this.pnlKalem.Controls.Add(this.dgvKalemler);
            this.pnlKalem.Controls.Add(this.lblKalemBaslik);
            this.pnlKalem.Dock = System.Windows.Forms.DockStyle.Fill;
            this.pnlKalem.Location = new System.Drawing.Point(0, 0);
            this.pnlKalem.Name = "pnlKalem";
            this.pnlKalem.Size = new System.Drawing.Size(570, 252);
            this.pnlKalem.TabIndex = 0;
            //
            // dgvKalemler
            //
            this.dgvKalemler.AllowUserToAddRows = false;
            this.dgvKalemler.AllowUserToDeleteRows = false;
            this.dgvKalemler.AllowUserToResizeRows = false;
            this.dgvKalemler.Anchor = ((System.Windows.Forms.AnchorStyles)((((System.Windows.Forms.AnchorStyles.Top | System.Windows.Forms.AnchorStyles.Bottom)
            | System.Windows.Forms.AnchorStyles.Left)
            | System.Windows.Forms.AnchorStyles.Right)));
            this.dgvKalemler.AutoSizeColumnsMode = System.Windows.Forms.DataGridViewAutoSizeColumnsMode.Fill;
            this.dgvKalemler.BackgroundColor = System.Drawing.Color.White;
            this.dgvKalemler.ColumnHeadersHeightSizeMode = System.Windows.Forms.DataGridViewColumnHeadersHeightSizeMode.AutoSize;
            this.dgvKalemler.Location = new System.Drawing.Point(14, 40);
            this.dgvKalemler.MultiSelect = false;
            this.dgvKalemler.Name = "dgvKalemler";
            this.dgvKalemler.ReadOnly = true;
            this.dgvKalemler.RowHeadersVisible = false;
            this.dgvKalemler.SelectionMode = System.Windows.Forms.DataGridViewSelectionMode.FullRowSelect;
            this.dgvKalemler.Size = new System.Drawing.Size(542, 198);
            this.dgvKalemler.TabIndex = 1;
            //
            // lblKalemBaslik
            //
            this.lblKalemBaslik.AutoSize = true;
            this.lblKalemBaslik.Font = new System.Drawing.Font("Segoe UI", 11F, System.Drawing.FontStyle.Bold);
            this.lblKalemBaslik.ForeColor = System.Drawing.Color.FromArgb(38, 50, 56);
            this.lblKalemBaslik.Location = new System.Drawing.Point(12, 12);
            this.lblKalemBaslik.Name = "lblKalemBaslik";
            this.lblKalemBaslik.Size = new System.Drawing.Size(131, 20);
            this.lblKalemBaslik.TabIndex = 0;
            this.lblKalemBaslik.Text = "Siparişin ürünleri";
            //
            // pnlDuzen
            //
            this.pnlDuzen.Controls.Add(this.btnSil);
            this.pnlDuzen.Controls.Add(this.btnIptal);
            this.pnlDuzen.Controls.Add(this.btnGuncelle);
            this.pnlDuzen.Controls.Add(this.cmbAdres);
            this.pnlDuzen.Controls.Add(this.lblAdres);
            this.pnlDuzen.Controls.Add(this.cmbDurum);
            this.pnlDuzen.Controls.Add(this.lblDurumD);
            this.pnlDuzen.Controls.Add(this.cmbPersonel);
            this.pnlDuzen.Controls.Add(this.lblPersonel);
            this.pnlDuzen.Controls.Add(this.lblBilgi);
            this.pnlDuzen.Controls.Add(this.lblDuzenBaslik);
            this.pnlDuzen.Dock = System.Windows.Forms.DockStyle.Right;
            this.pnlDuzen.Location = new System.Drawing.Point(570, 0);
            this.pnlDuzen.Name = "pnlDuzen";
            this.pnlDuzen.Size = new System.Drawing.Size(430, 252);
            this.pnlDuzen.TabIndex = 1;
            //
            // btnSil
            //
            this.btnSil.BackColor = System.Drawing.Color.FromArgb(96, 125, 139);
            this.btnSil.Cursor = System.Windows.Forms.Cursors.Hand;
            this.btnSil.Enabled = false;
            this.btnSil.FlatAppearance.BorderSize = 0;
            this.btnSil.FlatStyle = System.Windows.Forms.FlatStyle.Flat;
            this.btnSil.ForeColor = System.Drawing.Color.White;
            this.btnSil.Location = new System.Drawing.Point(294, 204);
            this.btnSil.Name = "btnSil";
            this.btnSil.Size = new System.Drawing.Size(124, 34);
            this.btnSil.TabIndex = 8;
            this.btnSil.Text = "Sil";
            this.btnSil.UseVisualStyleBackColor = false;
            this.btnSil.Click += new System.EventHandler(this.btnSil_Click);
            //
            // btnIptal
            //
            this.btnIptal.BackColor = System.Drawing.Color.FromArgb(198, 40, 40);
            this.btnIptal.Cursor = System.Windows.Forms.Cursors.Hand;
            this.btnIptal.Enabled = false;
            this.btnIptal.FlatAppearance.BorderSize = 0;
            this.btnIptal.FlatStyle = System.Windows.Forms.FlatStyle.Flat;
            this.btnIptal.ForeColor = System.Drawing.Color.White;
            this.btnIptal.Location = new System.Drawing.Point(144, 204);
            this.btnIptal.Name = "btnIptal";
            this.btnIptal.Size = new System.Drawing.Size(140, 34);
            this.btnIptal.TabIndex = 7;
            this.btnIptal.Text = "Siparişi İptal Et";
            this.btnIptal.UseVisualStyleBackColor = false;
            this.btnIptal.Click += new System.EventHandler(this.btnIptal_Click);
            //
            // btnGuncelle
            //
            this.btnGuncelle.BackColor = System.Drawing.Color.FromArgb(0, 121, 107);
            this.btnGuncelle.Cursor = System.Windows.Forms.Cursors.Hand;
            this.btnGuncelle.Enabled = false;
            this.btnGuncelle.FlatAppearance.BorderSize = 0;
            this.btnGuncelle.FlatStyle = System.Windows.Forms.FlatStyle.Flat;
            this.btnGuncelle.ForeColor = System.Drawing.Color.White;
            this.btnGuncelle.Location = new System.Drawing.Point(14, 204);
            this.btnGuncelle.Name = "btnGuncelle";
            this.btnGuncelle.Size = new System.Drawing.Size(120, 34);
            this.btnGuncelle.TabIndex = 6;
            this.btnGuncelle.Text = "Güncelle";
            this.btnGuncelle.UseVisualStyleBackColor = false;
            this.btnGuncelle.Click += new System.EventHandler(this.btnGuncelle_Click);
            //
            // cmbAdres
            //
            this.cmbAdres.DropDownStyle = System.Windows.Forms.ComboBoxStyle.DropDownList;
            this.cmbAdres.Enabled = false;
            this.cmbAdres.FormattingEnabled = true;
            this.cmbAdres.Location = new System.Drawing.Point(14, 166);
            this.cmbAdres.Name = "cmbAdres";
            this.cmbAdres.Size = new System.Drawing.Size(404, 23);
            this.cmbAdres.TabIndex = 5;
            //
            // lblAdres
            //
            this.lblAdres.AutoSize = true;
            this.lblAdres.Location = new System.Drawing.Point(14, 148);
            this.lblAdres.Name = "lblAdres";
            this.lblAdres.Size = new System.Drawing.Size(77, 15);
            this.lblAdres.TabIndex = 14;
            this.lblAdres.Text = "Teslim adresi";
            //
            // cmbDurum
            //
            this.cmbDurum.DropDownStyle = System.Windows.Forms.ComboBoxStyle.DropDownList;
            this.cmbDurum.Enabled = false;
            this.cmbDurum.FormattingEnabled = true;
            this.cmbDurum.Location = new System.Drawing.Point(222, 118);
            this.cmbDurum.Name = "cmbDurum";
            this.cmbDurum.Size = new System.Drawing.Size(196, 23);
            this.cmbDurum.TabIndex = 4;
            //
            // lblDurumD
            //
            this.lblDurumD.AutoSize = true;
            this.lblDurumD.Location = new System.Drawing.Point(222, 100);
            this.lblDurumD.Name = "lblDurumD";
            this.lblDurumD.Size = new System.Drawing.Size(38, 15);
            this.lblDurumD.TabIndex = 13;
            this.lblDurumD.Text = "Durum";
            //
            // cmbPersonel
            //
            this.cmbPersonel.DropDownStyle = System.Windows.Forms.ComboBoxStyle.DropDownList;
            this.cmbPersonel.Enabled = false;
            this.cmbPersonel.FormattingEnabled = true;
            this.cmbPersonel.Location = new System.Drawing.Point(14, 118);
            this.cmbPersonel.Name = "cmbPersonel";
            this.cmbPersonel.Size = new System.Drawing.Size(196, 23);
            this.cmbPersonel.TabIndex = 3;
            //
            // lblPersonel
            //
            this.lblPersonel.AutoSize = true;
            this.lblPersonel.Location = new System.Drawing.Point(14, 100);
            this.lblPersonel.Name = "lblPersonel";
            this.lblPersonel.Size = new System.Drawing.Size(51, 15);
            this.lblPersonel.TabIndex = 12;
            this.lblPersonel.Text = "Personel";
            //
            // lblBilgi
            //
            this.lblBilgi.ForeColor = System.Drawing.Color.FromArgb(38, 50, 56);
            this.lblBilgi.Location = new System.Drawing.Point(14, 40);
            this.lblBilgi.Name = "lblBilgi";
            this.lblBilgi.Size = new System.Drawing.Size(404, 54);
            this.lblBilgi.TabIndex = 2;
            //
            // lblDuzenBaslik
            //
            this.lblDuzenBaslik.AutoSize = true;
            this.lblDuzenBaslik.Font = new System.Drawing.Font("Segoe UI", 11F, System.Drawing.FontStyle.Bold);
            this.lblDuzenBaslik.ForeColor = System.Drawing.Color.FromArgb(38, 50, 56);
            this.lblDuzenBaslik.Location = new System.Drawing.Point(12, 12);
            this.lblDuzenBaslik.Name = "lblDuzenBaslik";
            this.lblDuzenBaslik.Size = new System.Drawing.Size(121, 20);
            this.lblDuzenBaslik.TabIndex = 1;
            this.lblDuzenBaslik.Text = "Bir sipariş seçin";
            //
            // dgvSiparisler
            //
            this.dgvSiparisler.AllowUserToAddRows = false;
            this.dgvSiparisler.AllowUserToDeleteRows = false;
            this.dgvSiparisler.AllowUserToResizeRows = false;
            this.dgvSiparisler.AutoSizeColumnsMode = System.Windows.Forms.DataGridViewAutoSizeColumnsMode.Fill;
            this.dgvSiparisler.BackgroundColor = System.Drawing.Color.White;
            this.dgvSiparisler.BorderStyle = System.Windows.Forms.BorderStyle.None;
            this.dgvSiparisler.ColumnHeadersHeightSizeMode = System.Windows.Forms.DataGridViewColumnHeadersHeightSizeMode.AutoSize;
            this.dgvSiparisler.Dock = System.Windows.Forms.DockStyle.Fill;
            this.dgvSiparisler.Location = new System.Drawing.Point(0, 56);
            this.dgvSiparisler.MultiSelect = false;
            this.dgvSiparisler.Name = "dgvSiparisler";
            this.dgvSiparisler.ReadOnly = true;
            this.dgvSiparisler.RowHeadersVisible = false;
            this.dgvSiparisler.SelectionMode = System.Windows.Forms.DataGridViewSelectionMode.FullRowSelect;
            this.dgvSiparisler.Size = new System.Drawing.Size(1000, 292);
            this.dgvSiparisler.TabIndex = 0;
            this.dgvSiparisler.CellFormatting += new System.Windows.Forms.DataGridViewCellFormattingEventHandler(this.dgvSiparisler_CellFormatting);
            this.dgvSiparisler.SelectionChanged += new System.EventHandler(this.dgvSiparisler_SelectionChanged);
            //
            // SiparisPanel
            //
            this.AutoScaleDimensions = new System.Drawing.SizeF(7F, 15F);
            this.AutoScaleMode = System.Windows.Forms.AutoScaleMode.Font;
            this.Controls.Add(this.dgvSiparisler);
            this.Controls.Add(this.pnlAlt);
            this.Controls.Add(this.pnlUst);
            this.Name = "SiparisPanel";
            this.Size = new System.Drawing.Size(1000, 600);
            this.Load += new System.EventHandler(this.SiparisPanel_Load);
            this.pnlUst.ResumeLayout(false);
            this.pnlUst.PerformLayout();
            this.pnlAlt.ResumeLayout(false);
            this.pnlKalem.ResumeLayout(false);
            this.pnlKalem.PerformLayout();
            ((System.ComponentModel.ISupportInitialize)(this.dgvKalemler)).EndInit();
            this.pnlDuzen.ResumeLayout(false);
            this.pnlDuzen.PerformLayout();
            ((System.ComponentModel.ISupportInitialize)(this.dgvSiparisler)).EndInit();
            this.ResumeLayout(false);

        }

        #endregion

        private System.Windows.Forms.Panel pnlUst;
        private System.Windows.Forms.Button btnYeni;
        private System.Windows.Forms.Label lblSayi;
        private System.Windows.Forms.Button btnTumu;
        private System.Windows.Forms.Button btnYenile;
        private System.Windows.Forms.ComboBox cmbMusteriFiltre;
        private System.Windows.Forms.Label lblMusteriF;
        private System.Windows.Forms.ComboBox cmbDurumFiltre;
        private System.Windows.Forms.Label lblDurumF;
        private System.Windows.Forms.Panel pnlAlt;
        private System.Windows.Forms.Panel pnlKalem;
        private System.Windows.Forms.DataGridView dgvKalemler;
        private System.Windows.Forms.Label lblKalemBaslik;
        private System.Windows.Forms.Panel pnlDuzen;
        private System.Windows.Forms.Button btnSil;
        private System.Windows.Forms.Button btnIptal;
        private System.Windows.Forms.Button btnGuncelle;
        private System.Windows.Forms.ComboBox cmbAdres;
        private System.Windows.Forms.Label lblAdres;
        private System.Windows.Forms.ComboBox cmbDurum;
        private System.Windows.Forms.Label lblDurumD;
        private System.Windows.Forms.ComboBox cmbPersonel;
        private System.Windows.Forms.Label lblPersonel;
        private System.Windows.Forms.Label lblBilgi;
        private System.Windows.Forms.Label lblDuzenBaslik;
        private System.Windows.Forms.DataGridView dgvSiparisler;
    }
}
