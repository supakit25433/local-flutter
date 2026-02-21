// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_application_1/app.dart';

void main() {
  testWidgets('Full Auth Flow Test', (WidgetTester tester) async {
    // 1. Build our app and trigger a frame.
    await tester.pumpWidget(const MyApp());

    // 2. Wait for the Splash Screen to finish (100 steps * 20ms = 2s approx + settle)
    await tester.pumpAndSettle();

    // 3. Verify we are on the Login Screen
    expect(find.text('Welcome Back'), findsOneWidget);
    expect(find.widgetWithText(ElevatedButton, 'Login'), findsOneWidget);

    // 4. Perform Login
    await tester.tap(find.widgetWithText(ElevatedButton, 'Login'));

    // First pump for the loading indicator inside button
    await tester.pump();
    expect(find.byType(CircularProgressIndicator), findsOneWidget);

    // Wait for the simulated 1-second login delay
    await tester.pump(const Duration(seconds: 1));
    await tester.pumpAndSettle();

    // 5. Verify we are now on the Home Screen
    expect(find.text('0'), findsOneWidget);

    // 6. Test Counter functionality
    await tester.tap(find.byIcon(Icons.add));
    await tester.pump();
    expect(find.text('1'), findsOneWidget);

    // 7. Test Logout
    await tester.tap(find.byIcon(Icons.logout));
    await tester.pumpAndSettle();
    expect(find.text('Welcome Back'), findsOneWidget);
  });
}
