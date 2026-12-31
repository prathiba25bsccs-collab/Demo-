import 'package:material_ui/material_ui.dart';

import '../core/layout_breakpoints.dart';
import 'app_footer.dart';
import 'app_header.dart';
import 'app_navigation.dart';

/// Responsive scaffold providing persistent header, adaptive navigation,
/// max-width content container, and footer across mobile, tablet, and desktop.
class ResponsiveAppShell extends StatelessWidget {
  const ResponsiveAppShell({
    super.key,
    required this.destinations,
    required this.selectedIndex,
    required this.onSelectDestination,
    required this.body,
    required this.themeMode,
    required this.onToggleTheme,
    this.onPrimaryAction,
    this.primaryActionLabel = 'Log Fine',
  });

  final List<AppDestination> destinations;
  final int selectedIndex;
  final ValueChanged<int> onSelectDestination;
  final Widget body;
  final ThemeMode themeMode;
  final VoidCallback onToggleTheme;
  final VoidCallback? onPrimaryAction;
  final String primaryActionLabel;

  @override
  Widget build(BuildContext context) {
    final active = destinations[selectedIndex];

    return LayoutBuilder(
      builder: (context, constraints) {
        final sizeClass = LayoutBreakpoints.fromWidth(constraints.maxWidth);
        final showFooter = constraints.maxHeight >= LayoutBreakpoints.minFooterViewportHeight;

        final header = AppHeader(
          sizeClass: sizeClass,
          activeTitle: active.label,
          activeSubtitle: active.subtitle,
          themeMode: themeMode,
          onToggleTheme: onToggleTheme,
          onPrimaryAction: onPrimaryAction,
          primaryActionLabel: primaryActionLabel,
        );

        final footer = AppFooter(
          sizeClass: sizeClass,
          destinations: destinations,
          selectedIndex: selectedIndex,
          onSelectDestination: onSelectDestination,
        );

        if (sizeClass.isCompact) {
          return Scaffold(
            body: Column(
              children: [
                header,
                Expanded(child: body),
                if (showFooter) footer,
              ],
            ),
            bottomNavigationBar: AppBottomNavigation(
              destinations: destinations,
              selectedIndex: selectedIndex,
              onSelected: onSelectDestination,
            ),
          );
        }

        return Scaffold(
          body: Column(
            children: [
              header,
              Expanded(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    AppSideNavigation(
                      destinations: destinations,
                      selectedIndex: selectedIndex,
                      onSelected: onSelectDestination,
                      extended: sizeClass.isExpanded,
                    ),
                    Expanded(
                      child: Align(
                        alignment: Alignment.topCenter,
                        child: ConstrainedBox(
                          constraints: const BoxConstraints(
                            maxWidth: LayoutBreakpoints.maxContentWidth,
                          ),
                          child: body,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              if (showFooter) footer,
            ],
          ),
        );
      },
    );
  }
}
