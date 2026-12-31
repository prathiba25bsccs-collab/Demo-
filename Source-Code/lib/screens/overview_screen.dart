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

/// Professional, mobile-responsive automobile dashboard featuring Total,
/// Pending, and Paid challan summary cards, fleet snapshot, and recent activity.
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
    final pendingRatio =
        totalCount == 0 ? 0.0 : pendingFines.length / totalCount;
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
    final pendingAccent = overdueCount > 0
        ? TrafficFineTheme.overdueColor(context)
        : TrafficFineTheme.pendingColor(context);
    final paidAccent = TrafficFineTheme.paidColor(context);

    return LayoutBuilder(
      builder: (context, constraints) {
        final sizeClass = LayoutBreakpoints.fromWidth(constraints.maxWidth);
        final isCompact = sizeClass.isCompact;
        final isWide = constraints.maxWidth >= 920;
        final horizontalPadding = isCompact ? 16.0 : 24.0;
        final topPadding = isCompact ? 16.0 : 24.0;
        final sectionGap = isCompact ? 20.0 : 26.0;
        final cardGap = isCompact ? 12.0 : 16.0;
        final availableWidth = constraints.maxWidth - (horizontalPadding * 2);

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
          accentColor: pendingAccent,
          progress: pendingRatio,
          compact: isCompact,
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
          accentColor: paidAccent,
          progress: paidRatio,
          compact: isCompact,
        );

        final thirdCardWidth =
            ((availableWidth - (cardGap * 2)) / 3).floorToDouble();
        final halfCardWidth =
            ((availableWidth - cardGap) / 2).floorToDouble();

        final fleetCard = _FleetSnapshotCard(
          vehicles: activeVehicles,
          fines: activeFines,
          compact: isCompact,
        );

        final recentCard = _RecentChallansCard(
          challans: displayedRecent,
          onViewAll: onViewFines,
          compact: isCompact,
        );

        return ListView(
          padding: EdgeInsets.fromLTRB(
            horizontalPadding,
            topPadding,
            horizontalPadding,
            28,
          ),
          children: [
            _AutomobileHeroBanner(
              isCompact: isCompact,
              vehicleCount: activeVehicles.length,
              paidPercent: paidPercent,
              paidRatio: paidRatio,
              pendingAmount: pendingAmount,
              onLogFine: onLogFine,
              onViewFines: onViewFines,
            ),
            SizedBox(height: sectionGap),
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Challan Summary',
                        style: textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        'Overview of issued, pending, and settled fines',
                        style: textTheme.bodySmall,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: colors.surfaceContainerLow,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: colors.outlineVariant),
                  ),
                  child: Text(
                    'Sample data',
                    style: textTheme.labelSmall?.copyWith(
                      color: colors.onSurfaceVariant,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            if (isCompact) ...[
              totalCard,
              SizedBox(height: cardGap),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(width: halfCardWidth, child: pendingCard),
                  SizedBox(width: cardGap),
                  SizedBox(width: halfCardWidth, child: paidCard),
                ],
              ),
            ] else
              Wrap(
                spacing: cardGap,
                runSpacing: cardGap,
                children: [
                  SizedBox(width: thirdCardWidth, child: totalCard),
                  SizedBox(width: thirdCardWidth, child: pendingCard),
                  SizedBox(width: thirdCardWidth, child: paidCard),
                ],
              ),
            SizedBox(height: sectionGap),
            if (isWide)
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(flex: 2, child: fleetCard),
                  SizedBox(width: cardGap),
                  Expanded(flex: 3, child: recentCard),
                ],
              )
            else ...[
              fleetCard,
              SizedBox(height: cardGap),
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
    required this.paidRatio,
    required this.pendingAmount,
    this.onLogFine,
    this.onViewFines,
  });

  final bool isCompact;
  final int vehicleCount;
  final int paidPercent;
  final double paidRatio;
  final double pendingAmount;
  final VoidCallback? onLogFine;
  final VoidCallback? onViewFines;

  @override
  Widget build(BuildContext context) {
    final pendingFormatted = Formatters.currency(
      pendingAmount,
      symbol: AppConstants.defaultCurrencySymbol,
    );

    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            TrafficFineTheme.asphaltDark,
            TrafficFineTheme.highwayBlue,
            TrafficFineTheme.dashboardCyan,
          ],
        ),
        boxShadow: const [
          BoxShadow(
            color: Color(0x280B1220),
            blurRadius: 24,
            offset: Offset(0, 10),
          ),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        children: [
          Positioned(
            right: -40,
            top: -50,
            child: Container(
              width: 180,
              height: 180,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withValues(alpha: 0.05),
              ),
            ),
          ),
          Positioned(
            right: isCompact ? -18 : 20,
            bottom: -24,
            child: Icon(
              Icons.directions_car_filled_rounded,
              size: isCompact ? 132 : 168,
              color: Colors.white.withValues(alpha: 0.08),
            ),
          ),
          Padding(
            padding: EdgeInsets.all(isCompact ? 20 : 28),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 5,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.12),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color: Colors.white.withValues(alpha: 0.2),
                          ),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(
                              Icons.speed_rounded,
                              color: Colors.white,
                              size: 14,
                            ),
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
                      const SizedBox(height: 14),
                      Text(
                        'Stay road-ready & fine-free',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: isCompact ? 23 : 29,
                          fontWeight: FontWeight.w800,
                          letterSpacing: -0.6,
                          height: 1.15,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        '$paidPercent% of challans cleared · $pendingFormatted pending balance',
                        style: TextStyle(
                          color: Colors.white.withValues(alpha: 0.8),
                          fontSize: isCompact ? 13.5 : 14.5,
                          fontWeight: FontWeight.w500,
                          fontFeatures: TrafficFineTheme.tabularNumbers,
                        ),
                      ),
                      if (isCompact) ...[
                        const SizedBox(height: 14),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(6),
                          child: LinearProgressIndicator(
                            value: paidRatio.clamp(0.0, 1.0),
                            minHeight: 6,
                            backgroundColor: Colors.white.withValues(alpha: 0.18),
                            valueColor: const AlwaysStoppedAnimation<Color>(
                              Color(0xFF34D399),
                            ),
                          ),
                        ),
                      ],
                      const SizedBox(height: 20),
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
                                side: BorderSide(
                                  color: Colors.white.withValues(alpha: 0.45),
                                ),
                              ),
                              icon: const Icon(
                                Icons.receipt_long_outlined,
                                size: 18,
                              ),
                              label: const Text('View all challans'),
                            ),
                        ],
                      ),
                    ],
                  ),
                ),
                if (!isCompact) ...[
                  const SizedBox(width: 24),
                  _SettlementGauge(
                    paidPercent: paidPercent,
                    paidRatio: paidRatio,
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SettlementGauge extends StatelessWidget {
  const _SettlementGauge({
    required this.paidPercent,
    required this.paidRatio,
  });

  final int paidPercent;
  final double paidRatio;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 118,
      height: 118,
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.08),
        shape: BoxShape.circle,
        border: Border.all(color: Colors.white.withValues(alpha: 0.16)),
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          SizedBox(
            width: 96,
            height: 96,
            child: CircularProgressIndicator(
              value: paidRatio.clamp(0.0, 1.0),
              strokeWidth: 7,
              strokeCap: StrokeCap.round,
              backgroundColor: Colors.white.withValues(alpha: 0.16),
              valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFF34D399)),
            ),
          ),
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                '$paidPercent%',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                  letterSpacing: -0.5,
                  fontFeatures: TrafficFineTheme.tabularNumbers,
                ),
              ),
              Text(
                'Cleared',
                style: TextStyle(
                  color: Colors.white.withValues(alpha: 0.78),
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _FleetSnapshotCard extends StatelessWidget {
  const _FleetSnapshotCard({
    required this.vehicles,
    required this.fines,
    required this.compact,
  });

  final List<Vehicle> vehicles;
  final List<TrafficFine> fines;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final cardColor =
        Theme.of(context).cardTheme.color ?? colors.surfaceContainerLow;

    return Container(
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: colors.outlineVariant),
        boxShadow: TrafficFineTheme.cardShadow(context),
      ),
      padding: EdgeInsets.all(compact ? 16 : 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(7),
                decoration: BoxDecoration(
                  color: colors.primary.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(
                  Icons.garage_outlined,
                  color: colors.primary,
                  size: 18,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  'My Fleet',
                  style: textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              Text(
                '${vehicles.length} active',
                style: textTheme.labelSmall?.copyWith(
                  color: colors.onSurfaceVariant,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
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
            if (i < vehicles.length - 1) const Divider(height: 24),
          ],
        ],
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
    final statusColor = pendingCount > 0
        ? TrafficFineTheme.pendingColor(context)
        : TrafficFineTheme.paidColor(context);

    return Row(
      children: [
        Container(
          width: 42,
          height: 42,
          decoration: BoxDecoration(
            color: colors.primary.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(
            isTwoWheeler
                ? Icons.two_wheeler_rounded
                : Icons.directions_car_rounded,
            color: colors.primary,
            size: 21,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                vehicle.label,
                style: textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 5),
              _LicensePlateBadge(plateNumber: vehicle.plateNumber),
            ],
          ),
        ),
        const SizedBox(width: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
          decoration: BoxDecoration(
            color: statusColor.withValues(alpha: 0.12),
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: statusColor.withValues(alpha: 0.25)),
          ),
          child: Text(
            pendingCount > 0 ? '$pendingCount pending' : 'Clear',
            style: textTheme.labelSmall?.copyWith(
              color: statusColor,
              fontWeight: FontWeight.w700,
              fontFeatures: TrafficFineTheme.tabularNumbers,
            ),
          ),
        ),
      ],
    );
  }
}

class _LicensePlateBadge extends StatelessWidget {
  const _LicensePlateBadge({required this.plateNumber});

  final String plateNumber;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Container(
      decoration: BoxDecoration(
        color: colors.surfaceContainerHighest.withValues(alpha: 0.7),
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: colors.outline.withValues(alpha: 0.45)),
      ),
      clipBehavior: Clip.antiAlias,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 5,
            height: 20,
            color: const Color(0xFF1D4ED8),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
            child: Text(
              plateNumber,
              style: textTheme.labelSmall?.copyWith(
                color: colors.onSurface,
                fontWeight: FontWeight.w800,
                letterSpacing: 0.7,
                fontFeatures: TrafficFineTheme.tabularNumbers,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _RecentChallansCard extends StatelessWidget {
  const _RecentChallansCard({
    required this.challans,
    required this.compact,
    this.onViewAll,
  });

  final List<TrafficFine> challans;
  final bool compact;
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

  static Color _categoryTint(BuildContext context, String category) {
    return switch (category.toLowerCase()) {
      'speeding' || 'red light' => TrafficFineTheme.overdueColor(context),
      'parking' || 'no helmet / seatbelt' =>
        TrafficFineTheme.pendingColor(context),
      'lane violation' || 'expired documents' =>
        TrafficFineTheme.contestedColor(context),
      _ => Theme.of(context).colorScheme.primary,
    };
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final cardColor =
        Theme.of(context).cardTheme.color ?? colors.surfaceContainerLow;

    return Container(
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: colors.outlineVariant),
        boxShadow: TrafficFineTheme.cardShadow(context),
      ),
      padding: EdgeInsets.all(compact ? 16 : 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(7),
                decoration: BoxDecoration(
                  color: colors.primary.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(
                  Icons.history_rounded,
                  color: colors.primary,
                  size: 18,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  'Recent Challans',
                  style: textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              if (onViewAll != null)
                TextButton.icon(
                  onPressed: onViewAll,
                  style: TextButton.styleFrom(
                    visualDensity: VisualDensity.compact,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                  ),
                  icon: const Icon(Icons.arrow_forward_rounded, size: 15),
                  label: const Text('See all'),
                ),
            ],
          ),
          const SizedBox(height: 12),
          for (var i = 0; i < challans.length; i++) ...[
            _ChallanTile(
              challan: challans[i],
              icon: _categoryIcon(challans[i].category),
              tint: _categoryTint(context, challans[i].category),
            ),
            if (i < challans.length - 1) const Divider(height: 22),
          ],
        ],
      ),
    );
  }
}

class _ChallanTile extends StatelessWidget {
  const _ChallanTile({
    required this.challan,
    required this.icon,
    required this.tint,
  });

  final TrafficFine challan;
  final IconData icon;
  final Color tint;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Row(
      children: [
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: tint.withValues(alpha: 0.12),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, size: 19, color: tint),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                challan.category,
                style: textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 3),
              Text(
                '${challan.plateNumber} · ${Formatters.shortDate(challan.issuedDate)}',
                style: textTheme.bodySmall?.copyWith(
                  fontFeatures: TrafficFineTheme.tabularNumbers,
                ),
                maxLines: 1,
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
              style: textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w800,
                fontFeatures: TrafficFineTheme.tabularNumbers,
              ),
            ),
            const SizedBox(height: 5),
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
