import 'package:material_ui/material_ui.dart';

import '../core/app_constants.dart';
import '../core/layout_breakpoints.dart';

/// Responsive application header bar matching the Material 3 theme.
class AppHeader extends StatelessWidget {
  const AppHeader({
    super.key,
    required this.sizeClass,
    required this.activeTitle,
    required this.activeSubtitle,
    required this.themeMode,
    required this.onToggleTheme,
    this.onPrimaryAction,
    this.primaryActionLabel = 'Log Fine',
  });

  final ScreenSizeClass sizeClass;
  final String activeTitle;
  final String activeSubtitle;
  final ThemeMode themeMode;
  final VoidCallback onToggleTheme;
  final VoidCallback? onPrimaryAction;
  final String primaryActionLabel;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final isCompact = sizeClass.isCompact;
    final isExpanded = sizeClass.isExpanded;

    final (themeIcon, themeTooltip) = switch (themeMode) {
      ThemeMode.light => (Icons.light_mode_outlined, 'Switch to dark theme'),
      ThemeMode.dark => (Icons.dark_mode_outlined, 'Use system theme'),
      ThemeMode.system => (Icons.brightness_auto_outlined, 'Switch to light theme'),
    };

    return Material(
      color: colors.surfaceContainerLow,
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: isCompact ? 16 : 24,
          vertical: isCompact ? 10 : 12,
        ),
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(color: colors.outlineVariant),
          ),
        ),
        child: SafeArea(
          bottom: false,
          child: Row(
            children: [
              Container(
                width: isCompact ? 36 : 40,
                height: isCompact ? 36 : 40,
                decoration: BoxDecoration(
                  color: colors.primaryContainer,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  Icons.traffic_outlined,
                  color: colors.onPrimaryContainer,
                  size: isCompact ? 20 : 22,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      isCompact ? activeTitle : AppConstants.appName,
                      style: (isCompact ? textTheme.titleMedium : textTheme.titleLarge)?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    Text(
                      isCompact ? AppConstants.appName : activeSubtitle,
                      style: textTheme.bodySmall?.copyWith(color: colors.onSurfaceVariant),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              if (isExpanded) ...[
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: colors.secondaryContainer.withValues(alpha: 0.65),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.location_on_outlined,
                        size: 16,
                        color: colors.onSecondaryContainer,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        activeTitle,
                        style: textTheme.labelMedium?.copyWith(
                          color: colors.onSecondaryContainer,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
              ],
              IconButton(
                onPressed: onToggleTheme,
                tooltip: themeTooltip,
                icon: Icon(themeIcon),
              ),
              if (onPrimaryAction != null) ...[
                const SizedBox(width: 4),
                if (isCompact)
                  IconButton.filled(
                    onPressed: onPrimaryAction,
                    tooltip: primaryActionLabel,
                    icon: const Icon(Icons.add),
                  )
                else
                  FilledButton.icon(
                    onPressed: onPrimaryAction,
                    icon: const Icon(Icons.add, size: 18),
                    label: Text(primaryActionLabel),
                  ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
