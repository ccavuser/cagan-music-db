namespace CaganMusic
{
    partial class MusteriPanel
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
            this.txtAra = new System.Windows.Forms.TextBox();
            this.lblAra = new System.Windows.Forms.Label();
            this.pnlAlt = new System.Windows.Forms.Panel();
            this.lblIpucu = new System.Windows.Forms.Label();
            this.btnSil = new System.Windows.Forms.Button();
            this.btnKaydet = new System.Windows.Forms.Button();
            this.btnYeni = new System.Windows.Forms.Button();
            this.txtTelefon = new System.Windows.Forms.TextBox();
            this.lblTelefon = new System.Windows.Forms.Label();
            this.txtEmail = new System.Windows.Forms.TextBox();
            this.lblEmail = new System.Windows.Forms.Label();
            this.txtSoyad = new System.Windows.Forms.TextBox();
            this.lblSoyad = new System.Windows.Forms.Label();
            this.txtAd = new System.Windows.Forms.TextBox();
            this.lblAd = new System.Windows.Forms.Label();
            this.lblFormBaslik = new System.Windows.Forms.Label();
            this.dgvMusteriler = new System.Windows.Forms.DataGridView();
            this.pnlUst.SuspendLayout();
            this.pnlAlt.SuspendLayout();
            ((System.ComponentModel.ISupportInitialize)(this.dgvMusteriler)).BeginInit();
            this.SuspendLayout();
            //
            // pnlUst
            //
            this.pnlUst.BackColor = System.Drawing.Color.White;
            this.pnlUst.Controls.Add(this.lblSayi);
            this.pnlUst.Controls.Add(this.btnTumu);
            this.pnlUst.Controls.Add(this.btnAra);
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
            this.lblSayi.Location = new System.Drawing.Point(780, 20);
            this.lblSayi.Name = "lblSayi";
            this.lblSayi.Size = new System.Drawing.Size(204, 20);
            this.lblSayi.TabIndex = 4;
            this.lblSayi.Text = "0 müşteri";
            this.lblSayi.TextAlign = System.Drawing.ContentAlignment.MiddleRight;
            //
            // btnTumu
            //
            this.btnTumu.BackColor = System.Drawing.Color.FromArgb(96, 125, 139);
            this.btnTumu.Cursor = System.Windows.Forms.Cursors.Hand;
            this.btnTumu.FlatAppearance.BorderSize = 0;
            this.btnTumu.FlatStyle = System.Windows.Forms.FlatStyle.Flat;
            this.btnTumu.ForeColor = System.Drawing.Color.White;
            this.btnTumu.Location = new System.Drawing.Point(456, 14);
            this.btnTumu.Name = "btnTumu";
            this.btnTumu.Size = new System.Drawing.Size(130, 28);
            this.btnTumu.TabIndex = 2;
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
            this.btnAra.Location = new System.Drawing.Point(366, 14);
            this.btnAra.Name = "btnAra";
            this.btnAra.Size = new System.Drawing.Size(80, 28);
            this.btnAra.TabIndex = 1;
            this.btnAra.Text = "Ara";
            this.btnAra.UseVisualStyleBackColor = false;
            this.btnAra.Click += new System.EventHandler(this.btnAra_Click);
            //
            // txtAra
            //
            this.txtAra.Location = new System.Drawing.Point(56, 16);
            this.txtAra.Name = "txtAra";
            this.txtAra.PlaceholderText = "Ad, soyad veya e-posta yazın";
            this.txtAra.Size = new System.Drawing.Size(300, 23);
            this.txtAra.TabIndex = 0;
            this.txtAra.KeyDown += new System.Windows.Forms.KeyEventHandler(this.txtAra_KeyDown);
            //
            // lblAra
            //
            this.lblAra.AutoSize = true;
            this.lblAra.Location = new System.Drawing.Point(16, 20);
            this.lblAra.Name = "lblAra";
            this.lblAra.Size = new System.Drawing.Size(28, 15);
            this.lblAra.TabIndex = 3;
            this.lblAra.Text = "Ara:";
            //
            // pnlAlt
            //
            this.pnlAlt.BackColor = System.Drawing.Color.FromArgb(245, 247, 248);
            this.pnlAlt.Controls.Add(this.lblIpucu);
            this.pnlAlt.Controls.Add(this.btnSil);
            this.pnlAlt.Controls.Add(this.btnKaydet);
            this.pnlAlt.Controls.Add(this.btnYeni);
            this.pnlAlt.Controls.Add(this.txtTelefon);
            this.pnlAlt.Controls.Add(this.lblTelefon);
            this.pnlAlt.Controls.Add(this.txtEmail);
            this.pnlAlt.Controls.Add(this.lblEmail);
            this.pnlAlt.Controls.Add(this.txtSoyad);
            this.pnlAlt.Controls.Add(this.lblSoyad);
            this.pnlAlt.Controls.Add(this.txtAd);
            this.pnlAlt.Controls.Add(this.lblAd);
            this.pnlAlt.Controls.Add(this.lblFormBaslik);
            this.pnlAlt.Dock = System.Windows.Forms.DockStyle.Bottom;
            this.pnlAlt.Location = new System.Drawing.Point(0, 440);
            this.pnlAlt.Name = "pnlAlt";
            this.pnlAlt.Size = new System.Drawing.Size(1000, 160);
            this.pnlAlt.TabIndex = 1;
            //
            // lblIpucu
            //
            this.lblIpucu.AutoSize = true;
            this.lblIpucu.ForeColor = System.Drawing.Color.FromArgb(96, 125, 139);
            this.lblIpucu.Location = new System.Drawing.Point(404, 117);
            this.lblIpucu.Name = "lblIpucu";
            this.lblIpucu.Size = new System.Drawing.Size(250, 15);
            this.lblIpucu.TabIndex = 12;
            this.lblIpucu.Text = "Listeden bir müşteri seçince bilgileri buraya gelir.";
            //
            // btnSil
            //
            this.btnSil.BackColor = System.Drawing.Color.FromArgb(198, 40, 40);
            this.btnSil.Cursor = System.Windows.Forms.Cursors.Hand;
            this.btnSil.Enabled = false;
            this.btnSil.FlatAppearance.BorderSize = 0;
            this.btnSil.FlatStyle = System.Windows.Forms.FlatStyle.Flat;
            this.btnSil.ForeColor = System.Drawing.Color.White;
            this.btnSil.Location = new System.Drawing.Point(286, 108);
            this.btnSil.Name = "btnSil";
            this.btnSil.Size = new System.Drawing.Size(100, 34);
            this.btnSil.TabIndex = 6;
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
            this.btnKaydet.Location = new System.Drawing.Point(156, 108);
            this.btnKaydet.Name = "btnKaydet";
            this.btnKaydet.Size = new System.Drawing.Size(120, 34);
            this.btnKaydet.TabIndex = 5;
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
            this.btnYeni.Location = new System.Drawing.Point(16, 108);
            this.btnYeni.Name = "btnYeni";
            this.btnYeni.Size = new System.Drawing.Size(130, 34);
            this.btnYeni.TabIndex = 4;
            this.btnYeni.Text = "Yeni / Temizle";
            this.btnYeni.UseVisualStyleBackColor = false;
            this.btnYeni.Click += new System.EventHandler(this.btnYeni_Click);
            //
            // txtTelefon
            //
            this.txtTelefon.Location = new System.Drawing.Point(724, 66);
            this.txtTelefon.MaxLength = 20;
            this.txtTelefon.Name = "txtTelefon";
            this.txtTelefon.Size = new System.Drawing.Size(160, 23);
            this.txtTelefon.TabIndex = 3;
            //
            // lblTelefon
            //
            this.lblTelefon.AutoSize = true;
            this.lblTelefon.Location = new System.Drawing.Point(724, 46);
            this.lblTelefon.Name = "lblTelefon";
            this.lblTelefon.Size = new System.Drawing.Size(45, 15);
            this.lblTelefon.TabIndex = 11;
            this.lblTelefon.Text = "Telefon";
            //
            // txtEmail
            //
            this.txtEmail.Location = new System.Drawing.Point(448, 66);
            this.txtEmail.MaxLength = 100;
            this.txtEmail.Name = "txtEmail";
            this.txtEmail.Size = new System.Drawing.Size(260, 23);
            this.txtEmail.TabIndex = 2;
            //
            // lblEmail
            //
            this.lblEmail.AutoSize = true;
            this.lblEmail.Location = new System.Drawing.Point(448, 46);
            this.lblEmail.Name = "lblEmail";
            this.lblEmail.Size = new System.Drawing.Size(45, 15);
            this.lblEmail.TabIndex = 10;
            this.lblEmail.Text = "E-posta";
            //
            // txtSoyad
            //
            this.txtSoyad.Location = new System.Drawing.Point(232, 66);
            this.txtSoyad.MaxLength = 50;
            this.txtSoyad.Name = "txtSoyad";
            this.txtSoyad.Size = new System.Drawing.Size(200, 23);
            this.txtSoyad.TabIndex = 1;
            //
            // lblSoyad
            //
            this.lblSoyad.AutoSize = true;
            this.lblSoyad.Location = new System.Drawing.Point(232, 46);
            this.lblSoyad.Name = "lblSoyad";
            this.lblSoyad.Size = new System.Drawing.Size(39, 15);
            this.lblSoyad.TabIndex = 9;
            this.lblSoyad.Text = "Soyad";
            //
            // txtAd
            //
            this.txtAd.Location = new System.Drawing.Point(16, 66);
            this.txtAd.MaxLength = 50;
            this.txtAd.Name = "txtAd";
            this.txtAd.Size = new System.Drawing.Size(200, 23);
            this.txtAd.TabIndex = 0;
            //
            // lblAd
            //
            this.lblAd.AutoSize = true;
            this.lblAd.Location = new System.Drawing.Point(16, 46);
            this.lblAd.Name = "lblAd";
            this.lblAd.Size = new System.Drawing.Size(21, 15);
            this.lblAd.TabIndex = 8;
            this.lblAd.Text = "Ad";
            //
            // lblFormBaslik
            //
            this.lblFormBaslik.AutoSize = true;
            this.lblFormBaslik.Font = new System.Drawing.Font("Segoe UI", 11F, System.Drawing.FontStyle.Bold);
            this.lblFormBaslik.ForeColor = System.Drawing.Color.FromArgb(38, 50, 56);
            this.lblFormBaslik.Location = new System.Drawing.Point(14, 12);
            this.lblFormBaslik.Name = "lblFormBaslik";
            this.lblFormBaslik.Size = new System.Drawing.Size(97, 20);
            this.lblFormBaslik.TabIndex = 7;
            this.lblFormBaslik.Text = "Yeni müşteri";
            //
            // dgvMusteriler
            //
            this.dgvMusteriler.AllowUserToAddRows = false;
            this.dgvMusteriler.AllowUserToDeleteRows = false;
            this.dgvMusteriler.AllowUserToResizeRows = false;
            this.dgvMusteriler.AutoSizeColumnsMode = System.Windows.Forms.DataGridViewAutoSizeColumnsMode.Fill;
            this.dgvMusteriler.BackgroundColor = System.Drawing.Color.White;
            this.dgvMusteriler.BorderStyle = System.Windows.Forms.BorderStyle.None;
            this.dgvMusteriler.ColumnHeadersHeightSizeMode = System.Windows.Forms.DataGridViewColumnHeadersHeightSizeMode.AutoSize;
            this.dgvMusteriler.Dock = System.Windows.Forms.DockStyle.Fill;
            this.dgvMusteriler.Location = new System.Drawing.Point(0, 56);
            this.dgvMusteriler.MultiSelect = false;
            this.dgvMusteriler.Name = "dgvMusteriler";
            this.dgvMusteriler.ReadOnly = true;
            this.dgvMusteriler.RowHeadersVisible = false;
            this.dgvMusteriler.SelectionMode = System.Windows.Forms.DataGridViewSelectionMode.FullRowSelect;
            this.dgvMusteriler.Size = new System.Drawing.Size(1000, 384);
            this.dgvMusteriler.TabIndex = 0;
            this.dgvMusteriler.SelectionChanged += new System.EventHandler(this.dgvMusteriler_SelectionChanged);
            //
            // MusteriPanel
            //
            this.AutoScaleDimensions = new System.Drawing.SizeF(7F, 15F);
            this.AutoScaleMode = System.Windows.Forms.AutoScaleMode.Font;
            this.Controls.Add(this.dgvMusteriler);
            this.Controls.Add(this.pnlAlt);
            this.Controls.Add(this.pnlUst);
            this.Name = "MusteriPanel";
            this.Size = new System.Drawing.Size(1000, 600);
            this.Load += new System.EventHandler(this.MusteriPanel_Load);
            this.pnlUst.ResumeLayout(false);
            this.pnlUst.PerformLayout();
            this.pnlAlt.ResumeLayout(false);
            this.pnlAlt.PerformLayout();
            ((System.ComponentModel.ISupportInitialize)(this.dgvMusteriler)).EndInit();
            this.ResumeLayout(false);

        }

        #endregion

        private System.Windows.Forms.Panel pnlUst;
        private System.Windows.Forms.Label lblSayi;
        private System.Windows.Forms.Button btnTumu;
        private System.Windows.Forms.Button btnAra;
        private System.Windows.Forms.TextBox txtAra;
        private System.Windows.Forms.Label lblAra;
        private System.Windows.Forms.Panel pnlAlt;
        private System.Windows.Forms.Label lblIpucu;
        private System.Windows.Forms.Button btnSil;
        private System.Windows.Forms.Button btnKaydet;
        private System.Windows.Forms.Button btnYeni;
        private System.Windows.Forms.TextBox txtTelefon;
        private System.Windows.Forms.Label lblTelefon;
        private System.Windows.Forms.TextBox txtEmail;
        private System.Windows.Forms.Label lblEmail;
        private System.Windows.Forms.TextBox txtSoyad;
        private System.Windows.Forms.Label lblSoyad;
        private System.Windows.Forms.TextBox txtAd;
        private System.Windows.Forms.Label lblAd;
        private System.Windows.Forms.Label lblFormBaslik;
        private System.Windows.Forms.DataGridView dgvMusteriler;
    }
}
