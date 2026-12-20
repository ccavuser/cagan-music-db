namespace CaganMusic
{
    partial class RaporPanel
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
            this.flpParametre = new System.Windows.Forms.FlowLayoutPanel();
            this.lblYil = new System.Windows.Forms.Label();
            this.nudYil = new System.Windows.Forms.NumericUpDown();
            this.lblDeger = new System.Windows.Forms.Label();
            this.nudDeger = new System.Windows.Forms.NumericUpDown();
            this.lblUrun = new System.Windows.Forms.Label();
            this.cmbUrun = new System.Windows.Forms.ComboBox();
            this.lblAciklama = new System.Windows.Forms.Label();
            this.lblSayi = new System.Windows.Forms.Label();
            this.btnGoster = new System.Windows.Forms.Button();
            this.cmbRapor = new System.Windows.Forms.ComboBox();
            this.lblRapor = new System.Windows.Forms.Label();
            this.pnlAlt = new System.Windows.Forms.Panel();
            this.lblOzet = new System.Windows.Forms.Label();
            this.dgvRapor = new System.Windows.Forms.DataGridView();
            this.pnlUst.SuspendLayout();
            this.flpParametre.SuspendLayout();
            ((System.ComponentModel.ISupportInitialize)(this.nudYil)).BeginInit();
            ((System.ComponentModel.ISupportInitialize)(this.nudDeger)).BeginInit();
            this.pnlAlt.SuspendLayout();
            ((System.ComponentModel.ISupportInitialize)(this.dgvRapor)).BeginInit();
            this.SuspendLayout();
            //
            // pnlUst
            //
            this.pnlUst.BackColor = System.Drawing.Color.White;
            this.pnlUst.Controls.Add(this.flpParametre);
            this.pnlUst.Controls.Add(this.lblAciklama);
            this.pnlUst.Controls.Add(this.lblSayi);
            this.pnlUst.Controls.Add(this.btnGoster);
            this.pnlUst.Controls.Add(this.cmbRapor);
            this.pnlUst.Controls.Add(this.lblRapor);
            this.pnlUst.Dock = System.Windows.Forms.DockStyle.Top;
            this.pnlUst.Location = new System.Drawing.Point(0, 0);
            this.pnlUst.Name = "pnlUst";
            this.pnlUst.Size = new System.Drawing.Size(1000, 116);
            this.pnlUst.TabIndex = 2;
            //
            // flpParametre
            //
            this.flpParametre.Anchor = ((System.Windows.Forms.AnchorStyles)(((System.Windows.Forms.AnchorStyles.Top | System.Windows.Forms.AnchorStyles.Left) | System.Windows.Forms.AnchorStyles.Right)));
            this.flpParametre.Controls.Add(this.lblYil);
            this.flpParametre.Controls.Add(this.nudYil);
            this.flpParametre.Controls.Add(this.lblDeger);
            this.flpParametre.Controls.Add(this.nudDeger);
            this.flpParametre.Controls.Add(this.lblUrun);
            this.flpParametre.Controls.Add(this.cmbUrun);
            this.flpParametre.Location = new System.Drawing.Point(16, 78);
            this.flpParametre.Name = "flpParametre";
            this.flpParametre.Size = new System.Drawing.Size(968, 30);
            this.flpParametre.TabIndex = 2;
            this.flpParametre.WrapContents = false;
            //
            // lblYil
            //
            this.lblYil.AutoSize = true;
            this.lblYil.Location = new System.Drawing.Point(0, 6);
            this.lblYil.Margin = new System.Windows.Forms.Padding(0, 6, 6, 0);
            this.lblYil.Name = "lblYil";
            this.lblYil.Size = new System.Drawing.Size(88, 15);
            this.lblYil.TabIndex = 0;
            this.lblYil.Text = "Yıl (0 = tümü):";
            //
            // nudYil
            //
            this.nudYil.Location = new System.Drawing.Point(94, 3);
            this.nudYil.Margin = new System.Windows.Forms.Padding(0, 3, 16, 0);
            this.nudYil.Maximum = new decimal(new int[] {
            2100,
            0,
            0,
            0});
            this.nudYil.Name = "nudYil";
            this.nudYil.Size = new System.Drawing.Size(80, 23);
            this.nudYil.TabIndex = 1;
            this.nudYil.Value = new decimal(new int[] {
            2026,
            0,
            0,
            0});
            //
            // lblDeger
            //
            this.lblDeger.AutoSize = true;
            this.lblDeger.Location = new System.Drawing.Point(190, 6);
            this.lblDeger.Margin = new System.Windows.Forms.Padding(0, 6, 6, 0);
            this.lblDeger.Name = "lblDeger";
            this.lblDeger.Size = new System.Drawing.Size(68, 15);
            this.lblDeger.TabIndex = 2;
            this.lblDeger.Text = "Ürün sayısı:";
            //
            // nudDeger
            //
            this.nudDeger.Location = new System.Drawing.Point(264, 3);
            this.nudDeger.Margin = new System.Windows.Forms.Padding(0, 3, 16, 0);
            this.nudDeger.Maximum = new decimal(new int[] {
            100000,
            0,
            0,
            0});
            this.nudDeger.Name = "nudDeger";
            this.nudDeger.Size = new System.Drawing.Size(80, 23);
            this.nudDeger.TabIndex = 3;
            this.nudDeger.Value = new decimal(new int[] {
            5,
            0,
            0,
            0});
            //
            // lblUrun
            //
            this.lblUrun.AutoSize = true;
            this.lblUrun.Location = new System.Drawing.Point(360, 6);
            this.lblUrun.Margin = new System.Windows.Forms.Padding(0, 6, 6, 0);
            this.lblUrun.Name = "lblUrun";
            this.lblUrun.Size = new System.Drawing.Size(36, 15);
            this.lblUrun.TabIndex = 4;
            this.lblUrun.Text = "Ürün:";
            //
            // cmbUrun
            //
            this.cmbUrun.DropDownStyle = System.Windows.Forms.ComboBoxStyle.DropDownList;
            this.cmbUrun.FormattingEnabled = true;
            this.cmbUrun.Location = new System.Drawing.Point(402, 3);
            this.cmbUrun.Margin = new System.Windows.Forms.Padding(0, 3, 0, 0);
            this.cmbUrun.Name = "cmbUrun";
            this.cmbUrun.Size = new System.Drawing.Size(340, 23);
            this.cmbUrun.TabIndex = 5;
            this.cmbUrun.SelectionChangeCommitted += new System.EventHandler(this.cmbUrun_SelectionChangeCommitted);
            //
            // lblAciklama
            //
            this.lblAciklama.Anchor = ((System.Windows.Forms.AnchorStyles)(((System.Windows.Forms.AnchorStyles.Top | System.Windows.Forms.AnchorStyles.Left) | System.Windows.Forms.AnchorStyles.Right)));
            this.lblAciklama.AutoEllipsis = true;
            this.lblAciklama.ForeColor = System.Drawing.Color.FromArgb(96, 125, 139);
            this.lblAciklama.Location = new System.Drawing.Point(16, 52);
            this.lblAciklama.Name = "lblAciklama";
            this.lblAciklama.Size = new System.Drawing.Size(968, 20);
            this.lblAciklama.TabIndex = 5;
            this.lblAciklama.Text = "Bir rapor seçin.";
            this.lblAciklama.TextAlign = System.Drawing.ContentAlignment.MiddleLeft;
            //
            // lblSayi
            //
            this.lblSayi.Anchor = ((System.Windows.Forms.AnchorStyles)((System.Windows.Forms.AnchorStyles.Top | System.Windows.Forms.AnchorStyles.Right)));
            this.lblSayi.ForeColor = System.Drawing.Color.FromArgb(96, 125, 139);
            this.lblSayi.Location = new System.Drawing.Point(850, 20);
            this.lblSayi.Name = "lblSayi";
            this.lblSayi.Size = new System.Drawing.Size(134, 20);
            this.lblSayi.TabIndex = 3;
            this.lblSayi.Text = "0 satır";
            this.lblSayi.TextAlign = System.Drawing.ContentAlignment.MiddleRight;
            //
            // btnGoster
            //
            this.btnGoster.BackColor = System.Drawing.Color.FromArgb(0, 121, 107);
            this.btnGoster.Cursor = System.Windows.Forms.Cursors.Hand;
            this.btnGoster.FlatAppearance.BorderSize = 0;
            this.btnGoster.FlatStyle = System.Windows.Forms.FlatStyle.Flat;
            this.btnGoster.ForeColor = System.Drawing.Color.White;
            this.btnGoster.Location = new System.Drawing.Point(384, 14);
            this.btnGoster.Name = "btnGoster";
            this.btnGoster.Size = new System.Drawing.Size(140, 28);
            this.btnGoster.TabIndex = 1;
            this.btnGoster.Text = "Raporu Göster";
            this.btnGoster.UseVisualStyleBackColor = false;
            this.btnGoster.Click += new System.EventHandler(this.btnGoster_Click);
            //
            // cmbRapor
            //
            this.cmbRapor.DropDownStyle = System.Windows.Forms.ComboBoxStyle.DropDownList;
            this.cmbRapor.FormattingEnabled = true;
            this.cmbRapor.Location = new System.Drawing.Point(66, 16);
            this.cmbRapor.Name = "cmbRapor";
            this.cmbRapor.Size = new System.Drawing.Size(300, 23);
            this.cmbRapor.TabIndex = 0;
            this.cmbRapor.SelectionChangeCommitted += new System.EventHandler(this.cmbRapor_SelectionChangeCommitted);
            //
            // lblRapor
            //
            this.lblRapor.AutoSize = true;
            this.lblRapor.Location = new System.Drawing.Point(16, 20);
            this.lblRapor.Name = "lblRapor";
            this.lblRapor.Size = new System.Drawing.Size(39, 15);
            this.lblRapor.TabIndex = 4;
            this.lblRapor.Text = "Rapor:";
            //
            // pnlAlt
            //
            this.pnlAlt.BackColor = System.Drawing.Color.FromArgb(245, 247, 248);
            this.pnlAlt.Controls.Add(this.lblOzet);
            this.pnlAlt.Dock = System.Windows.Forms.DockStyle.Bottom;
            this.pnlAlt.Location = new System.Drawing.Point(0, 566);
            this.pnlAlt.Name = "pnlAlt";
            this.pnlAlt.Size = new System.Drawing.Size(1000, 34);
            this.pnlAlt.TabIndex = 1;
            //
            // lblOzet
            //
            this.lblOzet.Anchor = ((System.Windows.Forms.AnchorStyles)(((System.Windows.Forms.AnchorStyles.Top | System.Windows.Forms.AnchorStyles.Left) | System.Windows.Forms.AnchorStyles.Right)));
            this.lblOzet.AutoEllipsis = true;
            this.lblOzet.ForeColor = System.Drawing.Color.FromArgb(38, 50, 56);
            this.lblOzet.Location = new System.Drawing.Point(16, 7);
            this.lblOzet.Name = "lblOzet";
            this.lblOzet.Size = new System.Drawing.Size(968, 20);
            this.lblOzet.TabIndex = 0;
            this.lblOzet.TextAlign = System.Drawing.ContentAlignment.MiddleLeft;
            //
            // dgvRapor
            //
            this.dgvRapor.AllowUserToAddRows = false;
            this.dgvRapor.AllowUserToDeleteRows = false;
            this.dgvRapor.AllowUserToResizeRows = false;
            this.dgvRapor.AutoSizeColumnsMode = System.Windows.Forms.DataGridViewAutoSizeColumnsMode.Fill;
            this.dgvRapor.BackgroundColor = System.Drawing.Color.White;
            this.dgvRapor.BorderStyle = System.Windows.Forms.BorderStyle.None;
            this.dgvRapor.ColumnHeadersHeightSizeMode = System.Windows.Forms.DataGridViewColumnHeadersHeightSizeMode.AutoSize;
            this.dgvRapor.Dock = System.Windows.Forms.DockStyle.Fill;
            this.dgvRapor.Location = new System.Drawing.Point(0, 116);
            this.dgvRapor.MultiSelect = false;
            this.dgvRapor.Name = "dgvRapor";
            this.dgvRapor.ReadOnly = true;
            this.dgvRapor.RowHeadersVisible = false;
            this.dgvRapor.SelectionMode = System.Windows.Forms.DataGridViewSelectionMode.FullRowSelect;
            this.dgvRapor.Size = new System.Drawing.Size(1000, 450);
            this.dgvRapor.TabIndex = 0;
            this.dgvRapor.CellFormatting += new System.Windows.Forms.DataGridViewCellFormattingEventHandler(this.dgvRapor_CellFormatting);
            //
            // RaporPanel
            //
            this.AutoScaleDimensions = new System.Drawing.SizeF(7F, 15F);
            this.AutoScaleMode = System.Windows.Forms.AutoScaleMode.Font;
            this.Controls.Add(this.dgvRapor);
            this.Controls.Add(this.pnlAlt);
            this.Controls.Add(this.pnlUst);
            this.Name = "RaporPanel";
            this.Size = new System.Drawing.Size(1000, 600);
            this.Load += new System.EventHandler(this.RaporPanel_Load);
            this.pnlUst.ResumeLayout(false);
            this.pnlUst.PerformLayout();
            this.flpParametre.ResumeLayout(false);
            this.flpParametre.PerformLayout();
            ((System.ComponentModel.ISupportInitialize)(this.nudYil)).EndInit();
            ((System.ComponentModel.ISupportInitialize)(this.nudDeger)).EndInit();
            this.pnlAlt.ResumeLayout(false);
            ((System.ComponentModel.ISupportInitialize)(this.dgvRapor)).EndInit();
            this.ResumeLayout(false);

        }

        #endregion

        private System.Windows.Forms.Panel pnlUst;
        private System.Windows.Forms.FlowLayoutPanel flpParametre;
        private System.Windows.Forms.Label lblYil;
        private System.Windows.Forms.NumericUpDown nudYil;
        private System.Windows.Forms.Label lblDeger;
        private System.Windows.Forms.NumericUpDown nudDeger;
        private System.Windows.Forms.Label lblUrun;
        private System.Windows.Forms.ComboBox cmbUrun;
        private System.Windows.Forms.Label lblAciklama;
        private System.Windows.Forms.Label lblSayi;
        private System.Windows.Forms.Button btnGoster;
        private System.Windows.Forms.ComboBox cmbRapor;
        private System.Windows.Forms.Label lblRapor;
        private System.Windows.Forms.Panel pnlAlt;
        private System.Windows.Forms.Label lblOzet;
        private System.Windows.Forms.DataGridView dgvRapor;
    }
}
