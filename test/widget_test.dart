import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:refactor_counter_getx/controllers/counter_controller.dart';
import 'package:refactor_counter_getx/main.dart';
import 'package:refactor_counter_getx/pages/counter_getbuilder_page.dart';
import 'package:refactor_counter_getx/pages/counter_obx_page.dart';
import 'package:refactor_counter_getx/widgets/counter_buttons.dart';
import 'package:refactor_counter_getx/widgets/counter_display.dart';

void main() {
  tearDown(() {
    Get.reset();
  });

  group('Refactor Aplikasi Counter ke GetX Tests', () {
    testWidgets('1. Versi Obx menampilkan nilai awal 0 dan update otomatis tanpa setState',
        (tester) async {
      await tester.pumpWidget(const MyApp());
      await tester.pumpAndSettle();

      expect(find.byType(CounterObxPage), findsOneWidget);
      expect(find.byType(CounterDisplay), findsOneWidget);
      expect(find.byType(CounterButtons), findsOneWidget);
      expect(find.text('0'), findsOneWidget);

      // Tambah (+1) -> menjadi 1
      await tester.tap(find.byKey(const Key('btn_add')));
      await tester.pumpAndSettle();
      expect(find.text('1'), findsOneWidget);
      expect(find.text('0'), findsNothing);

      // Tambah (+1) -> menjadi 2
      await tester.tap(find.byKey(const Key('btn_add')));
      await tester.pumpAndSettle();
      expect(find.text('2'), findsOneWidget);

      // Kurang (-1) -> kembali ke 1, lalu 0, lalu tidak boleh minus
      await tester.tap(find.byKey(const Key('btn_subtract')));
      await tester.pumpAndSettle();
      expect(find.text('1'), findsOneWidget);

      await tester.tap(find.byKey(const Key('btn_subtract')));
      await tester.pumpAndSettle();
      expect(find.text('0'), findsOneWidget);

      // Saat 0 ditekan Kurang (-1), tidak minus dan muncul snackbar batas minimum
      await tester.tap(find.byKey(const Key('btn_subtract')));
      await tester.pump(const Duration(milliseconds: 500));
      expect(find.text('0'), findsOneWidget);
      expect(find.text('-1'), findsNothing);
      expect(
        find.text('Nilai counter sudah 0, tidak dapat dikurangi lagi.'),
        findsOneWidget,
      );

      // Tunggu snackbar selesai agar tidak ada timer tertinggal
      await tester.pump(const Duration(seconds: 3));
      await tester.pumpAndSettle();
    });

    testWidgets('2. Versi GetBuilder berjalan dengan update() manual', (tester) async {
      await tester.pumpWidget(const MyApp());
      await tester.pumpAndSettle();

      // Pindah ke tab GetBuilder
      await tester.tap(find.byKey(const Key('nav_getbuilder')));
      await tester.pumpAndSettle();

      expect(find.byType(CounterGetBuilderPage), findsOneWidget);
      expect(find.text('0'), findsOneWidget);

      // Tambah 3 kali -> 3
      for (int i = 0; i < 3; i++) {
        await tester.tap(find.byKey(const Key('btn_add')));
        await tester.pumpAndSettle();
      }
      expect(find.text('3'), findsOneWidget);
      expect(Get.find<CounterController>().manualCounter, 3);

      // Kurang 1 kali -> 2
      await tester.tap(find.byKey(const Key('btn_subtract')));
      await tester.pumpAndSettle();
      expect(find.text('2'), findsOneWidget);
    });

    testWidgets('3. SnackBar ucapan selamat muncul saat kelipatan 10 tanpa BuildContext',
        (tester) async {
      await tester.pumpWidget(const MyApp());
      await tester.pumpAndSettle();

      // Tap Tambah sebanyak 10 kali
      for (int i = 0; i < 10; i++) {
        await tester.tap(find.byKey(const Key('btn_add')));
        await tester.pump(const Duration(milliseconds: 50));
      }
      await tester.pump(const Duration(milliseconds: 500));

      expect(find.text('10'), findsOneWidget);
      expect(
        find.text('Counter berhasil mencapai kelipatan 10 (10)!'),
        findsOneWidget,
      );

      // Bersihkan animasi & timer snackbar sebelum test berakhir
      await tester.pump(const Duration(seconds: 4));
      await tester.pumpAndSettle();
    });

    testWidgets(
        '4. Tombol Reset memunculkan Get.defaultDialog ("Yakin reset?") pada kedua versi',
        (tester) async {
      await tester.pumpWidget(const MyApp());
      await tester.pumpAndSettle();

      // Uji pada versi Obx: tambah ke 2
      await tester.tap(find.byKey(const Key('btn_add')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('btn_add')));
      await tester.pumpAndSettle();
      expect(find.text('2'), findsOneWidget);

      // Tekan Reset -> muncul dialog konfirmasi
      await tester.ensureVisible(find.byKey(const Key('btn_reset')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('btn_reset')));
      await tester.pumpAndSettle();
      expect(find.text('Yakin reset?'), findsOneWidget);

      // Tekan Batal -> nilai tetap 2
      await tester.tap(find.text('Batal'));
      await tester.pumpAndSettle();
      expect(find.text('2'), findsOneWidget);

      // Tekan Reset lagi, lalu tekan Ya, Reset -> nilai kembali ke 0
      await tester.ensureVisible(find.byKey(const Key('btn_reset')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('btn_reset')));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Ya, Reset'));
      await tester.pumpAndSettle();
      expect(find.text('0'), findsOneWidget);

      // Uji juga pada versi GetBuilder
      await tester.tap(find.byKey(const Key('nav_getbuilder')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('btn_add')));
      await tester.pumpAndSettle();
      expect(find.text('1'), findsOneWidget);

      await tester.ensureVisible(find.byKey(const Key('btn_reset')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('btn_reset')));
      await tester.pumpAndSettle();
      expect(find.text('Yakin reset?'), findsOneWidget);
      await tester.tap(find.text('Ya, Reset'));
      await tester.pumpAndSettle();
      expect(find.text('0'), findsOneWidget);
    });
  });
}
