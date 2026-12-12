import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:prova01/main.dart';

void main() {
  testWidgets('Cadastra um recém nascido e mostra na lista', (WidgetTester tester) async {
    SharedPreferences.setMockInitialValues({});
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    expect(find.text('Listagen de Recém Nascidos'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.add));
    await tester.pumpAndSettle();

    final campos = find.byType(TextField);
    await tester.enterText(campos.at(0), 'Maria');
    await tester.enterText(campos.at(1), '10/01/2020');
    await tester.enterText(campos.at(2), 'Hospital São Paulo');
    await tester.enterText(campos.at(3), '3,55');
    await tester.enterText(campos.at(4), '0.52');
    await tester.tap(find.text('SALVAR'));
    await tester.pumpAndSettle();

    expect(find.text('Maria'), findsOneWidget);
    expect(find.text('3.55 kg'), findsOneWidget);
  });
}
