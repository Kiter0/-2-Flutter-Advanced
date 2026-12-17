import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:module_control_2/screens/search_history_screen.dart';

void main() {
  testWidgets('введений запит з’являється в історії', (tester) async {
    SharedPreferences.setMockInitialValues({});

    await tester.pumpWidget(const MaterialApp(home: SearchHistoryScreen()));
    await tester.pumpAndSettle();

    expect(find.text('Історія порожня'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'Flutter');
    await tester.tap(find.text('Пошук'));
    await tester.pumpAndSettle();

    expect(find.text('Flutter'), findsOneWidget);
    expect(find.text('Історія порожня'), findsNothing);
  });
}