import 'package:material_ui/material_ui.dart';

import '../models/traffic_fine.dart';

/// Semantic status chip displaying Paid, Unpaid, Contested, or Overdue state.
class FineStatusBadge extends StatelessWidget {
  const FineStatusBadge({
    super.key,
    required this.status,
    this.isOverdue = false,
  });

  final FineStatus status;
  final bool isOverdue;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    final (label, background, foreground) = switch ((status, isOverdue)) {
      (FineStatus.paid, _) => ('Paid', colors.secondaryContainer, colors.onSecondaryContainer),
      (FineStatus.contested, _) => ('Contested', colors.tertiaryContainer, colors.onTertiaryContainer),
      (FineStatus.unpaid, true) => ('Overdue', colors.errorContainer, colors.onErrorContainer),
      (FineStatus.unpaid, false) => ('Unpaid', colors.primaryContainer, colors.onPrimaryContainer),
    };

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        label,
        style: Theme.of(context).textTheme.labelSmall?.copyWith(
              color: foreground,
              fontWeight: FontWeight.w700,
            ),
      ),
    );
  }
}
