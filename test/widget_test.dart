// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:ghar_khoj_app/app.dart';
import 'package:ghar_khoj_app/pages/dashboard_page.dart';

void main() {
  testWidgets('splash screen smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const GharKhojApp());

    expect(find.text('GharKhoj'), findsOneWidget);
    expect(find.text('Find Your Perfect Home'), findsOneWidget);

    await tester.pump(const Duration(seconds: 3));
  });

  testWidgets('dashboard filters and saves properties', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: DashboardPage()));
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('Filter properties'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(ChoiceChip, 'Apartment').last);
    await tester.tap(find.text('Apply'));
    await tester.pumpAndSettle();

    expect(find.text('1 Properties'), findsOneWidget);
    await tester.ensureVisible(find.text('Luxury Apartment'));
    expect(find.text('Luxury Apartment'), findsOneWidget);

    await tester.ensureVisible(find.byTooltip('Save Luxury Apartment'));
    await tester.tap(find.byTooltip('Save Luxury Apartment'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Saved'));
    await tester.pumpAndSettle();

    expect(find.text('Luxury Apartment'), findsOneWidget);
    await tester.tap(find.byTooltip('Remove Luxury Apartment from saved'));
    await tester.pumpAndSettle();
    expect(find.text('No Saved Properties Yet'), findsOneWidget);
  });

  testWidgets('dashboard notification and profile actions work', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: DashboardPage()));
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('Notifications'));
    await tester.pumpAndSettle();
    expect(
      find.text('You are all caught up. New property alerts will appear here.'),
      findsOneWidget,
    );
    await tester.tap(find.text('Close'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Search'));
    await tester.pumpAndSettle();
    expect(find.text('Search Properties'), findsOneWidget);
    await tester.enterText(find.byType(TextField), 'Koteshwor');
    await tester.pumpAndSettle();
    expect(find.text('Affordable Room'), findsOneWidget);
    expect(find.text('Luxury Apartment'), findsNothing);

    await tester.tap(find.text('Profile'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Edit Profile'));
    await tester.pumpAndSettle();
    await tester.enterText(
      find.byKey(const ValueKey('profile-name-field')),
      'Anish',
    );
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();

    expect(find.text('Welcome, Anish'), findsOneWidget);
  });
}
