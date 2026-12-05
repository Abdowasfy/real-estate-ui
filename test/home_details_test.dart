import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:real_estate_ui/pages/home/home_page.dart';
import 'package:real_estate_ui/pages/home/widgets/property_data.dart';
import 'package:real_estate_ui/pages/home_details/home_details.dart';

void main() {
  testWidgets('HomeDetails renders property info and toggles favorites', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        home: HomeDetails(property: properties.first),
      ),
    );

    expect(find.text('Luxury Modern Villa'), findsOneWidget);
    expect(find.text('\$250,000'), findsOneWidget);
    expect(find.text('New Cairo, Egypt'), findsOneWidget);
    expect(find.text('4 Beds'), findsOneWidget);
    expect(find.text('3 Baths'), findsOneWidget);
    expect(find.text('300 m²'), findsOneWidget);
    expect(find.text('Description'), findsOneWidget);
    expect(find.text('1 / 5'), findsOneWidget);
    expect(find.text('Add to Favorites'), findsOneWidget);

    await tester.drag(find.byType(PageView), const Offset(-400, 0));
    await tester.pumpAndSettle();
    expect(find.text('2 / 5'), findsOneWidget);

    await tester.tap(find.text('Add to Favorites'));
    await tester.pumpAndSettle();
    expect(find.text('Added to Favorites'), findsOneWidget);
  });

  testWidgets('Tapping a property on HomePage navigates to HomeDetails', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 2.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      const MaterialApp(
        home: HomePage(),
      ),
    );

    await tester.tap(find.text('Modern Apartment'));
    await tester.pumpAndSettle();

    expect(find.byType(HomeDetails), findsOneWidget);
    expect(find.text('Modern Apartment'), findsOneWidget);
    expect(find.text('\$180,000'), findsOneWidget);
    expect(find.text('Dubai, UAE'), findsOneWidget);
    expect(find.text('3 Beds'), findsOneWidget);
    expect(find.text('2 Baths'), findsOneWidget);
    expect(find.text('185 m²'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.arrow_back_ios_new));
    await tester.pumpAndSettle();
    expect(find.byType(HomeDetails), findsNothing);
    expect(find.text('Popular Properties'), findsOneWidget);
  });
}
