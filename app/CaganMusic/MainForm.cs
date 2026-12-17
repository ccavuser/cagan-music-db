using System.Drawing;
using System.Windows.Forms;

namespace CaganMusic
{
    /// <summary>Ana pencere: üstte başlık, ortada sekmeler, altta bağlantı durumu.</summary>
    public partial class MainForm : Form
    {
        public MainForm()
        {
            InitializeComponent();
        }

        private void MainForm_Load(object sender, EventArgs e)
        {
            if (DesignMode)
            {
                return;
            }

            try
            {
                lblBaglanti.Text = "Bağlı: " + Db.BaglantiTest();
                lblBaglanti.ForeColor = Stil.Vurgu;
            }
            catch (Exception ex)
            {
                lblBaglanti.Text = "Veritabanına bağlanılamadı: " + ex.Message;
                lblBaglanti.ForeColor = Color.Firebrick;
            }
        }
    }
}
