namespace CaganMusic
{
    partial class YeniSiparisForm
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

        #region Windows Form Designer generated code

        /// <summary>
        /// Tasarımcı desteği için gerekli metot - bu metodun içeriğini
        /// kod düzenleyicisi ile değiştirmeyin.
        /// </summary>
        private void InitializeComponent()
        {
            this.pnlBaslik = new System.Windows.Forms.Panel();
            this.lblBaslik = new System.Windows.Forms.Label();
            this.lblMusteri = new System.Windows.Forms.Label();
            this.cmbMusteri = new System.Windows.Forms.ComboBox();
            this.lblPersonel = new System.Windows.Forms.Label();
            this.cmbPersonel = new System.Windows.Forms.ComboBox();
            this.lblAdres = new System.Windows.Forms.Label();
            this.cmbAdres = new System.Windows.Forms.ComboBox();
            this.lblOdeme = new System.Windows.Forms.Label();
            this.cmbOdeme = new System.Windows.Forms.ComboBox();
            this.lblTaksit = new System.Windows.Forms.Label();
            this.nudTaksit = new System.Windows.Forms.NumericUpDown();
            this.lblTaksitNot = new System.Windows.Forms.Label();
            this.lblUrun = new System.Windows.Forms.Label();
            this.cmbUrun = new System.Windows.Forms.ComboBox();
            this.lblAdet = new System.Windows.Forms.Label();
            this.nudAdet = new System.Windows.Forms.NumericUpDown();
            this.btnSepeteEkle = new System.Windows.Forms.Button();
            this.lblSepet = new System.Windows.Forms.Label();
            this.dgvSepet = new System.Windows.Forms.DataGridView();
            this.btnCikar = new System.Windows.Forms.Button();
            this.btnBosalt = new System.Windows.Forms.Button();
            this.lblToplam = new System.Windows.Forms.Label();
            this.pnlAlt = new System.Windows.Forms.Panel();
            this.lblNot = new System.Windows.Forms.Label();
            this.btnOlustur = new System.Windows.Forms.Button();
            this.btnVazgec = new System.Windows.Forms.Button();
            this.pnlBaslik.SuspendLayout();
            ((System.ComponentModel.ISupportInitialize)(this.nudTaksit)).BeginInit();
            ((System.ComponentModel.ISupportInitialize)(this.nudAdet)).BeginInit();
            ((System.ComponentModel.ISupportInitialize)(this.dgvSepet)).BeginInit();
            this.pnlAlt.SuspendLayout();
            this.SuspendLayout();
            //
            // pnlBaslik
            //
            this.pnlBaslik.BackColor = System.Drawing.Color.FromArgb(38, 50, 56);
            this.pnlBaslik.Controls.Add(this.lblBaslik);
            this.pnlBaslik.Dock = System.Windows.Forms.DockStyle.Top;
            this.pnlBaslik.Location = new System.Drawing.Point(0, 0);
            this.pnlBaslik.Name = "pnlBaslik";
            this.pnlBaslik.Size = new System.Drawing.Size(900, 52);
            this.pnlBaslik.TabIndex = 30;
            //
            // lblBaslik
            //
            this.lblBaslik.AutoSize = true;
            this.lblBaslik.Font = new System.Drawing.Font("Segoe UI", 14F, System.Drawing.FontStyle.Bold);
            this.lblBaslik.ForeColor = System.Drawing.Color.White;
            this.lblBaslik.Location = new System.Drawing.Point(16, 12);
            this.lblBaslik.Name = "lblBaslik";
            this.lblBaslik.Size = new System.Drawing.Size(121, 25);
            this.lblBaslik.TabIndex = 0;
            this.lblBaslik.Text = "Yeni Sipariş";
            //
            // lblMusteri
            //
            this.lblMusteri.AutoSize = true;
            this.lblMusteri.Location = new System.Drawing.Point(16, 68);
            this.lblMusteri.Name = "lblMusteri";
            this.lblMusteri.Size = new System.Drawing.Size(45, 15);
            this.lblMusteri.TabIndex = 20;
            this.lblMusteri.Text = "Müşteri";
            //
            // cmbMusteri
            //
            this.cmbMusteri.DropDownStyle = System.Windows.Forms.ComboBoxStyle.DropDownList;
            this.cmbMusteri.FormattingEnabled = true;
            this.cmbMusteri.Location = new System.Drawing.Point(16, 88);
            this.cmbMusteri.Name = "cmbMusteri";
            this.cmbMusteri.Size = new System.Drawing.Size(300, 23);
            this.cmbMusteri.TabIndex = 0;
            this.cmbMusteri.SelectionChangeCommitted += new System.EventHandler(this.cmbMusteri_SelectionChangeCommitted);
            //
            // lblPersonel
            //
            this.lblPersonel.AutoSize = true;
            this.lblPersonel.Location = new System.Drawing.Point(332, 68);
            this.lblPersonel.Name = "lblPersonel";
            this.lblPersonel.Size = new System.Drawing.Size(98, 15);
            this.lblPersonel.TabIndex = 21;
            this.lblPersonel.Text = "Siparişi alan personel";
            //
            // cmbPersonel
            //
            this.cmbPersonel.DropDownStyle = System.Windows.Forms.ComboBoxStyle.DropDownList;
            this.cmbPersonel.FormattingEnabled = true;
            this.cmbPersonel.Location = new System.Drawing.Point(332, 88);
            this.cmbPersonel.Name = "cmbPersonel";
            this.cmbPersonel.Size = new System.Drawing.Size(220, 23);
            this.cmbPersonel.TabIndex = 1;
            //
            // lblAdres
            //
            this.lblAdres.AutoSize = true;
            this.lblAdres.Location = new System.Drawing.Point(568, 68);
            this.lblAdres.Name = "lblAdres";
            this.lblAdres.Size = new System.Drawing.Size(77, 15);
            this.lblAdres.TabIndex = 22;
            this.lblAdres.Text = "Teslim adresi";
            //
            // cmbAdres
            //
            this.cmbAdres.DropDownStyle = System.Windows.Forms.ComboBoxStyle.DropDownList;
            this.cmbAdres.FormattingEnabled = true;
            this.cmbAdres.Location = new System.Drawing.Point(568, 88);
            this.cmbAdres.Name = "cmbAdres";
            this.cmbAdres.Size = new System.Drawing.Size(316, 23);
            this.cmbAdres.TabIndex = 2;
            //
            // lblOdeme
            //
            this.lblOdeme.AutoSize = true;
            this.lblOdeme.Location = new System.Drawing.Point(16, 124);
            this.lblOdeme.Name = "lblOdeme";
            this.lblOdeme.Size = new System.Drawing.Size(66, 15);
            this.lblOdeme.TabIndex = 23;
            this.lblOdeme.Text = "Ödeme türü";
            //
            // cmbOdeme
            //
            this.cmbOdeme.DropDownStyle = System.Windows.Forms.ComboBoxStyle.DropDownList;
            this.cmbOdeme.FormattingEnabled = true;
            this.cmbOdeme.Location = new System.Drawing.Point(16, 144);
            this.cmbOdeme.Name = "cmbOdeme";
            this.cmbOdeme.Size = new System.Drawing.Size(300, 23);
            this.cmbOdeme.TabIndex = 3;
            this.cmbOdeme.SelectionChangeCommitted += new System.EventHandler(this.cmbOdeme_SelectionChangeCommitted);
            //
            // lblTaksit
            //
            this.lblTaksit.AutoSize = true;
            this.lblTaksit.Location = new System.Drawing.Point(332, 124);
            this.lblTaksit.Name = "lblTaksit";
            this.lblTaksit.Size = new System.Drawing.Size(76, 15);
            this.lblTaksit.TabIndex = 24;
            this.lblTaksit.Text = "Taksit sayısı";
            //
            // nudTaksit
            //
            this.nudTaksit.Location = new System.Drawing.Point(332, 144);
            this.nudTaksit.Maximum = new decimal(new int[] {
            12,
            0,
            0,
            0});
            this.nudTaksit.Minimum = new decimal(new int[] {
            1,
            0,
            0,
            0});
            this.nudTaksit.Name = "nudTaksit";
            this.nudTaksit.Size = new System.Drawing.Size(120, 23);
            this.nudTaksit.TabIndex = 4;
            this.nudTaksit.Value = new decimal(new int[] {
            1,
            0,
            0,
            0});
            //
            // lblTaksitNot
            //
            this.lblTaksitNot.AutoSize = true;
            this.lblTaksitNot.ForeColor = System.Drawing.Color.FromArgb(96, 125, 139);
            this.lblTaksitNot.Location = new System.Drawing.Point(468, 148);
            this.lblTaksitNot.Name = "lblTaksitNot";
            this.lblTaksitNot.Size = new System.Drawing.Size(214, 15);
            this.lblTaksitNot.TabIndex = 25;
            this.lblTaksitNot.Text = "Taksit sadece kredi kartıyla yapılabilir.";
            //
            // lblUrun
            //
            this.lblUrun.AutoSize = true;
            this.lblUrun.Location = new System.Drawing.Point(16, 190);
            this.lblUrun.Name = "lblUrun";
            this.lblUrun.Size = new System.Drawing.Size(60, 15);
            this.lblUrun.TabIndex = 26;
            this.lblUrun.Text = "Ürün ekle";
            //
            // cmbUrun
            //
            this.cmbUrun.DropDownStyle = System.Windows.Forms.ComboBoxStyle.DropDownList;
            this.cmbUrun.FormattingEnabled = true;
            this.cmbUrun.Location = new System.Drawing.Point(16, 210);
            this.cmbUrun.MaxDropDownItems = 16;
            this.cmbUrun.Name = "cmbUrun";
            this.cmbUrun.Size = new System.Drawing.Size(560, 23);
            this.cmbUrun.TabIndex = 5;
            //
            // lblAdet
            //
            this.lblAdet.AutoSize = true;
            this.lblAdet.Location = new System.Drawing.Point(592, 190);
            this.lblAdet.Name = "lblAdet";
            this.lblAdet.Size = new System.Drawing.Size(30, 15);
            this.lblAdet.TabIndex = 27;
            this.lblAdet.Text = "Adet";
            //
            // nudAdet
            //
            this.nudAdet.Location = new System.Drawing.Point(592, 210);
            this.nudAdet.Maximum = new decimal(new int[] {
            1000,
            0,
            0,
            0});
            this.nudAdet.Minimum = new decimal(new int[] {
            1,
            0,
            0,
            0});
            this.nudAdet.Name = "nudAdet";
            this.nudAdet.Size = new System.Drawing.Size(90, 23);
            this.nudAdet.TabIndex = 6;
            this.nudAdet.Value = new decimal(new int[] {
            1,
            0,
            0,
            0});
            //
            // btnSepeteEkle
            //
            this.btnSepeteEkle.BackColor = System.Drawing.Color.FromArgb(0, 121, 107);
            this.btnSepeteEkle.Cursor = System.Windows.Forms.Cursors.Hand;
            this.btnSepeteEkle.FlatAppearance.BorderSize = 0;
            this.btnSepeteEkle.FlatStyle = System.Windows.Forms.FlatStyle.Flat;
            this.btnSepeteEkle.ForeColor = System.Drawing.Color.White;
            this.btnSepeteEkle.Location = new System.Drawing.Point(698, 206);
            this.btnSepeteEkle.Name = "btnSepeteEkle";
            this.btnSepeteEkle.Size = new System.Drawing.Size(186, 30);
            this.btnSepeteEkle.TabIndex = 7;
            this.btnSepeteEkle.Text = "Sepete Ekle";
            this.btnSepeteEkle.UseVisualStyleBackColor = false;
            this.btnSepeteEkle.Click += new System.EventHandler(this.btnSepeteEkle_Click);
            //
            // lblSepet
            //
            this.lblSepet.AutoSize = true;
            this.lblSepet.Font = new System.Drawing.Font("Segoe UI", 11F, System.Drawing.FontStyle.Bold);
            this.lblSepet.ForeColor = System.Drawing.Color.FromArgb(38, 50, 56);
            this.lblSepet.Location = new System.Drawing.Point(14, 250);
            this.lblSepet.Name = "lblSepet";
            this.lblSepet.Size = new System.Drawing.Size(48, 20);
            this.lblSepet.TabIndex = 28;
            this.lblSepet.Text = "Sepet";
            //
            // dgvSepet
            //
            this.dgvSepet.AllowUserToAddRows = false;
            this.dgvSepet.AllowUserToDeleteRows = false;
            this.dgvSepet.AllowUserToResizeRows = false;
            this.dgvSepet.AutoSizeColumnsMode = System.Windows.Forms.DataGridViewAutoSizeColumnsMode.Fill;
            this.dgvSepet.BackgroundColor = System.Drawing.Color.White;
            this.dgvSepet.ColumnHeadersHeightSizeMode = System.Windows.Forms.DataGridViewColumnHeadersHeightSizeMode.AutoSize;
            this.dgvSepet.Location = new System.Drawing.Point(16, 278);
            this.dgvSepet.MultiSelect = false;
            this.dgvSepet.Name = "dgvSepet";
            this.dgvSepet.ReadOnly = true;
            this.dgvSepet.RowHeadersVisible = false;
            this.dgvSepet.SelectionMode = System.Windows.Forms.DataGridViewSelectionMode.FullRowSelect;
            this.dgvSepet.Size = new System.Drawing.Size(868, 212);
            this.dgvSepet.TabIndex = 8;
            //
            // btnCikar
            //
            this.btnCikar.BackColor = System.Drawing.Color.FromArgb(96, 125, 139);
            this.btnCikar.Cursor = System.Windows.Forms.Cursors.Hand;
            this.btnCikar.FlatAppearance.BorderSize = 0;
            this.btnCikar.FlatStyle = System.Windows.Forms.FlatStyle.Flat;
            this.btnCikar.ForeColor = System.Drawing.Color.White;
            this.btnCikar.Location = new System.Drawing.Point(16, 498);
            this.btnCikar.Name = "btnCikar";
            this.btnCikar.Size = new System.Drawing.Size(140, 30);
            this.btnCikar.TabIndex = 9;
            this.btnCikar.Text = "Seçileni Çıkar";
            this.btnCikar.UseVisualStyleBackColor = false;
            this.btnCikar.Click += new System.EventHandler(this.btnCikar_Click);
            //
            // btnBosalt
            //
            this.btnBosalt.BackColor = System.Drawing.Color.FromArgb(96, 125, 139);
            this.btnBosalt.Cursor = System.Windows.Forms.Cursors.Hand;
            this.btnBosalt.FlatAppearance.BorderSize = 0;
            this.btnBosalt.FlatStyle = System.Windows.Forms.FlatStyle.Flat;
            this.btnBosalt.ForeColor = System.Drawing.Color.White;
            this.btnBosalt.Location = new System.Drawing.Point(166, 498);
            this.btnBosalt.Name = "btnBosalt";
            this.btnBosalt.Size = new System.Drawing.Size(130, 30);
            this.btnBosalt.TabIndex = 10;
            this.btnBosalt.Text = "Sepeti Boşalt";
            this.btnBosalt.UseVisualStyleBackColor = false;
            this.btnBosalt.Click += new System.EventHandler(this.btnBosalt_Click);
            //
            // lblToplam
            //
            this.lblToplam.Font = new System.Drawing.Font("Segoe UI", 11F, System.Drawing.FontStyle.Bold);
            this.lblToplam.ForeColor = System.Drawing.Color.FromArgb(38, 50, 56);
            this.lblToplam.Location = new System.Drawing.Point(400, 502);
            this.lblToplam.Name = "lblToplam";
            this.lblToplam.Size = new System.Drawing.Size(484, 24);
            this.lblToplam.TabIndex = 29;
            this.lblToplam.Text = "Toplam: 0,00 TL";
            this.lblToplam.TextAlign = System.Drawing.ContentAlignment.MiddleRight;
            //
            // pnlAlt
            //
            this.pnlAlt.BackColor = System.Drawing.Color.FromArgb(245, 247, 248);
            this.pnlAlt.Controls.Add(this.lblNot);
            this.pnlAlt.Controls.Add(this.btnOlustur);
            this.pnlAlt.Controls.Add(this.btnVazgec);
            this.pnlAlt.Dock = System.Windows.Forms.DockStyle.Bottom;
            this.pnlAlt.Location = new System.Drawing.Point(0, 536);
            this.pnlAlt.Name = "pnlAlt";
            this.pnlAlt.Size = new System.Drawing.Size(900, 64);
            this.pnlAlt.TabIndex = 31;
            //
            // lblNot
            //
            this.lblNot.ForeColor = System.Drawing.Color.FromArgb(96, 125, 139);
            this.lblNot.Location = new System.Drawing.Point(16, 10);
            this.lblNot.Name = "lblNot";
            this.lblNot.Size = new System.Drawing.Size(560, 44);
            this.lblNot.TabIndex = 2;
            this.lblNot.Text = "Birim fiyat, siparişin oluşturulduğu andaki ürün fiyatından alınır. Kesin tutarı veritabanı hesaplar; stok yetmezse sipariş hiç kaydedilmez.";
            //
            // btnOlustur
            //
            this.btnOlustur.BackColor = System.Drawing.Color.FromArgb(0, 121, 107);
            this.btnOlustur.Cursor = System.Windows.Forms.Cursors.Hand;
            this.btnOlustur.FlatAppearance.BorderSize = 0;
            this.btnOlustur.FlatStyle = System.Windows.Forms.FlatStyle.Flat;
            this.btnOlustur.ForeColor = System.Drawing.Color.White;
            this.btnOlustur.Location = new System.Drawing.Point(594, 14);
            this.btnOlustur.Name = "btnOlustur";
            this.btnOlustur.Size = new System.Drawing.Size(170, 36);
            this.btnOlustur.TabIndex = 0;
            this.btnOlustur.Text = "Siparişi Oluştur";
            this.btnOlustur.UseVisualStyleBackColor = false;
            this.btnOlustur.Click += new System.EventHandler(this.btnOlustur_Click);
            //
            // btnVazgec
            //
            this.btnVazgec.BackColor = System.Drawing.Color.FromArgb(96, 125, 139);
            this.btnVazgec.Cursor = System.Windows.Forms.Cursors.Hand;
            this.btnVazgec.DialogResult = System.Windows.Forms.DialogResult.Cancel;
            this.btnVazgec.FlatAppearance.BorderSize = 0;
            this.btnVazgec.FlatStyle = System.Windows.Forms.FlatStyle.Flat;
            this.btnVazgec.ForeColor = System.Drawing.Color.White;
            this.btnVazgec.Location = new System.Drawing.Point(774, 14);
            this.btnVazgec.Name = "btnVazgec";
            this.btnVazgec.Size = new System.Drawing.Size(110, 36);
            this.btnVazgec.TabIndex = 1;
            this.btnVazgec.Text = "Vazgeç";
            this.btnVazgec.UseVisualStyleBackColor = false;
            //
            // YeniSiparisForm
            //
            this.AutoScaleDimensions = new System.Drawing.SizeF(7F, 15F);
            this.AutoScaleMode = System.Windows.Forms.AutoScaleMode.Font;
            this.CancelButton = this.btnVazgec;
            this.ClientSize = new System.Drawing.Size(900, 600);
            this.Controls.Add(this.lblToplam);
            this.Controls.Add(this.btnBosalt);
            this.Controls.Add(this.btnCikar);
            this.Controls.Add(this.dgvSepet);
            this.Controls.Add(this.lblSepet);
            this.Controls.Add(this.btnSepeteEkle);
            this.Controls.Add(this.nudAdet);
            this.Controls.Add(this.lblAdet);
            this.Controls.Add(this.cmbUrun);
            this.Controls.Add(this.lblUrun);
            this.Controls.Add(this.lblTaksitNot);
            this.Controls.Add(this.nudTaksit);
            this.Controls.Add(this.lblTaksit);
            this.Controls.Add(this.cmbOdeme);
            this.Controls.Add(this.lblOdeme);
            this.Controls.Add(this.cmbAdres);
            this.Controls.Add(this.lblAdres);
            this.Controls.Add(this.cmbPersonel);
            this.Controls.Add(this.lblPersonel);
            this.Controls.Add(this.cmbMusteri);
            this.Controls.Add(this.lblMusteri);
            this.Controls.Add(this.pnlAlt);
            this.Controls.Add(this.pnlBaslik);
            this.FormBorderStyle = System.Windows.Forms.FormBorderStyle.FixedDialog;
            this.MaximizeBox = false;
            this.MinimizeBox = false;
            this.Name = "YeniSiparisForm";
            this.ShowInTaskbar = false;
            this.StartPosition = System.Windows.Forms.FormStartPosition.CenterParent;
            this.Text = "Yeni Sipariş - Çağan Music";
            this.Load += new System.EventHandler(this.YeniSiparisForm_Load);
            this.pnlBaslik.ResumeLayout(false);
            this.pnlBaslik.PerformLayout();
            ((System.ComponentModel.ISupportInitialize)(this.nudTaksit)).EndInit();
            ((System.ComponentModel.ISupportInitialize)(this.nudAdet)).EndInit();
            ((System.ComponentModel.ISupportInitialize)(this.dgvSepet)).EndInit();
            this.pnlAlt.ResumeLayout(false);
            this.ResumeLayout(false);
            this.PerformLayout();

        }

