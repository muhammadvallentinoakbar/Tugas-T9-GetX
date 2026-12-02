# Tugas Praktikum Pertemuan 9 — Mobile Programming
## Refactor Aplikasi Counter ke GetX (`Obx` vs `GetBuilder`)

Repositori ini berisi hasil refactor aplikasi Counter dari Tugas Praktikum 7 (yang sebelumnya memakai `setState()`) menjadi menggunakan **GetX** tanpa `setState()` sama sekali.

---

## Ringkasan Implementasi

1. **`CounterController` (`GetxController`)**: Seluruh logika tambah (`+1`), kurang (`-1`, tidak boleh minus), dan reset (`0`) dipindahkan ke `lib/controllers/counter_controller.dart`.
2. **Versi 1 — Reactive (`Obx` + `.obs`)**: Menggunakan `final RxInt counter = 0.obs;` di controller dan `Obx(() => ...)` di `lib/pages/counter_obx_page.dart`. UI ter-update otomatis tanpa `setState()` maupun `update()`.
3. **Versi 2 — Manual (`GetBuilder` + `update()`)**: Menggunakan `int manualCounter = 0;` di controller dengan pemanggilan `update()` secara manual pada `incrementManual()`, `decrementManual()`, dan `resetManual()`, ditampilkan lewat `GetBuilder<CounterController>` di `lib/pages/counter_getbuilder_page.dart` beserta komentar perbandingan perilakunya.
4. **SnackBar Kelipatan 10**: Setiap kali counter mencapai kelipatan 10 (`10, 20, 30, ...`), aplikasi memanggil `Get.snackbar()` ucapan selamat tanpa `BuildContext`.
5. **Dialog Konfirmasi Reset**: Tombol Reset memunculkan `Get.defaultDialog()` dengan pesan `"Yakin reset?"` tanpa `BuildContext` sebelum mengembalikan nilai counter ke `0`.

---

## Struktur File (`lib/`)

```text
lib/
├── main.dart                          # GetMaterialApp, initialBinding, & CounterHomePage (tanpa setState)
├── controllers/
│   └── counter_controller.dart        # CounterController extends GetxController (state .obs & manual, snackbar, dialog)
├── pages/
│   ├── counter_obx_page.dart          # Versi 1: Halaman Counter menggunakan Obx (reactive)
│   └── counter_getbuilder_page.dart   # Versi 2: Halaman Counter menggunakan GetBuilder + komentar perbandingan
└── widgets/
    ├── counter_display.dart           # Komponen tampilan angka counter
    └── counter_buttons.dart           # Komponen tombol Kurang, Tambah, dan Reset
```

---

## Perbandingan Singkat `Obx` vs `GetBuilder`

| Aspek | `Obx` (`.obs`) | `GetBuilder` (`update()`) |
|:--|:--|:--|
| **Sifat** | Reactive (berbasis stream/observable) | Non-reactive (pembaruan manual) |
| **Pembaruan UI** | Otomatis saat nilai `.obs` berubah | Hanya rebuild saat `update()` dipanggil di controller |
| **Penggunaan Memori** | Sedikit lebih besar karena membuat listener untuk tiap `.obs` | Lebih ringan karena tidak memakai stream per variabel |
| **Kelebihan** | Praktis dan deklaratif untuk state dinamis | Kontrol penuh kapan UI di-rebuild & efisien untuk batch update |

---

## Screenshot Aplikasi (`screenshots/`)

| 1. Versi `Obx` | 2. Versi `GetBuilder` |
| :---: | :---: |
| ![Versi Obx](screenshots/1_versi_obx.png) | ![Versi GetBuilder](screenshots/2_versi_getbuilder.png) |
| **3. SnackBar Kelipatan 10** | **4. Dialog Konfirmasi Reset** |
| ![SnackBar Kelipatan 10](screenshots/3_snackbar_kelipatan_10.png) | ![Dialog Konfirmasi Reset](screenshots/4_dialog_konfirmasi_reset.png) |

---

## Verifikasi & Pengujian

```shell
flutter analyze
flutter test
```
