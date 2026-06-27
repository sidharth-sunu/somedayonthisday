// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:someday_on_this_day/main.dart';
import 'package:someday_on_this_day/models/historical_event.dart';

void main() {
  testWidgets('App shows header and facts list', (WidgetTester tester) async {
    final events = [
      HistoricalEvent(year: 2000, description: 'Sample fact for test'),
    ];

    await tester.pumpWidget(MaterialApp(home: HomePage(events: events, themeMode: ThemeMode.light, onToggleTheme: () {})));

    expect(find.text('On this day in history'), findsOneWidget);
    expect(find.text('Sample fact for test'), findsOneWidget);
    expect(find.text('2000'), findsOneWidget);
  });
}
