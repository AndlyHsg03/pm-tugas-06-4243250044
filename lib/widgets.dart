import 'package:material_ui/material_ui.dart';

/// Label kecil berisi kategori. Dipakai di atas gambar (di dalam Stack).
class LabelKategori extends StatelessWidget {
  const LabelKategori({super.key, required this.kategori});

  final String kategori;

  @override
  Widget build(BuildContext context) {
    final skema = Theme.of(context).colorScheme;
    final teks = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: skema.surface,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(kategori, style: teks.labelSmall),
    );
  }
}

/// Satu baris informasi: ikon + teks. Teks panjang dipotong dengan ellipsis.
class BarisInfo extends StatelessWidget {
  const BarisInfo({super.key, required this.ikon, required this.teks});

  final IconData ikon;
  final String teks;

  @override
  Widget build(BuildContext context) {
    final skema = Theme.of(context).colorScheme;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Icon(ikon, size: 20, color: skema.onSurfaceVariant),
          const SizedBox(width: 8),
          Expanded(
            child: Text(teks, maxLines: 2, overflow: TextOverflow.ellipsis),
          ),
        ],
      ),
    );
  }
}