import 'package:material_ui/material_ui.dart';

/// Model satu destinasi wisata.
class Destinasi {
  const Destinasi({
    required this.id,
    required this.nama,
    required this.lokasi,
    required this.kategori,
    required this.deskripsi,
    required this.ikon,
    required this.warna,
    this.tiket, // null berarti gratis
  });

  final int id;
  final String nama;
  final String lokasi; // kabupaten/kota
  final String kategori;
  final String deskripsi;
  final IconData ikon;
  final Color warna;
  final int? tiket;

  /// Teks harga tiket: "Gratis" atau nominal Rupiah.
  String get labelTiket {
    final t = tiket;
    return t == null ? 'Gratis' : t.rupiah;
  }
}

// Harga tiket di bawah hanyalah contoh; sesuaikan dengan data terbaru.
const daftarDestinasi = <Destinasi>[
  Destinasi(
    id: 1,
    nama: 'Danau Toba',
    lokasi: 'Kab. Samosir',
    kategori: 'Alam',
    deskripsi: 'Danau vulkanik terbesar di Indonesia dengan Pulau Samosir '
        'di tengahnya. Cocok untuk menikmati pemandangan, bersepeda '
        'mengelilingi pulau, dan mengenal budaya Batak Toba.',
    ikon: Icons.waves,
    warna: Color(0xFF0277BD),
  ),
  Destinasi(
    id: 2,
    nama: 'Bukit Lawang',
    lokasi: 'Kab. Langkat',
    kategori: 'Alam',
    deskripsi: 'Gerbang menuju Taman Nasional Gunung Leuser, tempat '
        'wisatawan dapat melihat orangutan sumatra di habitat aslinya '
        'bersama pemandu resmi.',
    ikon: Icons.forest,
    warna: Color(0xFF2E7D32),
    tiket: 75000,
  ),
  Destinasi(
    id: 3,
    nama: 'Berastagi',
    lokasi: 'Kab. Karo',
    kategori: 'Alam',
    deskripsi: 'Kota sejuk di dataran tinggi Karo, di kaki Gunung Sibayak '
        'dan Gunung Sinabung. Terkenal dengan pasar buah, sayur, dan '
        'sirup markisa.',
    ikon: Icons.terrain,
    warna: Color(0xFFEF6C00),
    tiket: 20000,
  ),
  Destinasi(
    id: 4,
    nama: 'Istana Maimun',
    lokasi: 'Kota Medan',
    kategori: 'Sejarah',
    deskripsi: 'Istana peninggalan Kesultanan Deli yang dibangun pada akhir '
        'abad ke-19, memadukan unsur arsitektur Melayu, Eropa, dan India.',
    ikon: Icons.account_balance,
    warna: Color(0xFFF9A825),
    tiket: 5000,
  ),
  Destinasi(
    id: 5,
    nama: 'Air Terjun Sipiso-piso',
    lokasi: 'Kab. Karo',
    kategori: 'Alam',
    deskripsi: 'Air terjun tinggi yang jatuh ke arah Danau Toba. Dari '
        'tepi tebingnya tersedia titik pandang untuk menikmati lanskap '
        'danau.',
    ikon: Icons.water_drop,
    warna: Color(0xFF00838F),
    tiket: 10000,
  ),
  Destinasi(
    id: 6,
    nama: 'Masjid Raya Al-Mashun',
    lokasi: 'Kota Medan',
    kategori: 'Religi',
    deskripsi: 'Masjid bersejarah di pusat Kota Medan yang dibangun pada '
        'awal abad ke-20, dikenal dengan kubah besar dan ornamen khas '
        'Melayu.',
    ikon: Icons.mosque,
    warna: Color(0xFF6A1B9A),
  ),
  Destinasi(
    id: 7,
    nama: 'Desa Tomok',
    lokasi: 'Kab. Samosir',
    kategori: 'Budaya',
    deskripsi: 'Desa di Pulau Samosir dengan makam raja Batak Toba kuno '
        'dan pasar suvenir, tempat wisatawan mengenal ulos dan seni '
        'ukir setempat.',
    ikon: Icons.museum,
    warna: Color(0xFFB3261E),
    tiket: 10000,
  ),
];

/// Mencari destinasi berdasarkan ID; null bila tidak ada.
Destinasi? cariDestinasi(int id) {
  for (final d in daftarDestinasi) {
    if (d.id == id) return d;
  }
  return null;
}

extension Rupiah on int {
  String get rupiah {
    final pola = RegExp(r'\B(?=(\d{3})+(?!\d))');
    return 'Rp${toString().replaceAllMapped(pola, (m) => '.')}';
  }
}