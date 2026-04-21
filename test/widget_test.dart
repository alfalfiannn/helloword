// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:flutteralf/main.dart';

void main() {
  testWidgets('Login to Home smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MyStoreApp());

    // Verify login screen shows.
    expect(find.text('Email'), findsOneWidget);
    expect(find.text('Password'), findsOneWidget);

    // Enter text and tap LOGIN
    await tester.enterText(find.byType(TextField).first, 'test@example.com');
    await tester.enterText(find.byType(TextField).at(1), 'password');
    await tester.tap(find.text('LOGIN'));
    await tester.pumpAndSettle();

    // Verify navigated to home
    expect(find.text('Toko Online'), findsOneWidget);
    expect(find.text('Selamat datang di toko online Flutter'), findsOneWidget);
  });
}
