namespace CaganMusic
{
    partial class MainForm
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
            this.lblAltBaslik = new System.Windows.Forms.Label();
            this.lblBaslik = new System.Windows.Forms.Label();
            this.tabAna = new System.Windows.Forms.TabControl();
            this.tabMusteri = new System.Windows.Forms.TabPage();
            this.musteriPanel = new CaganMusic.MusteriPanel();
            this.tabUrun = new System.Windows.Forms.TabPage();
            this.urunPanel = new CaganMusic.UrunPanel();
            this.tabSiparis = new System.Windows.Forms.TabPage();
            this.siparisPanel = new CaganMusic.SiparisPanel();
            this.tabRapor = new System.Windows.Forms.TabPage();
            this.raporPanel = new CaganMusic.RaporPanel();
            this.stDurum = new System.Windows.Forms.StatusStrip();
            this.lblBaglanti = new System.Windows.Forms.ToolStripStatusLabel();
            this.pnlBaslik.SuspendLayout();
            this.tabAna.SuspendLayout();
            this.tabMusteri.SuspendLayout();
            this.tabUrun.SuspendLayout();
            this.tabSiparis.SuspendLayout();
            this.tabRapor.SuspendLayout();
            this.stDurum.SuspendLayout();
            this.SuspendLayout();
            //
            // pnlBaslik
            //
            this.pnlBaslik.BackColor = System.Drawing.Color.FromArgb(38, 50, 56);
            this.pnlBaslik.Controls.Add(this.lblAltBaslik);
            this.pnlBaslik.Controls.Add(this.lblBaslik);
            this.pnlBaslik.Dock = System.Windows.Forms.DockStyle.Top;
            this.pnlBaslik.Location = new System.Drawing.Point(0, 0);
            this.pnlBaslik.Name = "pnlBaslik";
            this.pnlBaslik.Size = new System.Drawing.Size(1180, 66);
            this.pnlBaslik.TabIndex = 2;
            //
            // lblAltBaslik
            //
            this.lblAltBaslik.AutoSize = true;
            this.lblAltBaslik.ForeColor = System.Drawing.Color.FromArgb(176, 190, 197);
            this.lblAltBaslik.Location = new System.Drawing.Point(20, 41);
            this.lblAltBaslik.Name = "lblAltBaslik";
            this.lblAltBaslik.Size = new System.Drawing.Size(220, 15);
            this.lblAltBaslik.TabIndex = 1;
            this.lblAltBaslik.Text = "Müzik Aletleri Mağazası Yönetim Sistemi";
            //
            // lblBaslik
            //
            this.lblBaslik.AutoSize = true;
            this.lblBaslik.Font = new System.Drawing.Font("Segoe UI", 16F, System.Drawing.FontStyle.Bold);
            this.lblBaslik.ForeColor = System.Drawing.Color.White;
            this.lblBaslik.Location = new System.Drawing.Point(16, 6);
            this.lblBaslik.Name = "lblBaslik";
            this.lblBaslik.Size = new System.Drawing.Size(140, 30);
            this.lblBaslik.TabIndex = 0;
            this.lblBaslik.Text = "Çağan Music";
            //
            // tabAna
            //
            this.tabAna.Controls.Add(this.tabMusteri);
            this.tabAna.Controls.Add(this.tabUrun);
            this.tabAna.Controls.Add(this.tabSiparis);
            this.tabAna.Controls.Add(this.tabRapor);
            this.tabAna.Dock = System.Windows.Forms.DockStyle.Fill;
            this.tabAna.Location = new System.Drawing.Point(0, 66);
            this.tabAna.Name = "tabAna";
            this.tabAna.SelectedIndex = 0;
            this.tabAna.Size = new System.Drawing.Size(1180, 622);
            this.tabAna.TabIndex = 0;
            //
            // tabMusteri
            //
            this.tabMusteri.Controls.Add(this.musteriPanel);
            this.tabMusteri.Location = new System.Drawing.Point(4, 24);
            this.tabMusteri.Name = "tabMusteri";
            this.tabMusteri.Padding = new System.Windows.Forms.Padding(0);
            this.tabMusteri.Size = new System.Drawing.Size(1172, 594);
            this.tabMusteri.TabIndex = 0;
            this.tabMusteri.Text = "Müşteriler";
            this.tabMusteri.UseVisualStyleBackColor = true;
            //
            // musteriPanel
            //
            this.musteriPanel.Dock = System.Windows.Forms.DockStyle.Fill;
            this.musteriPanel.Location = new System.Drawing.Point(0, 0);
            this.musteriPanel.Name = "musteriPanel";
            this.musteriPanel.Size = new System.Drawing.Size(1172, 594);
            this.musteriPanel.TabIndex = 0;
            //
            // tabUrun
            //
            this.tabUrun.Controls.Add(this.urunPanel);
            this.tabUrun.Location = new System.Drawing.Point(4, 24);
            this.tabUrun.Name = "tabUrun";
            this.tabUrun.Padding = new System.Windows.Forms.Padding(0);
            this.tabUrun.Size = new System.Drawing.Size(1172, 594);
            this.tabUrun.TabIndex = 1;
            this.tabUrun.Text = "Ürünler";
            this.tabUrun.UseVisualStyleBackColor = true;
            //
            // urunPanel
            //
            this.urunPanel.Dock = System.Windows.Forms.DockStyle.Fill;
            this.urunPanel.Location = new System.Drawing.Point(0, 0);
            this.urunPanel.Name = "urunPanel";
            this.urunPanel.Size = new System.Drawing.Size(1172, 594);
            this.urunPanel.TabIndex = 0;
            //
            // tabSiparis
            //
            this.tabSiparis.Controls.Add(this.siparisPanel);
            this.tabSiparis.Location = new System.Drawing.Point(4, 24);
            this.tabSiparis.Name = "tabSiparis";
            this.tabSiparis.Padding = new System.Windows.Forms.Padding(0);
            this.tabSiparis.Size = new System.Drawing.Size(1172, 594);
            this.tabSiparis.TabIndex = 2;
            this.tabSiparis.Text = "Siparişler";
            this.tabSiparis.UseVisualStyleBackColor = true;
            //
            // siparisPanel
            //
            this.siparisPanel.Dock = System.Windows.Forms.DockStyle.Fill;
            this.siparisPanel.Location = new System.Drawing.Point(0, 0);
            this.siparisPanel.Name = "siparisPanel";
            this.siparisPanel.Size = new System.Drawing.Size(1172, 594);
            this.siparisPanel.TabIndex = 0;
            //
            // tabRapor
            //
            this.tabRapor.Controls.Add(this.raporPanel);
            this.tabRapor.Location = new System.Drawing.Point(4, 24);
            this.tabRapor.Name = "tabRapor";
            this.tabRapor.Padding = new System.Windows.Forms.Padding(0);
            this.tabRapor.Size = new System.Drawing.Size(1172, 594);
            this.tabRapor.TabIndex = 3;
            this.tabRapor.Text = "Raporlar";
            this.tabRapor.UseVisualStyleBackColor = true;
            //
            // raporPanel
            //
            this.raporPanel.Dock = System.Windows.Forms.DockStyle.Fill;
            this.raporPanel.Location = new System.Drawing.Point(0, 0);
            this.raporPanel.Name = "raporPanel";
            this.raporPanel.Size = new System.Drawing.Size(1172, 594);
            this.raporPanel.TabIndex = 0;
            //
            // stDurum
            //
            this.stDurum.ImageScalingSize = new System.Drawing.Size(20, 20);
            this.stDurum.Items.AddRange(new System.Windows.Forms.ToolStripItem[] {
            this.lblBaglanti});
            this.stDurum.Location = new System.Drawing.Point(0, 688);
            this.stDurum.Name = "stDurum";
            this.stDurum.Size = new System.Drawing.Size(1180, 32);
            this.stDurum.TabIndex = 1;
            this.stDurum.Text = "stDurum";
            //
            // lblBaglanti
            //
            this.lblBaglanti.Name = "lblBaglanti";
            this.lblBaglanti.Size = new System.Drawing.Size(120, 25);
            this.lblBaglanti.Text = "Bağlanıyor...";
            //
            // MainForm
            //
            this.AutoScaleDimensions = new System.Drawing.SizeF(7F, 15F);
            this.AutoScaleMode = System.Windows.Forms.AutoScaleMode.Font;
            this.ClientSize = new System.Drawing.Size(1180, 720);
            this.Controls.Add(this.tabAna);
            this.Controls.Add(this.stDurum);
            this.Controls.Add(this.pnlBaslik);
            this.MinimumSize = new System.Drawing.Size(960, 620);
            this.Name = "MainForm";
            this.StartPosition = System.Windows.Forms.FormStartPosition.CenterScreen;
            this.Text = "Çağan Music - Mağaza Yönetimi";
            this.Load += new System.EventHandler(this.MainForm_Load);
            this.pnlBaslik.ResumeLayout(false);
            this.pnlBaslik.PerformLayout();
            this.tabAna.ResumeLayout(false);
            this.tabMusteri.ResumeLayout(false);
            this.tabUrun.ResumeLayout(false);
            this.tabSiparis.ResumeLayout(false);
            this.tabRapor.ResumeLayout(false);
            this.stDurum.ResumeLayout(false);
            this.stDurum.PerformLayout();
            this.ResumeLayout(false);
            this.PerformLayout();

        }

        #endregion

        private System.Windows.Forms.Panel pnlBaslik;
        private System.Windows.Forms.Label lblAltBaslik;
        private System.Windows.Forms.Label lblBaslik;
        private System.Windows.Forms.TabControl tabAna;
        private System.Windows.Forms.TabPage tabMusteri;
        private CaganMusic.MusteriPanel musteriPanel;
        private System.Windows.Forms.TabPage tabUrun;
        private CaganMusic.UrunPanel urunPanel;
        private System.Windows.Forms.TabPage tabSiparis;
        private CaganMusic.SiparisPanel siparisPanel;
        private System.Windows.Forms.TabPage tabRapor;
        private CaganMusic.RaporPanel raporPanel;
        private System.Windows.Forms.StatusStrip stDurum;
        private System.Windows.Forms.ToolStripStatusLabel lblBaglanti;
    }
}
