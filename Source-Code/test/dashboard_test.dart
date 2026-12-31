import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:rainwater_calculator/data/sample_challans.dart';
import 'package:rainwater_calculator/screens/overview_screen.dart';
import 'package:rainwater_calculator/theme/traffic_fine_theme.dart';

void main() {
  testWidgets('Dashboard renders Total, Pending, and Paid challan summary cards',
      (tester) async {
    tester.view.physicalSize = const Size(1280, 1200);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    final fixedDate = DateTime(2026, 12, 31);
    final challans = SampleChallans.challans(referenceDate: fixedDate);
    final vehicles = SampleChallans.vehicles();

    await tester.pumpWidget(
      MaterialApp(
        theme: TrafficFineTheme.light,
        home: Scaffold(
          body: OverviewScreen(
            fines: challans,
            vehicles: vehicles,
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Challan Summary'), findsOneWidget);
    expect(find.text('Total Challans'), findsOneWidget);
    expect(find.text('Pending Challans'), findsOneWidget);
    expect(find.text('Paid Challans'), findsOneWidget);

    expect(find.text('8'), findsOneWidget);
    expect(find.text('4'), findsNWidgets(2));
    expect(find.text('₹8000.00'), findsOneWidget);
    expect(find.text('₹4000.00'), findsNWidgets(2));

    expect(find.text('TN 37 AB 4821'), findsWidgets);
    expect(find.text('KA 01 MJ 9034'), findsWidgets);
    expect(find.text('TN 38 CK 1120'), findsWidgets);
  });
}