        #endregion

        private System.Windows.Forms.Panel pnlBaslik;
        private System.Windows.Forms.Label lblBaslik;
        private System.Windows.Forms.Label lblMusteri;
        private System.Windows.Forms.ComboBox cmbMusteri;
        private System.Windows.Forms.Label lblPersonel;
        private System.Windows.Forms.ComboBox cmbPersonel;
        private System.Windows.Forms.Label lblAdres;
        private System.Windows.Forms.ComboBox cmbAdres;
        private System.Windows.Forms.Label lblOdeme;
        private System.Windows.Forms.ComboBox cmbOdeme;
        private System.Windows.Forms.Label lblTaksit;
        private System.Windows.Forms.NumericUpDown nudTaksit;
        private System.Windows.Forms.Label lblTaksitNot;
        private System.Windows.Forms.Label lblUrun;
        private System.Windows.Forms.ComboBox cmbUrun;
        private System.Windows.Forms.Label lblAdet;
        private System.Windows.Forms.NumericUpDown nudAdet;
        private System.Windows.Forms.Button btnSepeteEkle;
        private System.Windows.Forms.Label lblSepet;
        private System.Windows.Forms.DataGridView dgvSepet;
        private System.Windows.Forms.Button btnCikar;
        private System.Windows.Forms.Button btnBosalt;
        private System.Windows.Forms.Label lblToplam;
        private System.Windows.Forms.Panel pnlAlt;
        private System.Windows.Forms.Label lblNot;
        private System.Windows.Forms.Button btnOlustur;
        private System.Windows.Forms.Button btnVazgec;
    }
}
