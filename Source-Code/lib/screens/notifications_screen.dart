import 'package:material_ui/material_ui.dart';

import '../core/app_constants.dart';
import '../core/layout_breakpoints.dart';
import '../data/sample_challans.dart';
import '../models/traffic_fine.dart';
import '../theme/traffic_fine_theme.dart';
import '../utils/formatters.dart';
import '../widgets/empty_state_view.dart';

class _ChallanAlert {
  const _ChallanAlert({
    required this.id,
    required this.title,
    required this.message,
    required this.dateLabel,
    required this.icon,
    required this.color,
    required this.startsUnread,
  });

  final String id;
  final String title;
  final String message;
  final String dateLabel;
  final IconData icon;
  final Color color;
  final bool startsUnread;
}

/// Notifications and due-date reminders page hosted inside [ResponsiveAppShell].
class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({
    super.key,
    this.fines,
  });

  final List<TrafficFine>? fines;

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  final Set<String> _readIds = <String>{};

  List<_ChallanAlert> _buildAlerts(List<TrafficFine> source) {
    final alerts = <_ChallanAlert>[];

    for (final fine in source) {
      final amountText = Formatters.currency(
        fine.amount,
        symbol: AppConstants.defaultCurrencySymbol,
      );

      if (fine.isOverdue) {
        alerts.add(
          _ChallanAlert(
            id: 'overdue-${fine.id}',
            title: 'Overdue: ${fine.category}',
            message:
                '${fine.ticketNumber} (${fine.plateNumber}) for $amountText was due on ${Formatters.shortDate(fine.dueDate)}.',
            dateLabel: 'Due ${Formatters.shortDate(fine.dueDate)}',
            icon: Icons.warning_amber_rounded,
            color: TrafficFineTheme.overdueRed,
            startsUnread: true,
          ),
        );
      } else if (fine.status == FineStatus.contested) {
        alerts.add(
          _ChallanAlert(
            id: 'contested-${fine.id}',
            title: 'Dispute under review',
            message:
                '${fine.ticketNumber} (${fine.plateNumber}) for $amountText is marked as contested.',
            dateLabel: 'Updated ${Formatters.shortDate(fine.issuedDate)}',
            icon: Icons.gavel_rounded,
            color: TrafficFineTheme.highwayBlue,
            startsUnread: true,
          ),
        );
      } else if (fine.status == FineStatus.unpaid) {
        alerts.add(
          _ChallanAlert(
            id: 'upcoming-${fine.id}',
            title: 'Upcoming due date',
            message:
                '${fine.ticketNumber} (${fine.plateNumber}) for $amountText is due on ${Formatters.shortDate(fine.dueDate)}.',
            dateLabel: 'Due ${Formatters.shortDate(fine.dueDate)}',
            icon: Icons.schedule_rounded,
            color: TrafficFineTheme.pendingAmber,
            startsUnread: true,
          ),
        );
      }
    }

    final latestPaid = source.where((fine) => fine.status == FineStatus.paid).toList()
      ..sort((a, b) => (b.paidDate ?? b.issuedDate).compareTo(a.paidDate ?? a.issuedDate));
    if (latestPaid.isNotEmpty) {
      final paid = latestPaid.first;
      alerts.add(
        _ChallanAlert(
          id: 'paid-${paid.id}',
          title: 'Payment confirmed',
          message:
              '${paid.ticketNumber} (${paid.plateNumber}) for ${Formatters.currency(paid.amount, symbol: AppConstants.defaultCurrencySymbol)} is settled.',
          dateLabel: 'Paid ${Formatters.shortDate(paid.paidDate ?? paid.issuedDate)}',
          icon: Icons.check_circle_outline_rounded,
          color: TrafficFineTheme.paidGreen,
          startsUnread: false,
        ),
      );
    }

    return alerts;
  }

  @override
  Widget build(BuildContext context) {
    final activeFines = widget.fines ?? SampleChallans.challans();
    final alerts = _buildAlerts(activeFines);

    if (alerts.isEmpty) {
      return const EmptyStateView(
        icon: Icons.notifications_none_rounded,
        title: 'All caught up',
        message: 'No due-date alerts or challan updates right now.',
      );
    }

    final unreadCount = alerts
        .where((alert) => alert.startsUnread && !_readIds.contains(alert.id))
        .length;
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return LayoutBuilder(
      builder: (context, constraints) {
        final sizeClass = LayoutBreakpoints.fromWidth(constraints.maxWidth);
        final horizontalPadding = sizeClass.isCompact ? 16.0 : 24.0;

        return ListView(
          padding: EdgeInsets.fromLTRB(horizontalPadding, 20, horizontalPadding, 24),
          children: [
            Row(
              children: [
                Icon(Icons.notifications_active_outlined,
                    color: colors.primary, size: 22),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    unreadCount > 0 ? 'Notifications ($unreadCount new)' : 'Notifications',
                    style: textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800),
                  ),
                ),
                if (unreadCount > 0)
                  TextButton(
                    onPressed: () {
                      setState(() {
                        for (final alert in alerts) {
                          _readIds.add(alert.id);
                        }
                      });
                    },
                    child: const Text('Mark all read'),
                  ),
              ],
            ),
            const SizedBox(height: 14),
            for (var i = 0; i < alerts.length; i++) ...[
              _NotificationCard(
                alert: alerts[i],
                isUnread:
                    alerts[i].startsUnread && !_readIds.contains(alerts[i].id),
                onTap: () => setState(() => _readIds.add(alerts[i].id)),
              ),
              if (i < alerts.length - 1) const SizedBox(height: 12),
            ],
          ],
        );
      },
    );
  }
}

class _NotificationCard extends StatelessWidget {
  const _NotificationCard({
    required this.alert,
    required this.isUnread,
    required this.onTap,
  });

  final _ChallanAlert alert;
  final bool isUnread;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Card(
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: BorderSide(
          color: isUnread
              ? alert.color.withValues(alpha: 0.45)
              : colors.outlineVariant.withValues(alpha: 0.6),
        ),
      ),
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: alert.color.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(alert.icon, color: alert.color, size: 20),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            alert.title,
                            style: textTheme.titleSmall?.copyWith(
                              fontWeight: FontWeight.w800,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        if (isUnread) ...[
                          const SizedBox(width: 6),
                          Container(
                            width: 8,
                            height: 8,
                            decoration: BoxDecoration(
                              color: alert.color,
                              shape: BoxShape.circle,
                            ),
                          ),
                        ],
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      alert.message,
                      style: textTheme.bodySmall?.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      alert.dateLabel,
                      style: textTheme.labelSmall?.copyWith(
                        color: alert.color,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
