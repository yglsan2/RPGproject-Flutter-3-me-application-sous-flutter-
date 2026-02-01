// Test de fumée pour PNJDR : l'application se lance et affiche le titre.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pnjdr/main.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  testWidgets('L\'application affiche le titre PNJDR', (WidgetTester tester) async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    await tester.pumpWidget(MyApp(prefs: prefs));
    await tester.pumpAndSettle();

    expect(find.text('PNJDR'), findsOneWidget);
  });
}
