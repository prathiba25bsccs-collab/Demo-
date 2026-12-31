import 'package:material_ui/material_ui.dart';

import '../core/app_constants.dart';
import '../core/layout_breakpoints.dart';
import 'app_navigation.dart';

/// Responsive application footer displaying status metadata and quick links.
class AppFooter extends StatelessWidget {
  const AppFooter({
    super.key,
    required this.sizeClass,
    required this.destinations,
    required this.selectedIndex,
    required this.onSelectDestination,
    this.version = 'v1.0.0',
  });

  final ScreenSizeClass sizeClass;
  final List<AppDestination> destinations;
  final int selectedIndex;
  final ValueChanged<int> onSelectDestination;
  final String version;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final isCompact = sizeClass.isCompact;

    return Material(
      color: colors.surfaceContainerLow,
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.symmetric(
          horizontal: isCompact ? 16 : 24,
          vertical: isCompact ? 8 : 10,
        ),
        decoration: BoxDecoration(
          border: Border(
            top: BorderSide(color: colors.outlineVariant),
          ),
        ),
        child: SafeArea(
          top: false,
          bottom: !isCompact,
          child: isCompact
              ? Row(
                  children: [
                    Icon(
                      Icons.offline_pin_outlined,
                      size: 14,
                      color: colors.primary,
                    ),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Text(
                        '${AppConstants.appName} · Offline ready',
                        style: textTheme.labelSmall?.copyWith(
                          color: colors.onSurfaceVariant,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    Text(
                      version,
                      style: textTheme.labelSmall?.copyWith(
                        color: colors.onSurfaceVariant,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                )
              : Wrap(
                  alignment: WrapAlignment.spaceBetween,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  spacing: 16,
                  runSpacing: 6,
                  children: [
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.offline_pin_outlined,
                          size: 16,
                          color: colors.primary,
                        ),
                        const SizedBox(width: 6),
                        Text(
                          '© 2026 ${AppConstants.appName} · Local offline storage · $version',
                          style: textTheme.bodySmall?.copyWith(
                            color: colors.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                    Wrap(
                      spacing: 4,
                      runSpacing: 2,
                      children: [
                        for (var i = 0; i < destinations.length; i++)
                          TextButton(
                            onPressed: () => onSelectDestination(i),
                            style: TextButton.styleFrom(
                              visualDensity: VisualDensity.compact,
                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                              minimumSize: Size.zero,
                              foregroundColor:
                                  i == selectedIndex ? colors.primary : colors.onSurfaceVariant,
                            ),
                            child: Text(
                              destinations[i].label,
                              style: textTheme.labelMedium?.copyWith(
                                fontWeight: i == selectedIndex ? FontWeight.w700 : FontWeight.w500,
                              ),
                            ),
                          ),
                      ],
                    ),
                  ],
                ),
        ),
      ),
    );
  }
}
