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
}
