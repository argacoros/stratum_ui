import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:stratum_ui/stratum_ui.dart';

final class _CustomBrandTextFieldStrategy implements TextFieldStyleStrategy {
  const _CustomBrandTextFieldStrategy();

  @override
  StratumTextFieldStyle resolve(TextFieldStyleContext input) {
    return const StratumTextFieldStyle(
      fillColor: Color(0xFF111827),
      borderColor: Color(0xFFFDE047),
      focusedBorderColor: Color(0xFF38BDF8),
      borderWidth: 2,
      borderRadius: BorderRadius.all(Radius.circular(18)),
    );
  }
}

void main() {
  Widget wrapWithApp(Widget child, {ThemeData? theme}) {
    return MaterialApp(
      theme: theme ?? ThemeData.light(),
      home: Scaffold(
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: child,
        ),
      ),
    );
  }

  group('StratumTextField', () {
    testWidgets(
      'outlined renders label, required marker, hint, helper, prefixIcon and triggers onChanged',
      (tester) async {
        String? latestValue;

        await tester.pumpWidget(
          wrapWithApp(
            StratumTextField.outlined(
              label: 'Correo electrónico',
              isRequired: true,
              hintText: 'usuario@empresa.com',
              helperText: 'Usaremos este correo para enviarte avisos.',
              prefixIcon: const Icon(Icons.email_outlined),
              onChanged: (value) => latestValue = value,
            ),
          ),
        );

        expect(find.text('Correo electrónico *'), findsOneWidget);
        expect(find.text('usuario@empresa.com'), findsOneWidget);
        expect(
          find.text('Usaremos este correo para enviarte avisos.'),
          findsOneWidget,
        );
        expect(find.byIcon(Icons.email_outlined), findsOneWidget);

        await tester.enterText(
          find.byType(TextFormField),
          'hola@stratum.dev',
        );
        await tester.pump();

        expect(latestValue, equals('hola@stratum.dev'));
      },
    );

    testWidgets(
      'password constructor starts obscured and toggles visibility when tapping suffix icon',
      (tester) async {
        await tester.pumpWidget(
          wrapWithApp(
            const StratumTextField.password(
              label: 'Contraseña',
              hintText: 'Ingresa tu contraseña',
            ),
          ),
        );

        expect(find.byIcon(Icons.lock_outline), findsOneWidget);
        expect(find.byIcon(Icons.visibility_outlined), findsOneWidget);

        var editableText = tester.widget<EditableText>(
          find.byType(EditableText),
        );
        expect(editableText.obscureText, isTrue);

        await tester.tap(find.byIcon(Icons.visibility_outlined));
        await tester.pump();

        editableText = tester.widget<EditableText>(find.byType(EditableText));
        expect(editableText.obscureText, isFalse);
        expect(find.byIcon(Icons.visibility_off_outlined), findsOneWidget);

        await tester.tap(find.byIcon(Icons.visibility_off_outlined));
        await tester.pump();

        editableText = tester.widget<EditableText>(find.byType(EditableText));
        expect(editableText.obscureText, isTrue);
      },
    );

    testWidgets(
      'search constructor shows clear button only when non-empty and clears text on tap',
      (tester) async {
        String? lastChanged;
        var clearedCalled = false;

        await tester.pumpWidget(
          wrapWithApp(
            StratumTextField.search(
              hintText: 'Buscar componentes...',
              onChanged: (value) => lastChanged = value,
              onClear: () => clearedCalled = true,
            ),
          ),
        );

        expect(find.byIcon(Icons.search), findsOneWidget);
        expect(find.byIcon(Icons.close), findsNothing);

        await tester.enterText(find.byType(TextFormField), 'diálogos');
        await tester.pump();

        expect(find.byIcon(Icons.close), findsOneWidget);
        expect(lastChanged, equals('diálogos'));

        await tester.tap(find.byIcon(Icons.close));
        await tester.pump();

        expect(find.byIcon(Icons.close), findsNothing);
        expect(lastChanged, equals(''));
        expect(clearedCalled, isTrue);
        expect(find.text('diálogos'), findsNothing);
      },
    );

    testWidgets('integrates cleanly with Form validation', (tester) async {
      final formKey = GlobalKey<FormState>();

      await tester.pumpWidget(
        wrapWithApp(
          Form(
            key: formKey,
            child: StratumTextField.outlined(
              label: 'Nombre',
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Este campo es obligatorio.';
                }
                return null;
              },
            ),
          ),
        ),
      );

      expect(formKey.currentState!.validate(), isFalse);
      await tester.pump();

      expect(find.text('Este campo es obligatorio.'), findsOneWidget);

      await tester.enterText(find.byType(TextFormField), 'Oscar');
      expect(formKey.currentState!.validate(), isTrue);
      await tester.pump();

      expect(find.text('Este campo es obligatorio.'), findsNothing);
    });

    testWidgets('renders disabled fill color when enabled is false',
        (tester) async {
      await tester.pumpWidget(
        wrapWithApp(
          const StratumTextField.outlined(
            label: 'Campo deshabilitado',
            initialValue: 'Solo lectura',
            enabled: false,
          ),
        ),
      );

      final textField = tester.widget<TextField>(find.byType(TextField));
      const defaults = StratumColors.light();
      expect(textField.enabled, isFalse);
      expect(textField.decoration?.fillColor, equals(defaults.disabledBackground));
    });

    testWidgets(
      'applies 3-tier style cascade: local style > StratumTheme > defaults',
      (tester) async {
        const themePrimary = Color(0xFF0EA5E9);
        const localFill = Color(0xFFECFDF5);
        const localBorderRadius = BorderRadius.all(Radius.circular(20));

        final appTheme = ThemeData.light().copyWith(
          extensions: [
            const StratumThemeData.light().copyWith(
              colors:
                  const StratumColors.light().copyWith(primary: themePrimary),
            ),
          ],
        );

        // 1. Sin estilo local: usa el color primario de StratumThemeData.
        await tester.pumpWidget(
          wrapWithApp(
            const StratumTextField.outlined(label: 'Themed'),
            theme: appTheme,
          ),
        );

        var textField = tester.widget<TextField>(find.byType(TextField));
        var focusedBorder =
            textField.decoration!.focusedBorder! as OutlineInputBorder;
        expect(focusedBorder.borderSide.color, equals(themePrimary));

        // 2. Con estilo local: prevalece sobre el tema global.
        await tester.pumpWidget(
          wrapWithApp(
            const StratumTextField.outlined(
              label: 'Custom',
              style: StratumTextFieldStyle(
                fillColor: localFill,
                borderRadius: localBorderRadius,
              ),
            ),
            theme: appTheme,
          ),
        );

        textField = tester.widget<TextField>(find.byType(TextField));
        focusedBorder =
            textField.decoration!.focusedBorder! as OutlineInputBorder;

        expect(textField.decoration!.fillColor, equals(localFill));
        expect(focusedBorder.borderRadius, equals(localBorderRadius));
      },
    );

    testWidgets('supports injecting a custom TextFieldStyleStrategy (OCP/DIP)',
        (tester) async {
      await tester.pumpWidget(
        wrapWithApp(
          const StratumTextField(
            label: 'Custom Strategy',
            styleStrategy: _CustomBrandTextFieldStrategy(),
          ),
        ),
      );

      final textField = tester.widget<TextField>(find.byType(TextField));
      final enabledBorder =
          textField.decoration!.enabledBorder! as OutlineInputBorder;

      expect(textField.decoration!.fillColor, equals(const Color(0xFF111827)));
      expect(enabledBorder.borderSide.color, equals(const Color(0xFFFDE047)));
      expect(enabledBorder.borderSide.width, equals(2));
    });
  });
}
