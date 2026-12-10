// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:carrentalsystem/app.dart';
import 'package:carrentalsystem/pages/signup_page.dart';

void main() {
  testWidgets('DriveEasy app starts on signup', (WidgetTester tester) async {
    final logo = await rootBundle.load('lib/assets/drive_easy_car_logo.png');
    await tester.pumpWidget(const MyApp());

    expect(logo.lengthInBytes, greaterThan(0));
    expect(find.text('DriveEasy'), findsOneWidget);
    expect(find.text('Create Account'), findsOneWidget);
    expect(find.text('Sign Up'), findsOneWidget);
    expect(find.text('Login'), findsOneWidget);
  });

  testWidgets('Signup screen uses the splash car logo', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: SignupPage()));

    final logo = tester.widget<Image>(find.byType(Image));
    final imageProvider = logo.image;
    expect(imageProvider, isA<AssetImage>());
    if (imageProvider is AssetImage) {
      expect(imageProvider.assetName, 'lib/assets/drive_easy_car_logo.png');
    }
  });
}
