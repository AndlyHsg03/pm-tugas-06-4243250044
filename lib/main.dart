import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import 'data.dart';
import 'halaman_daftar.dart';
import 'halaman_detail.dart';
import 'halaman_tentang.dart';

void main() => runApp(const WisataApp());

/// Batas lebar (dp) untuk berganti dari NavigationBar ke NavigationRail.
const double batasLebarRail = 840;

/// Membuat konfigurasi rute. Berupa fungsi agar tiap pengujian bisa
/// memakai router baru.
GoRouter buatRouter() => GoRouter(
      initialLocation: '/',
      // URL yang tidak cocok dengan rute mana pun.
      errorBuilder: (context, state) => const HalamanTidakDitemukan(),
      routes: [
        StatefulShellRoute.indexedStack(
          builder: (context, state, shell) => KerangkaNavigasi(shell: shell),
          branches: [
            StatefulShellBranch(
              routes: [
                GoRoute(
                  path: '/',
                  builder: (context, state) => const HalamanDaftar(),
                  routes: [
                    GoRoute(
                      path: 'destinasi/:id', // URL lengkap: /destinasi/3
                      builder: (context, state) {
                        // Path parameter selalu String? sehingga diurai aman.
                        final id =
                            int.tryParse(state.pathParameters['id'] ?? '');
                        return HalamanDetail(
                          destinasi: id == null ? null : cariDestinasi(id),
                        );
                      },
                    ),
                  ],
                ),
              ],
            ),
            StatefulShellBranch(
              routes: [
                GoRoute(
                  path: '/tentang',
                  builder: (context, state) => const HalamanTentang(),
                ),
              ],
            ),
          ],
        ),
      ],
    );

final GoRouter _routerUtama = buatRouter();

class WisataApp extends StatelessWidget {
  const WisataApp({super.key, this.router});

  /// Hanya diisi saat pengujian.
  final GoRouter? router;

  static const Color _warnaDasar = Color(0xFF00796B);

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Wisata Sumatera Utara',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: _warnaDasar),
      ),
      darkTheme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: _warnaDasar,
          brightness: Brightness.dark,
        ),
      ),
      routerConfig: router ?? _routerUtama,
    );
  }
}

const _tujuan = <({IconData ikon, IconData ikonAktif, String label})>[
  (ikon: Icons.explore_outlined, ikonAktif: Icons.explore, label: 'Destinasi'),
  (ikon: Icons.info_outline, ikonAktif: Icons.info, label: 'Tentang'),
];

/// Kerangka navigasi: NavigationBar di ponsel, NavigationRail di layar lebar.
class KerangkaNavigasi extends StatelessWidget {
  const KerangkaNavigasi({super.key, required this.shell});

  final StatefulNavigationShell shell;

  void _pilih(int i) =>
      shell.goBranch(i, initialLocation: i == shell.currentIndex);

  @override
  Widget build(BuildContext context) {
    // MediaQuery dipakai karena keputusan ini berlaku untuk seluruh aplikasi
    // (ukuran jendela), bukan untuk satu widget saja.
    final lebar = MediaQuery.sizeOf(context).width;

    if (lebar >= batasLebarRail) {
      return Scaffold(
        body: Row(
          children: [
            NavigationRail(
              selectedIndex: shell.currentIndex,
              onDestinationSelected: _pilih,
              labelType: NavigationRailLabelType.all,
              destinations: [
                for (final t in _tujuan)
                  NavigationRailDestination(
                    icon: Icon(t.ikon),
                    selectedIcon: Icon(t.ikonAktif),
                    label: Text(t.label),
                  ),
              ],
            ),
            const VerticalDivider(width: 1),
            Expanded(child: shell),
          ],
        ),
      );
    }

    return Scaffold(
      body: shell,
      bottomNavigationBar: NavigationBar(
        selectedIndex: shell.currentIndex,
        onDestinationSelected: _pilih,
        destinations: [
          for (final t in _tujuan)
            NavigationDestination(
              icon: Icon(t.ikon),
              selectedIcon: Icon(t.ikonAktif),
              label: t.label,
            ),
        ],
      ),
    );
  }
}