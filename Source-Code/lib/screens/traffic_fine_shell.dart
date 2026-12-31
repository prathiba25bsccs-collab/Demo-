import 'package:material_ui/material_ui.dart';

import '../core/app_constants.dart';
import '../theme/traffic_fine_theme.dart';
import '../widgets/app_navigation.dart';
import '../widgets/responsive_app_shell.dart';
import 'add_fine_screen.dart';
import 'challan_history_screen.dart';
import 'fines_list_screen.dart';
import 'notifications_screen.dart';
import 'overview_screen.dart';
import 'vehicles_screen.dart';

/// Additive TrafficFine Tracker app shell connecting Dashboard, Vehicles,
/// Challans, History, and Notifications inside [ResponsiveAppShell].
///
/// Leaves existing template core files (`main.dart`, `app.dart`) untouched.
class TrafficFineTrackerApp extends StatefulWidget {
  const TrafficFineTrackerApp({super.key});

  @override
  State<TrafficFineTrackerApp> createState() => _TrafficFineTrackerAppState();
}

class _TrafficFineTrackerAppState extends State<TrafficFineTrackerApp> {
  final GlobalKey<NavigatorState> _navigatorKey = GlobalKey<NavigatorState>();
  ThemeMode _themeMode = ThemeMode.system;
  int _selectedIndex = 0;

  void _cycleThemeMode() {
    setState(() {
      _themeMode = switch (_themeMode) {
        ThemeMode.system => ThemeMode.light,
        ThemeMode.light => ThemeMode.dark,
        ThemeMode.dark => ThemeMode.system,
      };
    });
  }

  void _openAddFine() {
    _navigatorKey.currentState?.push(
      MaterialPageRoute<void>(builder: (_) => const AddFineScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final pages = <Widget>[
      OverviewScreen(
        onViewFines: () => setState(() => _selectedIndex = 2),
        onLogFine: _openAddFine,
      ),
      const VehiclesScreen(),
      const FinesListScreen(),
      const ChallanHistoryScreen(),
      const NotificationsScreen(),
    ];

    return MaterialApp(
      navigatorKey: _navigatorKey,
      title: AppConstants.appName,
      debugShowCheckedModeBanner: false,
      theme: TrafficFineTheme.light,
      darkTheme: TrafficFineTheme.dark,
      themeMode: _themeMode,
      home: ResponsiveAppShell(
        destinations: appDestinations,
        selectedIndex: _selectedIndex,
        onSelectDestination: (index) => setState(() => _selectedIndex = index),
        themeMode: _themeMode,
        onToggleTheme: _cycleThemeMode,
        onPrimaryAction: _openAddFine,
        primaryActionLabel: 'Log Fine',
        body: IndexedStack(index: _selectedIndex, children: pages),
      ),
    );
  }
}
