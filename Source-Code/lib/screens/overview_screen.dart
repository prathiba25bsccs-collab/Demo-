import 'package:material_ui/material_ui.dart';

import '../core/app_constants.dart';
import '../core/layout_breakpoints.dart';
import '../data/sample_challans.dart';
import '../models/traffic_fine.dart';
import '../models/vehicle.dart';
import '../theme/traffic_fine_theme.dart';
import '../utils/formatters.dart';
import '../widgets/fine_status_badge.dart';
import '../widgets/summary_stat_card.dart';

/// Automobile-themed dashboard featuring Total, Pending, and Paid challan
/// summary cards, fleet snapshot, and recent challan activity.
class OverviewScreen extends StatelessWidget {
  const OverviewScreen({
    super.key,
    this.onViewFines,
    this.onLogFine,
    this.fines,
    this.vehicles,
  });

  final VoidCallback? onViewFines;
  final VoidCallback? onLogFine;

  /// Optional live data sources. Falls back to [SampleChallans] when omitted.
  final List<TrafficFine>? fines;
  final List<Vehicle>? vehicles;

  @override
  Widget build(BuildContext context) {
    final activeFines = fines ?? SampleChallans.challans();
    final activeVehicles = vehicles ?? SampleChallans.vehicles();

    final pendingFines =
        activeFines.where((fine) => fine.status != FineStatus.paid).toList();
    final paidFines =
        activeFines.where((fine) => fine.status == FineStatus.paid).toList();
    final overdueCount = pendingFines.where((fine) => fine.isOverdue).length;
    final contestedCount =
        pendingFines.where((fine) => fine.status == FineStatus.contested).length;

    final totalAmount =
        activeFines.fold<double>(0, (sum, fine) => sum + fine.amount);
    final pendingAmount =
        pendingFines.fold<double>(0, (sum, fine) => sum + fine.amount);
    final paidAmount =
        paidFines.fold<double>(0, (sum, fine) => sum + fine.amount);

    final totalCount = activeFines.length;
    final pendingRatio = totalCount == 0 ? 0.0 : pendingFines.length / totalCount;
    final paidRatio = totalCount == 0 ? 0.0 : paidFines.length / totalCount;
    final paidPercent = (paidRatio * 100).round();

    final pendingSubtitleParts = <String>[
      if (overdueCount > 0) '$overdueCount overdue',
      if (contestedCount > 0) '$contestedCount contested',
    ];
    final pendingSubtitle = pendingSubtitleParts.isEmpty
        ? 'No overdue tickets'
        : pendingSubtitleParts.join(' · ');

    final recentFines = List<TrafficFine>.from(activeFines)
      ..sort((a, b) => b.issuedDate.compareTo(a.issuedDate));
    final displayedRecent = recentFines.take(5).toList();

    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return LayoutBuilder(
      builder: (context, constraints) {
        final sizeClass = LayoutBreakpoints.fromWidth(constraints.maxWidth);
        final isCompact = sizeClass.isCompact;
        final isWide = constraints.maxWidth >= 920;
        final horizontalPadding = isCompact ? 16.0 : 24.0;
        final availableWidth = constraints.maxWidth - (horizontalPadding * 2);
        const spacing = 12.0;

        final totalCard = SummaryStatCard(
          label: 'Total Challans',
          value: '$totalCount',
          amountText: Formatters.currency(
            totalAmount,
            symbol: AppConstants.defaultCurrencySymbol,
          ),
          subtitle: 'Across ${activeVehicles.length} tracked vehicles',
          badgeText: 'All records',
          icon: Icons.receipt_long_rounded,
          accentColor: colors.primary,
          progress: totalCount == 0 ? 0.0 : 1.0,
        );

        final pendingCard = SummaryStatCard(
          label: 'Pending Challans',
          value: '${pendingFines.length}',
          amountText: Formatters.currency(
            pendingAmount,
            symbol: AppConstants.defaultCurrencySymbol,
          ),
          subtitle: pendingSubtitle,
          badgeText: overdueCount > 0 ? '$overdueCount overdue' : 'Action due',
          icon: Icons.hourglass_top_rounded,
          accentColor: overdueCount > 0
              ? TrafficFineTheme.overdueRed
              : TrafficFineTheme.pendingAmber,
          progress: pendingRatio,
        );

        final paidCard = SummaryStatCard(
          label: 'Paid Challans',
          value: '${paidFines.length}',
          amountText: Formatters.currency(
            paidAmount,
            symbol: AppConstants.defaultCurrencySymbol,
          ),
          subtitle: '$paidPercent% cleared',
          badgeText: 'Settled',
          icon: Icons.verified_rounded,
          accentColor: TrafficFineTheme.paidGreen,
          progress: paidRatio,
        );

        final thirdCardWidth =
            ((availableWidth - (spacing * 2)) / 3).floorToDouble();
        final halfCardWidth =
            ((availableWidth - spacing) / 2).floorToDouble();

        final fleetCard = _FleetSnapshotCard(
          vehicles: activeVehicles,
          fines: activeFines,
        );

        final recentCard = _RecentChallansCard(
          challans: displayedRecent,
          onViewAll: onViewFines,
        );

        return ListView(
          padding: EdgeInsets.fromLTRB(
            horizontalPadding,
            20,
            horizontalPadding,
            24,
          ),
          children: [
            _AutomobileHeroBanner(
              isCompact: isCompact,
              vehicleCount: activeVehicles.length,
              paidPercent: paidPercent,
              pendingAmount: pendingAmount,
              onLogFine: onLogFine,
              onViewFines: onViewFines,
            ),
            const SizedBox(height: 22),
            Row(
              children: [
                Text(
                  'Challan Summary',
                  style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
                ),
                const SizedBox(width: 8),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(
                    color: colors.secondaryContainer.withValues(alpha: 0.7),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    'Sample data',
                    style: textTheme.labelSmall?.copyWith(
                      color: colors.onSecondaryContainer,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            if (isCompact) ...[
              totalCard,
              const SizedBox(height: spacing),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(width: halfCardWidth, child: pendingCard),
                  const SizedBox(width: spacing),
                  SizedBox(width: halfCardWidth, child: paidCard),
                ],
              ),
            ] else
              Wrap(
                spacing: spacing,
                runSpacing: spacing,
                children: [
                  SizedBox(width: thirdCardWidth, child: totalCard),
                  SizedBox(width: thirdCardWidth, child: pendingCard),
                  SizedBox(width: thirdCardWidth, child: paidCard),
                ],
              ),
            const SizedBox(height: 22),
            if (isWide)
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(flex: 2, child: fleetCard),
                  const SizedBox(width: 16),
                  Expanded(flex: 3, child: recentCard),
                ],
              )
            else ...[
              fleetCard,
              const SizedBox(height: 16),
              recentCard,
            ],
          ],
        );
      },
    );
  }
}

