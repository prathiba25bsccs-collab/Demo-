import 'package:material_ui/material_ui.dart';

import '../core/app_constants.dart';
import '../core/layout_breakpoints.dart';
import '../data/sample_challans.dart';
import '../models/traffic_fine.dart';
import '../theme/traffic_fine_theme.dart';
import '../utils/formatters.dart';
import '../widgets/empty_state_view.dart';
import '../widgets/fine_status_badge.dart';

/// Settled challan payment history page hosted inside [ResponsiveAppShell].
///
/// Kept separate from the template's core `history_screen.dart`.
class ChallanHistoryScreen extends StatelessWidget {
  const ChallanHistoryScreen({
    super.key,
    this.fines,
  });

  final List<TrafficFine>? fines;

  @override
  Widget build(BuildContext context) {
    final activeFines = fines ?? SampleChallans.challans();
    final paidChallans = activeFines
        .where((fine) => fine.status == FineStatus.paid)
        .toList()
      ..sort((a, b) {
        final aDate = a.paidDate ?? a.issuedDate;
        final bDate = b.paidDate ?? b.issuedDate;
        return bDate.compareTo(aDate);
      });

    if (paidChallans.isEmpty) {
      return const EmptyStateView(
        icon: Icons.history_outlined,
        title: 'No payment history yet',
        message: 'Settled challans and payment receipts will appear here.',
      );
    }

    final totalPaid =
        paidChallans.fold<double>(0, (sum, fine) => sum + fine.amount);
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return LayoutBuilder(
      builder: (context, constraints) {
        final sizeClass = LayoutBreakpoints.fromWidth(constraints.maxWidth);
        final horizontalPadding = sizeClass.isCompact ? 16.0 : 24.0;

        return ListView(
          padding: EdgeInsets.fromLTRB(horizontalPadding, 20, horizontalPadding, 24),
          children: [
            Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
                side: BorderSide(
                  color: TrafficFineTheme.paidGreen.withValues(alpha: 0.35),
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: TrafficFineTheme.paidGreen.withValues(alpha: 0.14),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: const Icon(
                        Icons.verified_rounded,
                        color: TrafficFineTheme.paidGreen,
                        size: 26,
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Payment History',
                            style: textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            '${paidChallans.length} settled challans · ${Formatters.currency(totalPaid, symbol: AppConstants.defaultCurrencySymbol)} total paid',
                            style: textTheme.bodySmall?.copyWith(
                              color: colors.onSurfaceVariant,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            for (var i = 0; i < paidChallans.length; i++) ...[
              _HistoryRecordCard(challan: paidChallans[i]),
              if (i < paidChallans.length - 1) const SizedBox(height: 12),
            ],
          ],
        );
      },
    );
  }
}

class _HistoryRecordCard extends StatelessWidget {
  const _HistoryRecordCard({required this.challan});

  final TrafficFine challan;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final settledDate = challan.paidDate ?? challan.issuedDate;

    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: BorderSide(color: colors.outlineVariant.withValues(alpha: 0.6)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: TrafficFineTheme.paidGreen.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(
                Icons.receipt_outlined,
                color: TrafficFineTheme.paidGreen,
                size: 20,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    challan.category,
                    style: textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w800),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    '${challan.ticketNumber} · ${challan.plateNumber}',
                    style: textTheme.bodySmall?.copyWith(
                      color: colors.onSurfaceVariant,
                      fontWeight: FontWeight.w600,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Paid ${Formatters.shortDate(settledDate)}${challan.notes.isNotEmpty ? ' · ${challan.notes}' : ''}',
                    style: textTheme.bodySmall?.copyWith(
                      color: colors.onSurfaceVariant,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            const SizedBox(width: 10),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  Formatters.currency(
                    challan.amount,
                    symbol: AppConstants.defaultCurrencySymbol,
                  ),
                  style: textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w800),
                ),
                const SizedBox(height: 6),
                const FineStatusBadge(status: FineStatus.paid),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
