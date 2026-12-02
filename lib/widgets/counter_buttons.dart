import 'package:flutter/material.dart';

/// Widget terpisah untuk tombol aksi counter (Kurang, Tambah, Reset).
/// Menerima 3 callback function ([onAdd], [onSubtract], [onReset]) dari parent.
class CounterButtons extends StatelessWidget {
  final VoidCallback onAdd;
  final VoidCallback onSubtract;
  final VoidCallback onReset;

  const CounterButtons({
    super.key,
    required this.onAdd,
    required this.onSubtract,
    required this.onReset,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Tombol Kurang (-1)
            Expanded(
              child: FilledButton.tonalIcon(
                key: const Key('btn_subtract'),
                onPressed: onSubtract,
                icon: const Icon(Icons.remove, size: 22),
                label: const Text(
                  'Kurang (-1)',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                style: FilledButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  backgroundColor:
                      theme.colorScheme.errorContainer.withValues(alpha: 0.8),
                  foregroundColor: theme.colorScheme.onErrorContainer,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 16),

            // Tombol Tambah (+1)
            Expanded(
              child: FilledButton.icon(
                key: const Key('btn_add'),
                onPressed: onAdd,
                icon: const Icon(Icons.add, size: 22),
                label: const Text(
                  'Tambah (+1)',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                style: FilledButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 14),

        // Tombol Reset (0)
        SizedBox(
          width: double.infinity,
          child: OutlinedButton.icon(
            key: const Key('btn_reset'),
            onPressed: onReset,
            icon: const Icon(Icons.restart_alt, size: 20),
            label: const Text(
              'Reset ke 0',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            style: OutlinedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 14),
              foregroundColor: theme.colorScheme.secondary,
              side: BorderSide(
                color: theme.colorScheme.secondary.withValues(alpha: 0.6),
                width: 1.5,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
