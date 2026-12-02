import 'package:flutter/material.dart';
import 'package:get/get.dart';

/// Controller GetX yang menampung seluruh state dan logika bisnis aplikasi Counter.
/// Memindahkan seluruh logika yang sebelumnya berada di StatefulWidget (setState)
/// ke dalam class controller terpisah.
class CounterController extends GetxController {
  // Index tab aktif pada navigasi utama (0 = Versi Obx, 1 = Versi GetBuilder)
  final RxInt currentTabIndex = 0.obs;

  // ===========================================================================
  // 1. STATE REACTIVE (.obs) — digunakan oleh Obx di CounterObxPage
  // ===========================================================================
  // Variabel bertipe RxInt (.obs) secara otomatis memberi tahu widget Obx
  // setiap kali nilainya berubah, tanpa perlu memanggil update() atau setState().
  final RxInt counter = 0.obs;

  /// Menambah nilai counter reactive (+1) tanpa perlu memanggil update().
  void increment() {
    counter.value++;
    _checkMilestone(counter.value);
  }

  /// Mengurangi nilai counter reactive (-1), dengan batas minimum 0.
  void decrement() {
    if (counter.value > 0) {
      counter.value--;
    } else {
      _showMinLimitSnackbar();
    }
  }

  /// Menampilkan dialog konfirmasi sebelum mereset counter reactive ke 0.
  void reset() {
    _showResetConfirmationDialog(() {
      counter.value = 0;
    });
  }

  // ===========================================================================
  // 2. STATE NON-REACTIVE (Manual) — digunakan oleh GetBuilder di CounterGetBuilderPage
  // ===========================================================================
  // Variabel int biasa (bukan .obs) tidak melacak perubahan secara otomatis.
  // Kita wajib memanggil update() secara manual agar GetBuilder me-rebuild UI.
  int manualCounter = 0;

  /// Menambah nilai counter manual (+1) lalu memanggil update() agar UI GetBuilder berubah.
  void incrementManual() {
    manualCounter++;
    update();
    _checkMilestone(manualCounter);
  }

  /// Mengurangi nilai counter manual (-1) dengan batas minimum 0 dan update() manual.
  void decrementManual() {
    if (manualCounter > 0) {
      manualCounter--;
      update();
    } else {
      _showMinLimitSnackbar();
    }
  }

  /// Menampilkan dialog konfirmasi sebelum mereset counter manual ke 0 + update().
  void resetManual() {
    _showResetConfirmationDialog(() {
      manualCounter = 0;
      update();
    });
  }

  // ===========================================================================
  // 3. NAVIGASI TAB & HELPER BERSAMA (SnackBar & Dialog tanpa BuildContext)
  // ===========================================================================

  /// Mengubah tab halaman aktif antara versi Obx dan versi GetBuilder.
  void changeTab(int index) {
    currentTabIndex.value = index;
  }

  /// Menampilkan Get.snackbar() ucapan selamat saat counter mencapai kelipatan 10
  /// (10, 20, 30, ...) tanpa memerlukan BuildContext.
  void _checkMilestone(int value) {
    if (value > 0 && value % 10 == 0) {
      Get.snackbar(
        'Selamat!',
        'Counter berhasil mencapai kelipatan 10 ($value)!',
        snackPosition: SnackPosition.TOP,
        backgroundColor: Colors.indigo.shade700,
        colorText: Colors.white,
        icon: const Icon(Icons.celebration, color: Colors.amberAccent),
        margin: const EdgeInsets.all(12),
        borderRadius: 12,
        duration: const Duration(seconds: 3),
      );
    }
  }

  /// Menampilkan Get.snackbar() jika counter sudah bernilai 0 saat tombol Kurang ditekan.
  void _showMinLimitSnackbar() {
    Get.snackbar(
      'Batas Minimum',
      'Nilai counter sudah 0, tidak dapat dikurangi lagi.',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.amber.shade800,
      colorText: Colors.white,
      icon: const Icon(Icons.info_outline, color: Colors.white),
      margin: const EdgeInsets.all(12),
      borderRadius: 12,
      duration: const Duration(seconds: 2),
    );
  }

  /// Menampilkan Get.defaultDialog() konfirmasi ("Yakin reset?") tanpa BuildContext
  /// sebelum menjalankan aksi reset ke 0.
  void _showResetConfirmationDialog(VoidCallback onConfirm) {
    Get.defaultDialog(
      title: 'Konfirmasi Reset',
      titleStyle: const TextStyle(fontWeight: FontWeight.bold),
      middleText: 'Yakin reset?',
      textCancel: 'Batal',
      textConfirm: 'Ya, Reset',
      confirmTextColor: Colors.white,
      buttonColor: Colors.indigo,
      cancelTextColor: Colors.indigo,
      radius: 16,
      onConfirm: () {
        onConfirm();
        Get.back();
      },
    );
  }
}
