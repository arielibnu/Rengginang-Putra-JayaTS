/**
 * Konfigurasi Informasi Usaha UMKM RENGGINANG PUTRA JAYA
 * Sesuai Desain Mockup Resmi Beranda
 */

export const BUSINESS_CONFIG = {
  name: "Rengginang Putra Jaya",
  producer: "Hj. Arifah",
  location: "Sumenep, Jawa Timur",
  address: "Jl. KH. Sajad, Bangselok, Sumenep, Jawa Timur",
  taglineText: "CAMILAN KHAS SITUBONDO",
  heroHeading: "Rengginang tradisional, rasa istimewa.",
  heroDescription: "Nikmati empat pilihan rasa rengginang khas Situbondo, dibuat dengan resep tradisional.",
  
  // Nomor WhatsApp resmi (format internasional tanpa +)
  whatsappNumber: "6287844538339",
  whatsappDefaultMessage:
    "Halo Admin Rengginang Putra Jaya, saya ingin memesan / menanyakan produk rengginang:\n\n" +
    "Nama: \n" +
    "Varian (Udang / Bawang / Cumi / Terasi): \n" +
    "Jumlah (bungkus): \n" +
    "Alamat / Kota Tujuan: \n" +
    "Catatan / Pertanyaan: ",

  netWeight: "Berat bersih 450 gr",
  priceFormatted: "Rp28.000",
  priceNumber: 28000,

  routes: {
    home: "/",
    catalog: "/katalog",
    about: "/#tentang",
    contact: "/#kontak",
    login: "/login"
  },

  aboutIntro:
    "Diproduksi langsung oleh Hj. Arifah di Situbondo, Jawa Timur dengan resep tradisional turun-temurun. Terbuat dari beras ketan pilihan dan bumbu alami tanpa bahan pengawet, setiap kemasan 450 gr praktis digoreng langsung tanpa perlu dijemur.",

  features: [
    {
      number: "1",
      title: "4 varian rasa autentik",
      desc: "Tersedia rasa Udang, Bawang, Cumi, dan Terasi yang diracik dari bahan pesisir segar khas Situbondo untuk cita rasa gurih dan renyah."
    },
    {
      number: "2",
      title: "Informasi produk transparan",
      desc: "Setiap varian menampilkan harga resmi, berat bersih 450 gr, serta ketersediaan stok secara real-time sebelum Anda memesan."
    },
    {
      number: "3",
      title: "Belanja praktis & aman",
      desc: "Pesan langsung dari HP atau laptop dengan perhitungan ongkos kirim otomatis serta pembayaran QRIS dan Virtual Account."
    }
  ],

  flavors: [
    {
      id: "udang",
      name: "Rengginang Udang",
      image: "/images/products/rengginang-udang.jpg",
      weight: "Berat bersih 450 gr",
      price: "Rp28.000"
    },
    {
      id: "bawang",
      name: "Rengginang Bawang",
      image: "/images/products/rengginang-bawang.jpg",
      weight: "Berat bersih 450 gr",
      price: "Rp28.000"
    },
    {
      id: "cumi",
      name: "Rengginang Cumi",
      image: "/images/products/rengginang-cumi.jpg",
      weight: "Berat bersih 450 gr",
      price: "Rp28.000"
    },
    {
      id: "terasi",
      name: "Rengginang Terasi",
      image: "/images/products/rengginang-terasi.jpg",
      weight: "Berat bersih 450 gr",
      price: "Rp28.000"
    }
  ]
};
