import 'package:material_ui/material_ui.dart';

import '../core/app_constants.dart';
import '../core/layout_breakpoints.dart';
import '../data/sample_challans.dart';
import '../models/traffic_fine.dart';
import '../models/vehicle.dart';
import '../theme/traffic_fine_theme.dart';
import '../utils/formatters.dart';
import '../widgets/empty_state_view.dart';

/// Vehicle fleet page displaying tracked automobiles and challan status.
class VehiclesScreen extends StatelessWidget {
  const VehiclesScreen({
    super.key,
    this.vehicles,
    this.fines,
  });

  final List<Vehicle>? vehicles;
  final List<TrafficFine>? fines;

  @override
  Widget build(BuildContext context) {
    final activeVehicles = vehicles ?? SampleChallans.vehicles();
    final activeFines = fines ?? SampleChallans.challans();

    if (activeVehicles.isEmpty) {
      return const EmptyStateView(
        icon: Icons.directions_car_outlined,
        title: 'No vehicles added',
        message: 'Add your cars or two-wheelers to start tracking challans per plate.',
      );
    }

    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return LayoutBuilder(
      builder: (context, constraints) {
        final sizeClass = LayoutBreakpoints.fromWidth(constraints.maxWidth);
        final horizontalPadding = sizeClass.isCompact ? 16.0 : 24.0;
        final columns = sizeClass.isCompact
            ? 1
            : (sizeClass.isMedium ? 2 : 3);
        const spacing = 14.0;
        final availableWidth = constraints.maxWidth - (horizontalPadding * 2);
        final cardWidth =
            ((availableWidth - (spacing * (columns - 1))) / columns).floorToDouble();

        return ListView(
          padding: EdgeInsets.fromLTRB(horizontalPadding, 20, horizontalPadding, 24),
          children: [
            Row(
              children: [
                Icon(Icons.garage_outlined, color: colors.primary, size: 22),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'Tracked Vehicles',
                    style: textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(
                    color: colors.primaryContainer.withValues(alpha: 0.7),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    '${activeVehicles.length} vehicles',
                    style: textTheme.labelMedium?.copyWith(
                      color: colors.onPrimaryContainer,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Wrap(
              spacing: spacing,
              runSpacing: spacing,
              children: [
                for (final vehicle in activeVehicles)
                  SizedBox(
                    width: cardWidth > 0 ? cardWidth : double.infinity,
                    child: _VehicleDetailCard(
                      vehicle: vehicle,
                      vehicleFines: activeFines
                          .where((fine) => fine.vehicleId == vehicle.id)
                          .toList(),
                    ),
                  ),
              ],
            ),
          ],
        );
      },
    );
  }
}

class _VehicleDetailCard extends StatelessWidget {
  const _VehicleDetailCard({
    required this.vehicle,
    required this.vehicleFines,
  });

  final Vehicle vehicle;
  final List<TrafficFine> vehicleFines;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final isTwoWheeler = vehicle.type.toLowerCase().contains('motor') ||
        vehicle.type.toLowerCase().contains('scooter');

    final pendingFines =
        vehicleFines.where((fine) => fine.status != FineStatus.paid).toList();
    final paidCount = vehicleFines.length - pendingFines.length;
    final pendingAmount =
        pendingFines.fold<double>(0, (sum, fine) => sum + fine.amount);
    final isClear = pendingFines.isEmpty;
    final statusColor =
        isClear ? TrafficFineTheme.paidGreen : TrafficFineTheme.pendingAmber;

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
                Container(
                  padding: const EdgeInsets.all(11),
                  decoration: BoxDecoration(
                    color: colors.primaryContainer.withValues(alpha: 0.7),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Icon(
                    isTwoWheeler
                        ? Icons.two_wheeler_rounded
                        : Icons.directions_car_rounded,
                    color: colors.onPrimaryContainer,
                    size: 24,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        vehicle.label,
                        style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 2),
                      Text(
                        vehicle.type,
                        style: textTheme.bodySmall?.copyWith(
                          color: colors.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
                  decoration: BoxDecoration(
                    color: statusColor.withValues(alpha: 0.14),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    isClear ? 'All Clear' : '${pendingFines.length} Pending',
                    style: textTheme.labelSmall?.copyWith(
                      color: statusColor,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(
                color: colors.surfaceContainerHighest,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: colors.outline.withValues(alpha: 0.55)),
              ),
              child: Text(
                vehicle.plateNumber,
                style: textTheme.labelMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                  letterSpacing: 0.8,
                ),
              ),
            ),
            if (vehicle.notes.isNotEmpty) ...[
              const SizedBox(height: 10),
              Text(
                vehicle.notes,
                style: textTheme.bodySmall?.copyWith(color: colors.onSurfaceVariant),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ],
            const SizedBox(height: 14),
            Divider(height: 1, color: colors.outlineVariant.withValues(alpha: 0.5)),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: _MetricColumn(
                    label: 'Total',
                    value: '${vehicleFines.length}',
                  ),
                ),
                Expanded(
                  child: _MetricColumn(
                    label: 'Pending Due',
                    value: Formatters.currency(
                      pendingAmount,
                      symbol: AppConstants.defaultCurrencySymbol,
                    ),
                    color: pendingFines.isNotEmpty ? statusColor : null,
                  ),
                ),
                Expanded(
                  child: _MetricColumn(
                    label: 'Paid',
                    value: '$paidCount',
                    color: TrafficFineTheme.paidGreen,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _MetricColumn extends StatelessWidget {
  const _MetricColumn({
    required this.label,
    required this.value,
    this.color,
  });

  final String label;
  final String value;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: textTheme.labelSmall?.copyWith(color: colors.onSurfaceVariant),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        const SizedBox(height: 2),
        Text(
          value,
          style: textTheme.bodyMedium?.copyWith(
            fontWeight: FontWeight.w800,
            color: color,
          ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ],
    );
  }
}