class _AutomobileHeroBanner extends StatelessWidget {
  const _AutomobileHeroBanner({
    required this.isCompact,
    required this.vehicleCount,
    required this.paidPercent,
    required this.pendingAmount,
    this.onLogFine,
    this.onViewFines,
  });

  final bool isCompact;
  final int vehicleCount;
  final int paidPercent;
  final double pendingAmount;
  final VoidCallback? onLogFine;
  final VoidCallback? onViewFines;

  @override
  Widget build(BuildContext context) {
    final pendingFormatted = Formatters.currency(
      pendingAmount,
      symbol: AppConstants.defaultCurrencySymbol,
    );

    return ClipRRect(
      borderRadius: BorderRadius.circular(24),
      child: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              TrafficFineTheme.asphaltDark,
              TrafficFineTheme.highwayBlue,
              TrafficFineTheme.dashboardCyan,
            ],
          ),
        ),
        child: Stack(
          children: [
            Positioned(
              right: -18,
              bottom: -22,
              child: Icon(
                Icons.directions_car_filled_rounded,
                size: isCompact ? 136 : 184,
                color: Colors.white.withValues(alpha: 0.09),
              ),
            ),
            Padding(
              padding: EdgeInsets.all(isCompact ? 20 : 28),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.14),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: Colors.white24),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.speed_rounded, color: Colors.white, size: 14),
                        const SizedBox(width: 6),
                        Text(
                          'GARAGE DASHBOARD · $vehicleCount VEHICLES',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 0.6,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Stay road-ready & fine-free',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: isCompact ? 22 : 28,
                      fontWeight: FontWeight.w800,
                      height: 1.15,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    '$paidPercent% of challans cleared · $pendingFormatted currently pending',
                    style: const TextStyle(
                      color: Colors.white70,
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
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
                            foregroundColor: TrafficFineTheme.asphaltDark,
                          ),
                          icon: const Icon(Icons.add_rounded, size: 18),
                          label: const Text('Log challan'),
                        ),
                      if (onViewFines != null)
                        OutlinedButton.icon(
                          onPressed: onViewFines,
                          style: OutlinedButton.styleFrom(
                            foregroundColor: Colors.white,
                            side: const BorderSide(color: Colors.white54),
                          ),
                          icon: const Icon(Icons.receipt_long_outlined, size: 18),
                          label: const Text('View all challans'),
                        ),
                    ],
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

