// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:carrentalsystem/pages/home_page.dart';
import 'package:carrentalsystem/pages/signup_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('Home page shows featured cars and navigation', (
    WidgetTester tester,
  ) async {
    final hero = await rootBundle.load('lib/assets/splash_car.jpg');
    final corolla = await rootBundle.load('lib/assets/car_toyota_corolla.png');
    final bmw = await rootBundle.load('lib/assets/car_bmw_3_series.png');
    await tester.pumpWidget(const MyApp());

    expect(hero.lengthInBytes, greaterThan(0));
    expect(corolla.lengthInBytes, greaterThan(0));
    expect(bmw.lengthInBytes, greaterThan(0));

    await tester.tap(find.text('Skip'));
    await tester.pumpAndSettle();

    final fields = find.byType(TextField);
    await tester.enterText(fields.at(0), 'test@example.com');
    await tester.enterText(fields.at(1), 'password123');
    await tester.tap(find.widgetWithText(ElevatedButton, 'Login'));
    await tester.pumpAndSettle();

    expect(find.text('Homepage'), findsOneWidget);
    expect(find.text('Drive Your\nDream Car'), findsOneWidget);
    expect(find.text('Popular Cars'), findsOneWidget);
    expect(find.text('Toyota Corolla'), findsOneWidget);
    expect(find.text('BMW 3 Series'), findsOneWidget);
    expect(find.text('Book Now'), findsOneWidget);
    expect(find.text('Bookings'), findsOneWidget);
  });

  testWidgets('Signup screen uses the splash car logo', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: SignupPage()));

    final logo = tester.widget<Image>(find.byType(Image));
    final imageProvider = logo.image;
    expect(imageProvider, isA<AssetImage>());
    if (imageProvider is AssetImage) {
      expect(imageProvider.assetName, 'assets/images/drive_easy_car_logo.png');
    }
  });
}
