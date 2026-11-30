import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import 'data.dart';
import 'widgets.dart';

/// Halaman detail. [destinasi] bernilai null bila ID di URL tidak dikenal.
class HalamanDetail extends StatelessWidget {
  const HalamanDetail({super.key, required this.destinasi});

  final Destinasi? destinasi;

  @override
  Widget build(BuildContext context) {
    final d = destinasi;
    if (d == null) return const HalamanTidakDitemukan();

    final teks = Theme.of(context).textTheme;
    final skema = Theme.of(context).colorScheme;

    // Stack: label kategori di atas gambar/ikon.
    final gambar = AspectRatio(
      aspectRatio: 4 / 3,
      child: Stack(
        children: [
          Positioned.fill(
            child: ColoredBox(color: d.warna.withValues(alpha: 0.15)),
          ),
          Center(child: Icon(d.ikon, size: 120, color: d.warna)),
          Positioned(
            left: 16,
            top: 16,
            child: LabelKategori(kategori: d.kategori),
          ),
        ],
      ),
    );

    final info = Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(d.nama, style: teks.headlineSmall),
          const SizedBox(height: 12),
          BarisInfo(ikon: Icons.place_outlined, teks: d.lokasi),
          BarisInfo(
            ikon: Icons.confirmation_number_outlined,
            teks: 'Tiket: ${d.labelTiket}',
          ),
          const SizedBox(height: 16),
          Text(
            'Tentang destinasi',
            style: teks.titleMedium?.copyWith(color: skema.primary),
          ),
          const SizedBox(height: 8),
          Text(d.deskripsi, style: teks.bodyLarge),
        ],
      ),
    );

    return Scaffold(
      appBar: AppBar(title: Text(d.nama)),
      body: LayoutBuilder(
        builder: (context, constraints) {
          if (constraints.maxWidth >= 700) {
            // Lebar: gambar dan info berdampingan.
            return Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(child: gambar),
                Expanded(child: SingleChildScrollView(child: info)),
              ],
            );
          }
          // Sempit: gambar di atas, info di bawah.
          return ListView(children: [gambar, info]);
        },
      ),
    );
  }
}

/// Dipakai untuk ID tidak dikenal maupun URL yang tidak cocok dengan rute.
class HalamanTidakDitemukan extends StatelessWidget {
  const HalamanTidakDitemukan({super.key});

  @override
  Widget build(BuildContext context) {
    final teks = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Destinasi tidak ditemukan')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.travel_explore, size: 64),
              const SizedBox(height: 16),
              Text(
                'Halaman yang Anda cari tidak ada.',
                style: teks.titleMedium,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              FilledButton(
                onPressed: () => context.go('/'),
                child: const Text('Kembali ke daftar'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}