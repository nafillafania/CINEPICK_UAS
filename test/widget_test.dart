// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';

import 'package:cinepick/main.dart';

void main() {
  testWidgets('opens the top-rated movies page from navigation', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const CinePickApp());

    await tester.tap(find.text('Rating'));
    await tester.pump();

    expect(find.text('Film Rating Tertinggi'), findsOneWidget);
  });

  testWidgets('opens the watchlist page from navigation', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const CinePickApp());

    await tester.tap(find.text('Tontonan'));
    await tester.pump();

    expect(find.text('Daftar Tontonan'), findsOneWidget);
  });
}
