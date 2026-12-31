import 'package:material_ui/material_ui.dart';

import '../core/app_constants.dart';
import '../routes/app_routes.dart';

/// Metadata for a single top-level navigation destination.
class AppDestination {
  const AppDestination({
    required this.label,
    required this.subtitle,
    required this.route,
    required this.icon,
    required this.selectedIcon,
  });

  final String label;
  final String subtitle;
  final String route;
  final IconData icon;
  final IconData selectedIcon;
}

/// Shared destinations powering bottom nav, side rail, header, and footer links.
const List<AppDestination> appDestinations = <AppDestination>[
  AppDestination(
    label: 'Dashboard',
    subtitle: 'Challan summary, fleet snapshot, and recent alerts',
    route: AppRoutes.dashboard,
    icon: Icons.dashboard_outlined,
    selectedIcon: Icons.dashboard,
  ),
  AppDestination(
    label: 'Vehicles',
    subtitle: 'Track vehicles, plates, and pending counts',
    route: AppRoutes.vehicles,
    icon: Icons.directions_car_outlined,
    selectedIcon: Icons.directions_car,
  ),
  AppDestination(
    label: 'Challans',
    subtitle: 'Browse and filter active traffic challans',
    route: AppRoutes.challans,
    icon: Icons.receipt_long_outlined,
    selectedIcon: Icons.receipt_long,
  ),
  AppDestination(
    label: 'History',
    subtitle: 'Completed payments and settled challan records',
    route: AppRoutes.history,
    icon: Icons.history_outlined,
    selectedIcon: Icons.history,
  ),
  AppDestination(
    label: 'Notifications',
    subtitle: 'Due-date reminders, overdue alerts, and updates',
    route: AppRoutes.notifications,
    icon: Icons.notifications_outlined,
    selectedIcon: Icons.notifications,
  ),
];

/// Bottom [NavigationBar] displayed on compact (mobile) screens.
class AppBottomNavigation extends StatelessWidget {
  const AppBottomNavigation({
    super.key,
    required this.destinations,
    required this.selectedIndex,
    required this.onSelected,
  });

  final List<AppDestination> destinations;
  final int selectedIndex;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) {
    return NavigationBar(
      selectedIndex: selectedIndex,
      onDestinationSelected: onSelected,
      destinations: [
        for (final item in destinations)
          NavigationDestination(
            icon: Icon(item.icon),
            selectedIcon: Icon(item.selectedIcon),
            label: item.label,
          ),
      ],
    );
  }
}

/// Adaptive side [NavigationRail] displayed on medium and expanded screens.
class AppSideNavigation extends StatelessWidget {
  const AppSideNavigation({
    super.key,
    required this.destinations,
    required this.selectedIndex,
    required this.onSelected,
    required this.extended,
  });

  final List<AppDestination> destinations;
  final int selectedIndex;
  final ValueChanged<int> onSelected;
  final bool extended;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Container(
      decoration: BoxDecoration(
        color: colors.surfaceContainerLow,
        border: Border(
          right: BorderSide(color: colors.outlineVariant),
        ),
      ),
      child: SizedBox(
        width: extended ? 224 : null,
        child: Column(
          children: [
            Expanded(
              child: NavigationRail(
                extended: extended,
                minExtendedWidth: 224,
                backgroundColor: Colors.transparent,
                selectedIndex: selectedIndex,
                onDestinationSelected: onSelected,
                labelType: extended ? NavigationRailLabelType.none : NavigationRailLabelType.all,
                destinations: [
                  for (final item in destinations)
                    NavigationRailDestination(
                      icon: Icon(item.icon),
                      selectedIcon: Icon(item.selectedIcon),
                      label: Text(item.label),
                    ),
                ],
              ),
            ),
            if (extended)
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
                child: Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: colors.primaryContainer.withValues(alpha: 0.45),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        Icons.offline_pin_outlined,
                        size: 18,
                        color: colors.primary,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          AppConstants.appSubtitle,
                          style: Theme.of(context).textTheme.labelSmall?.copyWith(
                                color: colors.onSurfaceVariant,
                              ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
