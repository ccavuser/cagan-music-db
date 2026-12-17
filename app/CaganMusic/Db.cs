using System.Data;
using Microsoft.Data.SqlClient;

namespace CaganMusic
{
    /// <summary>
    /// Veritabanı erişimi. Arayüz hiçbir yerde SQL yazmaz:
    /// her işlem sql/ klasöründeki stored procedure'ler ile yapılır.
    /// Windows kimlik doğrulaması kullanılır, kodda şifre yoktur.
    /// </summary>
    public static class Db
    {
        // SSMS'te "localhost" ile bağlandığımız varsayılan SQL Server örneği.
        // Farklı bir sunucu adı gerekirse sadece buradaki Server değeri değişir.
        public static string BaglantiCumlesi =
            "Server=localhost;Database=Cagan_Music;Trusted_Connection=True;TrustServerCertificate=True;";

        /// <summary>Girdi parametresi. Değer null ise SQL'e NULL gönderilir.</summary>
        public static SqlParameter P(string ad, object deger)
        {
            return new SqlParameter(ad, deger ?? DBNull.Value);
        }

        /// <summary>OUTPUT parametresi (örneğin yeni kaydın numarası).</summary>
        public static SqlParameter Cikis(string ad, SqlDbType tip)
        {
            SqlParameter p = new SqlParameter(ad, tip);
            p.Direction = ParameterDirection.Output;
            return p;
        }

        /// <summary>Sonuç döndüren procedure'ü (Listele, Getir, Rapor_*) çalıştırır, ilk sonuç kümesini verir.</summary>
        public static DataTable Tablo(string prosedur, params SqlParameter[] parametreler)
        {
            using (SqlConnection baglanti = new SqlConnection(BaglantiCumlesi))
            using (SqlCommand komut = Hazirla(baglanti, prosedur, parametreler))
            using (SqlDataAdapter adaptor = new SqlDataAdapter(komut))
            {
                DataTable tablo = new DataTable();
                adaptor.Fill(tablo);
                return tablo;
            }
        }

        /// <summary>Sonuç döndürmeyen procedure'ü (Ekle, Guncelle, Sil, Iptal) çalıştırır.</summary>
        public static void Calistir(string prosedur, params SqlParameter[] parametreler)
        {
            using (SqlConnection baglanti = new SqlConnection(BaglantiCumlesi))
            using (SqlCommand komut = Hazirla(baglanti, prosedur, parametreler))
            {
                baglanti.Open();
                komut.ExecuteNonQuery();
            }
        }

        /// <summary>Bağlantıyı dener, başarılıysa "sunucu / veritabanı" metnini döndürür.</summary>
        public static string BaglantiTest()
        {
            using (SqlConnection baglanti = new SqlConnection(BaglantiCumlesi))
            {
                baglanti.Open();
                return baglanti.DataSource + " / " + baglanti.Database;
            }
        }

        private static SqlCommand Hazirla(SqlConnection baglanti, string prosedur, SqlParameter[] parametreler)
        {
            SqlCommand komut = new SqlCommand(prosedur, baglanti);
            komut.CommandType = CommandType.StoredProcedure;
            komut.CommandTimeout = 30;
            if (parametreler != null)
            {
                komut.Parameters.AddRange(parametreler);
            }
            return komut;
        }
    }
}
