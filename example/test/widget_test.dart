import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:stratum_ui/stratum_ui.dart';
import 'package:stratum_ui_example/main.dart';

void main() {
  testWidgets('renderiza la pantalla de ejemplo con StratumButton',
      (tester) async {
    await tester.pumpWidget(const StratumExampleApp());

    expect(find.text('Stratum UI · Botones'), findsOneWidget);
    expect(find.byType(StratumButton), findsWidgets);

    await tester.tap(find.text('Primario'));
    await tester.pump();

    expect(find.text('Botón primario presionado'), findsOneWidget);
  });

  testWidgets('navega a la pantalla de diálogos y muestra StratumDialog',
      (tester) async {
    await tester.pumpWidget(const StratumExampleApp());

    await tester.tap(find.text('Diálogos'));
    await tester.pumpAndSettle();

    expect(find.text('Stratum UI · Diálogos'), findsOneWidget);

    await tester.tap(find.text('Diálogo centrado'));
    await tester.pumpAndSettle();

    expect(find.byType(StratumDialog), findsOneWidget);
    expect(find.text('Publicar nueva versión'), findsOneWidget);

    await tester.tap(find.text('Publicar'));
    await tester.pumpAndSettle();

    expect(find.byType(StratumDialog), findsNothing);
    expect(find.text('Versión publicada correctamente.'), findsOneWidget);
  });

  testWidgets('navega a la pantalla de campos de texto e interactúa con search',
      (tester) async {
    await tester.pumpWidget(const StratumExampleApp());

    await tester.tap(find.text('Campos'));
    await tester.pumpAndSettle();

    expect(find.text('Stratum UI · Campos de texto'), findsOneWidget);
    expect(find.byType(StratumTextField), findsWidgets);

    final searchField = find.widgetWithText(
      StratumTextField,
      'Buscar componentes...',
    );
    await tester.enterText(searchField, 'botones');
    await tester.pump();

    expect(find.text('Buscando: "botones"'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.close));
    await tester.pump();

    expect(find.text('Buscando: "botones"'), findsNothing);
  });
}
