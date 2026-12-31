import 'package:material_ui/material_ui.dart';

import '../core/app_constants.dart';
import '../core/layout_breakpoints.dart';
import '../data/sample_challans.dart';
import '../models/traffic_fine.dart';
import '../utils/formatters.dart';
import '../widgets/empty_state_view.dart';
import '../widgets/fine_status_badge.dart';

enum _ChallanFilter {
  all('All'),
  pending('Pending'),
  overdue('Overdue'),
  contested('Contested'),
  paid('Paid');

  const _ChallanFilter(this.label);
  final String label;
}

/// Filterable list of traffic challans hosted inside [ResponsiveAppShell].
class FinesListScreen extends StatefulWidget {
  const FinesListScreen({
    super.key,
    this.fines,
  });

  final List<TrafficFine>? fines;

  @override
  State<FinesListScreen> createState() => _FinesListScreenState();
}

class _FinesListScreenState extends State<FinesListScreen> {
  _ChallanFilter _selectedFilter = _ChallanFilter.all;

  List<TrafficFine> _applyFilter(List<TrafficFine> source) {
    final filtered = switch (_selectedFilter) {
      _ChallanFilter.all => source,
      _ChallanFilter.pending =>
        source.where((fine) => fine.status != FineStatus.paid).toList(),
      _ChallanFilter.overdue =>
        source.where((fine) => fine.isOverdue).toList(),
      _ChallanFilter.contested =>
        source.where((fine) => fine.status == FineStatus.contested).toList(),
      _ChallanFilter.paid =>
        source.where((fine) => fine.status == FineStatus.paid).toList(),
    };
    return List<TrafficFine>.from(filtered)
      ..sort((a, b) => b.issuedDate.compareTo(a.issuedDate));
  }

  static IconData _categoryIcon(String category) {
    return switch (category.toLowerCase()) {
      'speeding' => Icons.speed_rounded,
      'red light' => Icons.traffic_rounded,
      'parking' => Icons.local_parking_rounded,
      'no helmet / seatbelt' => Icons.health_and_safety_outlined,
      'lane violation' => Icons.alt_route_rounded,
      'expired documents' => Icons.description_outlined,
      _ => Icons.receipt_long_outlined,
    };
  }

  @override
  Widget build(BuildContext context) {
    final allFines = widget.fines ?? SampleChallans.challans();
    final filtered = _applyFilter(allFines);
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return LayoutBuilder(
      builder: (context, constraints) {
        final sizeClass = LayoutBreakpoints.fromWidth(constraints.maxWidth);
        final horizontalPadding = sizeClass.isCompact ? 16.0 : 24.0;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: EdgeInsets.fromLTRB(horizontalPadding, 20, horizontalPadding, 8),
              child: Row(
                children: [
                  Icon(Icons.receipt_long_rounded, color: colors.primary, size: 22),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Challans',
                      style: textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800),
                    ),
                  ),
                  Text(
                    '${filtered.length} shown',
                    style: textTheme.bodySmall?.copyWith(
                      color: colors.onSurfaceVariant,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: EdgeInsets.symmetric(horizontal: horizontalPadding, vertical: 6),
              child: Row(
                children: [
                  for (final filter in _ChallanFilter.values) ...[
                    ChoiceChip(
                      label: Text(filter.label),
                      selected: _selectedFilter == filter,
                      onSelected: (_) => setState(() => _selectedFilter = filter),
                    ),
                    const SizedBox(width: 8),
                  ],
                ],
              ),
            ),
            const SizedBox(height: 6),
            Expanded(
              child: filtered.isEmpty
                  ? EmptyStateView(
                      icon: Icons.receipt_long_outlined,
                      title: 'No matching challans',
                      message:
                          'No traffic challans match the "${_selectedFilter.label}" filter.',
                    )
                  : ListView.separated(
                      padding: EdgeInsets.fromLTRB(
                        horizontalPadding,
                        6,
                        horizontalPadding,
                        24,
                      ),
                      itemCount: filtered.length,
                      separatorBuilder: (_, _) => const SizedBox(height: 12),
                      itemBuilder: (context, index) {
                        final challan = filtered[index];
                        return Card(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                            side: BorderSide(
                              color: colors.outlineVariant.withValues(alpha: 0.6),
                            ),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(16),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  padding: const EdgeInsets.all(10),
                                  decoration: BoxDecoration(
                                    color: colors.surfaceContainerHighest
                                        .withValues(alpha: 0.8),
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Icon(
                                    _categoryIcon(challan.category),
                                    size: 20,
                                    color: colors.onSurfaceVariant,
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        challan.category,
                                        style: textTheme.titleSmall?.copyWith(
                                          fontWeight: FontWeight.w800,
                                        ),
                                      ),
                                      const SizedBox(height: 3),
                                      Text(
                                        '${challan.ticketNumber} · ${challan.plateNumber}',
                                        style: textTheme.bodySmall?.copyWith(
                                          color: colors.onSurfaceVariant,
                                          fontWeight: FontWeight.w600,
                                        ),
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                      if (challan.location.isNotEmpty) ...[
                                        const SizedBox(height: 2),
                                        Text(
                                          '${challan.location} · Due ${Formatters.shortDate(challan.dueDate)}',
                                          style: textTheme.bodySmall?.copyWith(
                                            color: colors.onSurfaceVariant,
                                          ),
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ],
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
                                      style: textTheme.titleSmall?.copyWith(
                                        fontWeight: FontWeight.w800,
                                      ),
                                    ),
                                    const SizedBox(height: 6),
                                    FineStatusBadge(
                                      status: challan.status,
                                      isOverdue: challan.isOverdue,
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ],
        );
      },
    );
  }
}
