import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/counter_controller.dart';
import '../widgets/counter_buttons.dart';
import '../widgets/counter_display.dart';

/// Versi 1: Halaman Counter menggunakan State Management Reactive (Obx + .obs).
///
/// Perilaku Obx:
/// - Menggunakan variabel observable (.obs), sehingga widget Obx otomatis
///   berlangganan (subscribe) ke perubahan nilai controller.counter.
/// - Setiap kali nilai .obs berubah, hanya widget di dalam Obx() yang di-rebuild
///   secara otomatis tanpa perlu memanggil update() ataupun setState().
class CounterObxPage extends GetView<CounterController> {
  const CounterObxPage({super.key});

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
              // Banner penjelas pendekatan Reactive (Obx)
              Card(
                color: theme.colorScheme.primaryContainer.withValues(alpha: 0.45),
                child: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(
                        Icons.bolt,
                        color: theme.colorScheme.primary,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Versi 1: Reactive State (Obx + .obs)',
                              style: theme.textTheme.titleSmall?.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'UI dibungkus Obx() dan otomatis ter-update saat '
                              'counter.value (.obs) berubah tanpa update() atau setState().',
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

              // Hanya widget CounterDisplay di dalam Obx yang di-rebuild saat counter.value berubah
              Obx(
                () => CounterDisplay(
                  counter: controller.counter.value,
                  badgeLabel: 'COUNTER REACTIVE (OBX)',
                ),
              ),
              const SizedBox(height: 16),

              // Tombol aksi meneruskan event langsung ke CounterController
              CounterButtons(
                onAdd: controller.increment,
                onSubtract: controller.decrement,
                onReset: controller.reset,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
