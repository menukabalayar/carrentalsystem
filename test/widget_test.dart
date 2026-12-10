// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:carrentalsystem/app.dart';

void main() {
  testWidgets('DriveEasy splash screen renders', (WidgetTester tester) async {
    final image = await rootBundle.load('lib/assets/splash_car.jpg');
    final logo = await rootBundle.load('lib/assets/drive_easy_car_logo.png');
    await tester.pumpWidget(const MyApp());

    expect(image.lengthInBytes, greaterThan(0));
    expect(logo.lengthInBytes, greaterThan(0));
    expect(find.text('DriveEasy'), findsOneWidget);
    expect(find.text('Get Started'), findsOneWidget);
    expect(find.text('Login'), findsOneWidget);
  });
}
