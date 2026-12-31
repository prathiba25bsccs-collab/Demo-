import 'package:material_ui/material_ui.dart';

/// Material 3 light and dark themes with automobile dashboard accent tokens
/// for TrafficFine Tracker.
///
/// Kept separate from the template's `app_theme.dart` so existing core files
/// remain untouched.
abstract final class TrafficFineTheme {
  static const Color seed = Color(0xFF1E40AF);

  /// Deep cockpit/asphalt gradient anchors for hero cards.
  static const Color asphaltDark = Color(0xFF0F172A);
  static const Color highwayBlue = Color(0xFF1D4ED8);
  static const Color dashboardCyan = Color(0xFF0284C7);

  /// Road-signal semantic accents used on challan KPI cards.
  static const Color pendingAmber = Color(0xFFD97706);
  static const Color paidGreen = Color(0xFF15803D);
  static const Color overdueRed = Color(0xFFDC2626);

  static ThemeData get light => ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: seed,
          brightness: Brightness.light,
        ),
        scaffoldBackgroundColor: const Color(0xFFF3F6FB),
        cardTheme: const CardThemeData(
          elevation: 0,
          color: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(20)),
          ),
        ),
      );

  static ThemeData get dark => ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: seed,
          brightness: Brightness.dark,
        ),
        scaffoldBackgroundColor: const Color(0xFF0B111C),
        cardTheme: const CardThemeData(
          elevation: 0,
          color: Color(0xFF151E2E),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(20)),
          ),
        ),
      );
}
