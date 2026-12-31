import 'package:material_ui/material_ui.dart';

import '../core/app_constants.dart';
import '../theme/traffic_fine_theme.dart';
import '../widgets/app_navigation.dart';
import '../widgets/responsive_app_shell.dart';
import 'add_fine_screen.dart';
import 'fines_list_screen.dart';
import 'overview_screen.dart';
import 'reports_screen.dart';
import 'vehicles_screen.dart';

/// Additive TrafficFine Tracker app shell with responsive header, navigation,
/// content container, and footer.
///
/// Mirrors the template's Material 3 setup without altering existing `main.dart`
/// or `app.dart`. Wire into `main.dart` when ready for Milestone M1.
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
        onViewFines: () => setState(() => _selectedIndex = 1),
        onLogFine: _openAddFine,
      ),
      const FinesListScreen(),
      const VehiclesScreen(),
      const ReportsScreen(),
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
