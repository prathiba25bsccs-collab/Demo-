import 'package:material_ui/material_ui.dart';

import '../theme/traffic_fine_theme.dart';

/// Instrument-cluster inspired Material 3 KPI card with crisp elevation,
/// tabular numerals, semantic tinting, and a subtle ratio gauge.
class SummaryStatCard extends StatelessWidget {
  const SummaryStatCard({
    super.key,
    required this.label,
    required this.value,
    required this.icon,
    this.accentColor,
    this.amountText,
    this.subtitle,
    this.badgeText,
    this.progress,
    this.compact = false,
  });

  final String label;
  final String value;
  final IconData icon;
  final Color? accentColor;
  final String? amountText;
  final String? subtitle;
  final String? badgeText;
  final double? progress;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final tint = accentColor ?? colors.primary;
    final cardColor = Theme.of(context).cardTheme.color ?? colors.surfaceContainerLow;
    final pad = compact ? 14.0 : 18.0;
    final iconPad = compact ? 8.0 : 10.0;
    final iconSize = compact ? 18.0 : 20.0;
    final pctLabel = progress != null ? '${(progress!.clamp(0.0, 1.0) * 100).round()}%' : null;

    return Container(
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: colors.outlineVariant),
        boxShadow: TrafficFineTheme.cardShadow(context),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            height: 3.5,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  tint,
                  tint.withValues(alpha: 0.45),
                ],
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.all(pad),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: EdgeInsets.all(iconPad),
                      decoration: BoxDecoration(
                        color: tint.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(icon, color: tint, size: iconSize),
                    ),
                    if (badgeText != null) ...[
                      const SizedBox(width: 8),
                      Expanded(
                        child: Align(
                          alignment: Alignment.centerRight,
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: tint.withValues(alpha: 0.10),
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(
                                color: tint.withValues(alpha: 0.22),
                              ),
                            ),
                            child: Text(
                              badgeText!,
                              style: textTheme.labelSmall?.copyWith(
                                color: tint,
                                fontWeight: FontWeight.w700,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
                SizedBox(height: compact ? 12 : 16),
                Text(
                  label,
                  style: textTheme.bodySmall?.copyWith(
                    color: colors.onSurfaceVariant,
                    fontWeight: FontWeight.w600,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 5),
                if (compact && amountText != null) ...[
                  Text(
                    value,
                    style: textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.w800,
                      fontFeatures: TrafficFineTheme.tabularNumbers,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    amountText!,
                    style: textTheme.titleSmall?.copyWith(
                      color: tint,
                      fontWeight: FontWeight.w700,
                      fontFeatures: TrafficFineTheme.tabularNumbers,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ] else
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.baseline,
                    textBaseline: TextBaseline.alphabetic,
                    children: [
                      Text(
                        value,
                        style: textTheme.headlineMedium?.copyWith(
                          fontWeight: FontWeight.w800,
                          fontFeatures: TrafficFineTheme.tabularNumbers,
                        ),
                      ),
                      if (amountText != null) ...[
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            amountText!,
                            style: textTheme.titleSmall?.copyWith(
                              color: tint,
                              fontWeight: FontWeight.w700,
                              fontFeatures: TrafficFineTheme.tabularNumbers,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ],
                  ),
                if (subtitle != null) ...[
                  const SizedBox(height: 6),
                  Text(
                    subtitle!,
                    style: textTheme.bodySmall?.copyWith(
                      color: colors.onSurfaceVariant,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
                if (progress != null) ...[
                  SizedBox(height: compact ? 10 : 14),
                  Row(
                    children: [
                      Expanded(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(6),
                          child: LinearProgressIndicator(
                            value: progress!.clamp(0.0, 1.0),
                            minHeight: 6,
                            backgroundColor: tint.withValues(alpha: 0.12),
                            valueColor: AlwaysStoppedAnimation<Color>(tint),
                          ),
                        ),
                      ),
                      if (pctLabel != null) ...[
                        const SizedBox(width: 8),
                        Text(
                          pctLabel,
                          style: textTheme.labelSmall?.copyWith(
                            color: tint,
                            fontWeight: FontWeight.w700,
                            fontFeatures: TrafficFineTheme.tabularNumbers,
                          ),
                        ),
                      ],
                    ],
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
