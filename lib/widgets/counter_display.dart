import 'package:flutter/material.dart';

/// Widget terpisah untuk menampilkan nilai angka counter dan statusnya.
/// Dapat digunakan ulang oleh halaman versi Obx maupun versi GetBuilder.
class CounterDisplay extends StatelessWidget {
  final int counter;
  final String badgeLabel;

  const CounterDisplay({
    super.key,
    required this.counter,
    this.badgeLabel = 'NILAI COUNTER SAAT INI',
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isZero = counter == 0;
    final isMilestone = counter > 0 && counter % 10 == 0;

    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: BorderSide(
          color: theme.colorScheme.outlineVariant.withValues(alpha: 0.5),
        ),
      ),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 20),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              theme.colorScheme.primaryContainer.withValues(alpha: 0.3),
              theme.colorScheme.surface,
            ],
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.analytics_outlined,
                  size: 20,
                  color: theme.colorScheme.primary,
                ),
                const SizedBox(width: 8),
                Flexible(
                  child: Text(
                    badgeLabel,
                    style: theme.textTheme.labelLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.1,
                      color: theme.colorScheme.primary,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 220),
              transitionBuilder: (child, animation) {
                return ScaleTransition(scale: animation, child: child);
              },
              child: Text(
                '$counter',
                key: ValueKey<int>(counter),
                style: theme.textTheme.displayLarge?.copyWith(
                  fontWeight: FontWeight.w900,
                  fontSize: 64,
                  color: isZero
                      ? theme.colorScheme.onSurfaceVariant
                      : theme.colorScheme.primary,
                ),
              ),
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
              decoration: BoxDecoration(
                color: isZero
                    ? Colors.amber.withValues(alpha: 0.15)
                    : isMilestone
                        ? Colors.indigo.withValues(alpha: 0.15)
                        : Colors.green.withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(30),
                border: Border.all(
                  color: isZero
                      ? Colors.amber.shade700
                      : isMilestone
                          ? Colors.indigo.shade700
                          : Colors.green.shade700,
                  width: 1,
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    isZero
                        ? Icons.info_outline
                        : isMilestone
                            ? Icons.celebration
                            : Icons.check_circle_outline,
                    size: 16,
                    color: isZero
                        ? Colors.amber.shade800
                        : isMilestone
                            ? Colors.indigo.shade800
                            : Colors.green.shade800,
                  ),
                  const SizedBox(width: 6),
                  Flexible(
                    child: Text(
                      isZero
                          ? 'Counter 0 (Batas Minimum)'
                          : isMilestone
                              ? 'Kelipatan 10 Tercapai! ($counter)'
                              : 'Nilai Aktif: $counter',
                      style: theme.textTheme.bodySmall?.copyWith(
                        fontWeight: FontWeight.w600,
                        color: isZero
                            ? Colors.amber.shade900
                            : isMilestone
                                ? Colors.indigo.shade900
                                : Colors.green.shade900,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
