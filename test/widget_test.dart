import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wisata_sumut/main.dart';

void aturLayar(WidgetTester tester, double lebar, [double tinggi = 800]) {
  tester.view.physicalSize = Size(lebar, tinggi);
  tester.view.devicePixelRatio = 1.0;
  addTearDown(tester.view.reset);
}

void main() {
  testWidgets('Ponsel: NavigationBar tampil dan detail dapat dibuka',
      (tester) async {
    aturLayar(tester, 400);
    await tester.pumpWidget(WisataApp(router: buatRouter()));
    await tester.pumpAndSettle();

    expect(find.byType(NavigationBar), findsOneWidget);
    expect(find.byType(NavigationRail), findsNothing);

    await tester.tap(find.text('Danau Toba'));
    await tester.pumpAndSettle();

    expect(find.text('Kab. Samosir'), findsOneWidget); // di halaman detail
    expect(find.byType(BackButton), findsOneWidget);
  });

  testWidgets('Layar lebar: NavigationRail tampil', (tester) async {
    aturLayar(tester, 1000);
    await tester.pumpWidget(WisataApp(router: buatRouter()));
    await tester.pumpAndSettle();

    expect(find.byType(NavigationRail), findsOneWidget);
    expect(find.byType(NavigationBar), findsNothing);
  });

  testWidgets('ID tidak dikenal menampilkan halaman tidak ditemukan',
      (tester) async {
    aturLayar(tester, 400);
    final router = buatRouter();
    await tester.pumpWidget(WisataApp(router: router));
    await tester.pumpAndSettle();

    router.go('/destinasi/999');
    await tester.pumpAndSettle();
    expect(find.text('Destinasi tidak ditemukan'), findsOneWidget);

    router.go('/destinasi/abc');
    await tester.pumpAndSettle();
    expect(find.text('Destinasi tidak ditemukan'), findsOneWidget);
  });

  testWidgets('Tidak ada overflow pada lebar 360 sampai 1280 dp',
      (tester) async {
    for (final lebar in [360.0, 600.0, 840.0, 1280.0]) {
      aturLayar(tester, lebar);
      await tester.pumpWidget(const SizedBox()); // reset pohon widget
      final router = buatRouter();
      await tester.pumpWidget(WisataApp(router: router));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull, reason: 'daftar @ $lebar dp');

      router.go('/destinasi/5'); // nama paling panjang
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull, reason: 'detail @ $lebar dp');
    }
  });
}