import 'package:material_ui/material_ui.dart';

import '../core/app_constants.dart';
import '../core/layout_breakpoints.dart';
import '../widgets/summary_stat_card.dart';

/// Overview dashboard styled after the template hero layout with responsive KPI grid.
class OverviewScreen extends StatelessWidget {
  const OverviewScreen({
    super.key,
    this.onViewFines,
    this.onLogFine,
  });

  final VoidCallback? onViewFines;
  final VoidCallback? onLogFine;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return LayoutBuilder(
      builder: (context, constraints) {
        final sizeClass = LayoutBreakpoints.fromWidth(constraints.maxWidth);
        final horizontalPadding = sizeClass.isCompact ? 16.0 : 24.0;
        final statsPerRow = sizeClass.isCompact ? 2 : 4;
        const spacing = 12.0;
        final availableWidth = constraints.maxWidth - (horizontalPadding * 2);
        final cardWidth =
            ((availableWidth - (spacing * (statsPerRow - 1))) / statsPerRow).floorToDouble();

        final statCards = <Widget>[
          SummaryStatCard(
            label: 'Unpaid total',
            value: '${AppConstants.defaultCurrencySymbol}0.00',
            icon: Icons.pending_actions_outlined,
          ),
          SummaryStatCard(
            label: 'Overdue fines',
            value: '0',
            icon: Icons.warning_amber_outlined,
            accentColor: colors.error,
          ),
          SummaryStatCard(
            label: 'Paid total',
            value: '${AppConstants.defaultCurrencySymbol}0.00',
            icon: Icons.check_circle_outline,
            accentColor: colors.secondary,
          ),
          const SummaryStatCard(
            label: 'Vehicles',
            value: '0',
            icon: Icons.directions_car_outlined,
          ),
        ];

        return ListView(
          padding: EdgeInsets.fromLTRB(horizontalPadding, 20, horizontalPadding, 24),
          children: [
            Container(
              padding: EdgeInsets.all(sizeClass.isCompact ? 20 : 26),
              decoration: BoxDecoration(
                gradient: LinearGradient(colors: [colors.primary, colors.tertiary]),
                borderRadius: BorderRadius.circular(24),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'STAY AHEAD OF DUE DATES',
                    style: TextStyle(
                      color: Colors.white70,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 0.6,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Track and settle traffic fines effortlessly',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: sizeClass.isCompact ? 22 : 26,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 18),
                  Wrap(
                    spacing: 10,
                    runSpacing: 10,
                    children: [
                      if (onLogFine != null)
                        FilledButton.icon(
                          onPressed: onLogFine,
                          style: FilledButton.styleFrom(
                            backgroundColor: Colors.white,
                            foregroundColor: colors.primary,
                          ),
                          icon: const Icon(Icons.add),
                          label: const Text('Log a fine'),
                        ),
                      if (onViewFines != null)
                        OutlinedButton.icon(
                          onPressed: onViewFines,
                          style: OutlinedButton.styleFrom(
                            foregroundColor: Colors.white,
                            side: const BorderSide(color: Colors.white54),
                          ),
                          icon: const Icon(Icons.receipt_long_outlined),
                          label: const Text('View fines'),
                        ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            Text(
              'Summary',
              style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: spacing,
              runSpacing: spacing,
              children: [
                for (final card in statCards)
                  SizedBox(
                    width: cardWidth > 0 ? cardWidth : double.infinity,
                    child: card,
                  ),
              ],
            ),
            const SizedBox(height: 20),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Upcoming due dates',
                      style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'No unpaid fines recorded yet. Live KPI totals and due alerts will connect in Milestone M5.',
                      style: textTheme.bodyMedium?.copyWith(color: colors.onSurfaceVariant),
                    ),
                  ],
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
