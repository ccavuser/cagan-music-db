using System.Drawing;
using System.Windows.Forms;
using Microsoft.Data.SqlClient;

namespace CaganMusic
{
    /// <summary>Kullanıcıya gösterilen mesaj kutuları.</summary>
    public static class Mesaj
    {
        public static void Bilgi(string metin)
        {
            MessageBox.Show(metin, "Çağan Music", MessageBoxButtons.OK, MessageBoxIcon.Information);
        }

        public static bool Onay(string metin)
        {
            return MessageBox.Show(metin, "Onay", MessageBoxButtons.YesNo, MessageBoxIcon.Question) == DialogResult.Yes;
        }

        /// <summary>
        /// Procedure'lerdeki THROW 50001..50005 hataları kullanıcı dostu Türkçe mesajlardır,
        /// olduğu gibi gösterilir. Diğer veritabanı hataları teknik hata olarak gösterilir.
        /// </summary>
        public static void Hata(Exception ex)
        {
            SqlException sql = ex as SqlException;
            if (sql != null && sql.Number >= 50001 && sql.Number <= 50005)
            {
                MessageBox.Show(sql.Message, "İşlem yapılamadı", MessageBoxButtons.OK, MessageBoxIcon.Warning);
            }
            else if (sql != null)
            {
                MessageBox.Show("Veritabanı hatası (" + sql.Number + "):\n" + sql.Message,
                    "Hata", MessageBoxButtons.OK, MessageBoxIcon.Error);
            }
            else
            {
                MessageBox.Show(ex.Message, "Hata", MessageBoxButtons.OK, MessageBoxIcon.Error);
            }
        }
    }

    /// <summary>Tüm ekranlarda ortak renkler ve tablo (DataGridView) görünümü.</summary>
    public static class Stil
    {
        public static readonly Color Koyu = Color.FromArgb(38, 50, 56);
        public static readonly Color Vurgu = Color.FromArgb(0, 121, 107);
        public static readonly Color Acik = Color.FromArgb(245, 247, 248);

        public static void Grid(DataGridView g)
        {
            g.EnableHeadersVisualStyles = false;
            g.ColumnHeadersDefaultCellStyle.BackColor = Koyu;
            g.ColumnHeadersDefaultCellStyle.ForeColor = Color.White;
            g.ColumnHeadersDefaultCellStyle.SelectionBackColor = Koyu;
            g.ColumnHeadersDefaultCellStyle.Font = new Font("Segoe UI", 9.5F, FontStyle.Bold);
            g.AlternatingRowsDefaultCellStyle.BackColor = Acik;
            g.DefaultCellStyle.SelectionBackColor = Vurgu;
            g.DefaultCellStyle.SelectionForeColor = Color.White;
            g.RowTemplate.Height = 28;
            g.GridColor = Color.Gainsboro;
            g.CellBorderStyle = DataGridViewCellBorderStyle.SingleHorizontal;
        }

        /// <summary>Sütun başlığını Türkçeleştirir, istenirse biçim (tarih, para) verir. Sütun yoksa sessizce geçer.</summary>
        public static void Sutun(DataGridView g, string ad, string baslik, string bicim)
        {
            if (!g.Columns.Contains(ad))
            {
                return;
            }
            g.Columns[ad].HeaderText = baslik;
            if (!string.IsNullOrEmpty(bicim))
            {
                g.Columns[ad].DefaultCellStyle.Format = bicim;
            }
        }

        /// <summary>Sütunun genişlik oranını ayarlar (Fill modunda; varsayılan 100).</summary>
        public static void Agirlik(DataGridView g, string ad, float deger)
        {
            if (g.Columns.Contains(ad))
            {
                g.Columns[ad].FillWeight = deger;
            }
        }

        /// <summary>Sayı sütunlarını sağa yaslar.</summary>
        public static void SagaYasla(DataGridView g, string ad)
        {
            if (g.Columns.Contains(ad))
            {
                g.Columns[ad].DefaultCellStyle.Alignment = DataGridViewContentAlignment.MiddleRight;
                g.Columns[ad].HeaderCell.Style.Alignment = DataGridViewContentAlignment.MiddleRight;
            }
        }

        /// <summary>Verilen sütunları tabloda gizler (veri yine tabloda durur, sadece görünmez). Olmayan sütun sessizce geçilir.</summary>
        public static void Gizle(DataGridView g, params string[] adlar)
        {
            foreach (string ad in adlar)
            {
                if (g.Columns.Contains(ad))
                {
                    g.Columns[ad].Visible = false;
                }
            }
        }
    }
}
