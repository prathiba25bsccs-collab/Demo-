import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:rainwater_calculator/screens/traffic_fine_shell.dart';
import 'package:rainwater_calculator/widgets/app_footer.dart';
import 'package:rainwater_calculator/widgets/app_header.dart';
import 'package:rainwater_calculator/widgets/app_navigation.dart';

void main() {
  Future<void> pumpAtSize(WidgetTester tester, Size size) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const TrafficFineTrackerApp());
    await tester.pumpAndSettle();
  }

  testWidgets('Compact layout shows header, bottom nav, and footer', (tester) async {
    await pumpAtSize(tester, const Size(390, 844));

    expect(find.byType(AppHeader), findsOneWidget);
    expect(find.byType(AppBottomNavigation), findsOneWidget);
    expect(find.byType(AppSideNavigation), findsNothing);
    expect(find.byType(AppFooter), findsOneWidget);

    await tester.tap(find.descendant(
      of: find.byType(AppBottomNavigation),
      matching: find.text('Fines'),
    ));
    await tester.pumpAndSettle();

    expect(find.text('No traffic fines logged'), findsOneWidget);
  });

  testWidgets('Medium layout switches to collapsed NavigationRail', (tester) async {
    await pumpAtSize(tester, const Size(800, 900));

    expect(find.byType(AppHeader), findsOneWidget);
    expect(find.byType(AppSideNavigation), findsOneWidget);
    expect(find.byType(AppBottomNavigation), findsNothing);
    expect(find.byType(AppFooter), findsOneWidget);

    final rail = tester.widget<NavigationRail>(find.byType(NavigationRail));
    expect(rail.extended, isFalse);
  });

  testWidgets('Expanded layout switches to extended NavigationRail and footer links work',
      (tester) async {
    await pumpAtSize(tester, const Size(1280, 800));

    expect(find.byType(AppHeader), findsOneWidget);
    expect(find.byType(AppSideNavigation), findsOneWidget);
    expect(find.byType(AppBottomNavigation), findsNothing);
    expect(find.byType(AppFooter), findsOneWidget);

    final rail = tester.widget<NavigationRail>(find.byType(NavigationRail));
    expect(rail.extended, isTrue);

    await tester.tap(find.descendant(
      of: find.byType(AppFooter),
      matching: find.text('Vehicles'),
    ));
    await tester.pumpAndSettle();

    expect(find.text('No vehicles added'), findsOneWidget);
  });
}
