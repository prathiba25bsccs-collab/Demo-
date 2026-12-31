import 'package:material_ui/material_ui.dart';

import '../models/traffic_fine.dart';
import '../theme/traffic_fine_theme.dart';

/// Semantic status pill displaying Paid, Unpaid, Contested, or Overdue state
/// with accessible contrast across light and dark modes.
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
    final (label, tint) = switch ((status, isOverdue)) {
      (FineStatus.paid, _) => ('Paid', TrafficFineTheme.paidColor(context)),
      (FineStatus.contested, _) =>
        ('Contested', TrafficFineTheme.contestedColor(context)),
      (FineStatus.unpaid, true) =>
        ('Overdue', TrafficFineTheme.overdueColor(context)),
      (FineStatus.unpaid, false) =>
        ('Unpaid', TrafficFineTheme.pendingColor(context)),
    };

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
      decoration: BoxDecoration(
        color: tint.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: tint.withValues(alpha: 0.28)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 6,
            height: 6,
            decoration: BoxDecoration(
              color: tint,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 5),
          Text(
            label,
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: tint,
                  fontWeight: FontWeight.w700,
                ),
          ),
        ],
      ),
    );
  }
}
