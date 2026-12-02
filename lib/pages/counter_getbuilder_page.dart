import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/counter_controller.dart';
import '../widgets/counter_buttons.dart';
import '../widgets/counter_display.dart';

/// Versi 2: Halaman Counter menggunakan State Management Manual (GetBuilder + update()).
///
/// Perbandingan perilaku GetBuilder vs Obx:
/// 1. GetBuilder tidak menggunakan stream/.obs (non-reactive). Controller memakai
///    variabel biasa (`int manualCounter`) dan wajib memanggil `update()` secara
///    manual agar UI melakukan rebuild. Jika lupa memanggil `update()`, UI tidak berubah.
/// 2. Obx menggunakan variabel reactive (`.obs`) berbasis stream yang otomatis
///    me-rebuild UI setiap kali nilai berubah, tanpa perlu memanggil `update()`.
/// 3. GetBuilder lebih hemat memori karena tidak membuat listener/stream per variabel,
///    sehingga cocok untuk state sederhana atau pembaruan banyak variabel sekaligus,
///    sedangkan Obx lebih praktis dan deklaratif untuk perubahan UI yang reaktif.
class CounterGetBuilderPage extends GetView<CounterController> {
  const CounterGetBuilderPage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 500),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Banner penjelas pendekatan Manual (GetBuilder)
              Card(
                color: theme.colorScheme.secondaryContainer.withValues(alpha: 0.5),
                child: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(
                        Icons.tune,
                        color: theme.colorScheme.secondary,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Versi 2: Manual Update (GetBuilder + update())',
                              style: theme.textTheme.titleSmall?.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'Menggunakan int biasa (bukan .obs). UI hanya di-rebuild '
                              'saat controller memanggil update() secara manual.',
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: theme.colorScheme.onSurfaceVariant,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 14),

              // GetBuilder me-rebuild CounterDisplay hanya ketika update() dipanggil di controller
              GetBuilder<CounterController>(
                builder: (ctrl) => CounterDisplay(
                  counter: ctrl.manualCounter,
                  badgeLabel: 'COUNTER MANUAL (GETBUILDER)',
                ),
              ),
              const SizedBox(height: 16),

              // Tombol aksi memanggil method manual di CounterController (yang memanggil update())
              CounterButtons(
                onAdd: controller.incrementManual,
                onSubtract: controller.decrementManual,
                onReset: controller.resetManual,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
