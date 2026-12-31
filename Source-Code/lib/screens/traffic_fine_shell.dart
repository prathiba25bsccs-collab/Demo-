import 'package:material_ui/material_ui.dart';

import '../core/app_constants.dart';
import '../theme/traffic_fine_theme.dart';
import 'fines_list_screen.dart';
import 'overview_screen.dart';
import 'reports_screen.dart';
import 'vehicles_screen.dart';

/// Additive TrafficFine Tracker app shell.
///
/// Mirrors the template's `NavigationBar` + `IndexedStack` structure without
/// altering existing `main.dart` or `app.dart`. Wire into `main.dart` in M1.
class TrafficFineTrackerApp extends StatefulWidget {
  const TrafficFineTrackerApp({super.key});

  @override
  State<TrafficFineTrackerApp> createState() => _TrafficFineTrackerAppState();
}

class _TrafficFineTrackerAppState extends State<TrafficFineTrackerApp> {
  final ThemeMode _themeMode = ThemeMode.system;
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final destinations = <Widget>[
      OverviewScreen(onViewFines: () => setState(() => _selectedIndex = 1)),
      const FinesListScreen(),
      const VehiclesScreen(),
      const ReportsScreen(),
    ];

    return MaterialApp(
      title: AppConstants.appName,
      debugShowCheckedModeBanner: false,
      theme: TrafficFineTheme.light,
      darkTheme: TrafficFineTheme.dark,
      themeMode: _themeMode,
      home: Scaffold(
        body: IndexedStack(index: _selectedIndex, children: destinations),
        bottomNavigationBar: NavigationBar(
          selectedIndex: _selectedIndex,
          onDestinationSelected: (index) => setState(() => _selectedIndex = index),
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.dashboard_outlined),
              selectedIcon: Icon(Icons.dashboard),
              label: 'Overview',
            ),
            NavigationDestination(
              icon: Icon(Icons.receipt_long_outlined),
              selectedIcon: Icon(Icons.receipt_long),
              label: 'Fines',
            ),
            NavigationDestination(
              icon: Icon(Icons.directions_car_outlined),
              selectedIcon: Icon(Icons.directions_car),
              label: 'Vehicles',
            ),
            NavigationDestination(
              icon: Icon(Icons.bar_chart_outlined),
              selectedIcon: Icon(Icons.bar_chart),
              label: 'Reports',
            ),
          ],
        ),
      ),
    );
  }
}
