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

  testWidgets('Compact layout shows all 5 bottom navigation links and switches pages',
      (tester) async {
    await pumpAtSize(tester, const Size(390, 844));

    expect(find.byType(AppHeader), findsOneWidget);
    expect(find.byType(AppBottomNavigation), findsOneWidget);
    expect(find.byType(AppSideNavigation), findsNothing);
    expect(find.byType(AppFooter), findsOneWidget);

    for (final label in ['Dashboard', 'Vehicles', 'Challans', 'History', 'Notifications']) {
      expect(
        find.descendant(
          of: find.byType(AppBottomNavigation),
          matching: find.text(label),
        ),
        findsOneWidget,
      );
    }

    await tester.tap(find.descendant(
      of: find.byType(AppBottomNavigation),
      matching: find.text('Vehicles'),
    ));
    await tester.pumpAndSettle();
    expect(find.text('Tracked Vehicles'), findsOneWidget);

    await tester.tap(find.descendant(
      of: find.byType(AppBottomNavigation),
      matching: find.text('Challans'),
    ));
    await tester.pumpAndSettle();
    expect(find.text('8 shown'), findsOneWidget);

    await tester.tap(find.descendant(
      of: find.byType(AppBottomNavigation),
      matching: find.text('History'),
    ));
    await tester.pumpAndSettle();
    expect(find.text('Payment History'), findsOneWidget);

    await tester.tap(find.descendant(
      of: find.byType(AppBottomNavigation),
      matching: find.text('Notifications'),
    ));
    await tester.pumpAndSettle();
    expect(find.textContaining('Notifications'), findsWidgets);
  });

  testWidgets('Medium layout switches to collapsed NavigationRail', (tester) async {
    await pumpAtSize(tester, const Size(800, 900));

    expect(find.byType(AppHeader), findsOneWidget);
    expect(find.byType(AppSideNavigation), findsOneWidget);
    expect(find.byType(AppBottomNavigation), findsNothing);
    expect(find.byType(AppFooter), findsOneWidget);

    final rail = tester.widget<NavigationRail>(find.byType(NavigationRail));
    expect(rail.extended, isFalse);
    expect(rail.destinations.length, 5);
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
    expect(rail.destinations.length, 5);

    await tester.tap(find.descendant(
      of: find.byType(AppFooter),
      matching: find.text('History'),
    ));
    await tester.pumpAndSettle();
    expect(find.text('Payment History'), findsOneWidget);

    await tester.tap(find.descendant(
      of: find.byType(AppFooter),
      matching: find.text('Notifications'),
    ));
    await tester.pumpAndSettle();
    expect(find.text('Mark all read'), findsOneWidget);
  });
}
