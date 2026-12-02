import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:refactor_counter_getx/main.dart';

/// Memuat font Roboto dan MaterialIcons dari Flutter SDK agar hasil screenshot
/// golden test menampilkan teks & ikon asli yang terbaca jelas (bukan kotak Ahem).
Future<void> _loadAppFonts(WidgetTester tester) async {
  const fontDir = r'C:\src\flutter\bin\cache\artifacts\material_fonts';
  if (!Directory(fontDir).existsSync()) return;

  await tester.runAsync(() async {
    Future<void> loadFont(String family, List<String> files) async {
      final loader = FontLoader(family);
      for (final fileName in files) {
        final file = File('$fontDir\\$fileName');
        if (file.existsSync()) {
          final bytes = file.readAsBytesSync();
          loader.addFont(Future.value(ByteData.sublistView(bytes)));
        }
      }
      await loader.load();
    }

    await loadFont('Roboto', [
      'roboto-regular.ttf',
      'roboto-medium.ttf',
      'roboto-bold.ttf',
      'roboto-black.ttf',
    ]);
    await loadFont('MaterialIcons', ['materialicons-regular.otf']);
  });
}

void main() {
  tearDown(() {
    Get.reset();
  });

  testWidgets('Generate Screenshots for Tugas Praktikum 9 (GetX)', (
    WidgetTester tester,
  ) async {
    await _loadAppFonts(tester);

    tester.view.physicalSize = const Size(1080, 2220);
    tester.view.devicePixelRatio = 2.5;

    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });

    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    // 1. Screenshot Versi 1 (Obx) dengan counter = 3
    for (int i = 0; i < 3; i++) {
      await tester.tap(find.byKey(const Key('btn_add')));
      await tester.pumpAndSettle();
    }
    await expectLater(
      find.byType(MyApp),
      matchesGoldenFile('../screenshots/1_versi_obx.png'),
    );

    // 2. Screenshot Versi 2 (GetBuilder) dengan counter = 5
    await tester.tap(find.byKey(const Key('nav_getbuilder')));
    await tester.pumpAndSettle();
    for (int i = 0; i < 5; i++) {
      await tester.tap(find.byKey(const Key('btn_add')));
      await tester.pumpAndSettle();
    }
    await expectLater(
      find.byType(MyApp),
      matchesGoldenFile('../screenshots/2_versi_getbuilder.png'),
    );

    // 3. Screenshot SnackBar kelipatan 10 (lanjut tambah 5 kali hingga 10)
    for (int i = 0; i < 5; i++) {
      await tester.tap(find.byKey(const Key('btn_add')));
      await tester.pump(const Duration(milliseconds: 50));
    }
    // Tunggu animasi slide-in snackbar selesai namun belum auto-dismiss
    await tester.pump(const Duration(milliseconds: 600));
    await expectLater(
      find.byType(MyApp),
      matchesGoldenFile('../screenshots/3_snackbar_kelipatan_10.png'),
    );

    // Tunggu snackbar selesai agar timer bersih
    await tester.pump(const Duration(seconds: 4));
    await tester.pumpAndSettle();

    // 4. Screenshot Dialog Konfirmasi Reset ("Yakin reset?")
    await tester.tap(find.byKey(const Key('btn_reset')));
    await tester.pumpAndSettle();
    await expectLater(
      find.byType(MyApp),
      matchesGoldenFile('../screenshots/4_dialog_konfirmasi_reset.png'),
    );

    // Tutup dialog dengan Ya, Reset agar test berakhir bersih
    await tester.tap(find.text('Ya, Reset'));
    await tester.pumpAndSettle();
  });
}