class _FleetSnapshotCard extends StatelessWidget {
  const _FleetSnapshotCard({
    required this.vehicles,
    required this.fines,
  });

  final List<Vehicle> vehicles;
  final List<TrafficFine> fines;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: BorderSide(color: colors.outlineVariant.withValues(alpha: 0.6)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.garage_outlined, color: colors.primary, size: 20),
                const SizedBox(width: 8),
                Text(
                  'My Fleet',
                  style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
                ),
              ],
            ),
            const SizedBox(height: 14),
            for (var i = 0; i < vehicles.length; i++) ...[
              _VehicleRow(
                vehicle: vehicles[i],
                pendingCount: fines
                    .where(
                      (fine) =>
                          fine.vehicleId == vehicles[i].id &&
                          fine.status != FineStatus.paid,
                    )
                    .length,
              ),
              if (i < vehicles.length - 1)
                Divider(height: 18, color: colors.outlineVariant.withValues(alpha: 0.5)),
            ],
          ],
        ),
      ),
    );
  }
}

class _VehicleRow extends StatelessWidget {
  const _VehicleRow({
    required this.vehicle,
    required this.pendingCount,
  });

  final Vehicle vehicle;
  final int pendingCount;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final isTwoWheeler = vehicle.type.toLowerCase().contains('motor') ||
        vehicle.type.toLowerCase().contains('scooter');

    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: colors.primaryContainer.withValues(alpha: 0.65),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(
            isTwoWheeler ? Icons.two_wheeler_rounded : Icons.directions_car_rounded,
            color: colors.onPrimaryContainer,
            size: 20,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                vehicle.label,
                style: textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w700),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 4),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
                decoration: BoxDecoration(
                  color: colors.surfaceContainerHighest,
                  borderRadius: BorderRadius.circular(6),
                  border: Border.all(color: colors.outline.withValues(alpha: 0.5)),
                ),
                child: Text(
                  vehicle.plateNumber,
                  style: textTheme.labelSmall?.copyWith(
                    fontWeight: FontWeight.w800,
                    letterSpacing: 0.6,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
          decoration: BoxDecoration(
            color: (pendingCount > 0
                    ? TrafficFineTheme.pendingAmber
                    : TrafficFineTheme.paidGreen)
                .withValues(alpha: 0.14),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(
            pendingCount > 0 ? '$pendingCount pending' : 'Clear',
            style: textTheme.labelSmall?.copyWith(
              color: pendingCount > 0
                  ? TrafficFineTheme.pendingAmber
                  : TrafficFineTheme.paidGreen,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ],
    );
  }
}

class _RecentChallansCard extends StatelessWidget {
  const _RecentChallansCard({
    required this.challans,
    this.onViewAll,
  });

  final List<TrafficFine> challans;
  final VoidCallback? onViewAll;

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
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: BorderSide(color: colors.outlineVariant.withValues(alpha: 0.6)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.history_rounded, color: colors.primary, size: 20),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'Recent Challans',
                    style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
                  ),
                ),
                if (onViewAll != null)
                  TextButton(
                    onPressed: onViewAll,
                    child: const Text('See all'),
                  ),
              ],
            ),
            const SizedBox(height: 8),
            for (var i = 0; i < challans.length; i++) ...[
              _ChallanTile(
                challan: challans[i],
                icon: _categoryIcon(challans[i].category),
              ),
              if (i < challans.length - 1)
                Divider(height: 16, color: colors.outlineVariant.withValues(alpha: 0.5)),
            ],
          ],
        ),
      ),
    );
  }
}

class _ChallanTile extends StatelessWidget {
  const _ChallanTile({
    required this.challan,
    required this.icon,
  });

  final TrafficFine challan;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(9),
          decoration: BoxDecoration(
            color: colors.surfaceContainerHighest.withValues(alpha: 0.75),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, size: 18, color: colors.onSurfaceVariant),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                challan.category,
                style: textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w700),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 2),
              Text(
                '${challan.plateNumber} · ${Formatters.shortDate(challan.issuedDate)}',
                style: textTheme.bodySmall?.copyWith(color: colors.onSurfaceVariant),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
        const SizedBox(width: 8),
        Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              Formatters.currency(
                challan.amount,
                symbol: AppConstants.defaultCurrencySymbol,
              ),
              style: textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 4),
            FineStatusBadge(
              status: challan.status,
              isOverdue: challan.isOverdue,
            ),
          ],
        ),
      ],
    );
  }
}
