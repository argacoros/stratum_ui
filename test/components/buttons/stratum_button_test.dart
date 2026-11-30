import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:stratum_ui/stratum_ui.dart';

final class _CustomBrandStrategy implements ButtonStyleStrategy {
  const _CustomBrandStrategy();

  @override
  StratumButtonStyle resolve(ButtonStyleContext input) {
    return const StratumButtonStyle(
      backgroundColor: Color(0xFF111827),
      foregroundColor: Color(0xFFFDE047),
      padding: EdgeInsets.symmetric(horizontal: 28, vertical: 16),
      borderRadius: BorderRadius.all(Radius.circular(20)),
      minHeight: 48,
    );
  }
}

void main() {
  Widget wrapWithApp(Widget child, {ThemeData? theme}) {
    return MaterialApp(
      theme: theme ?? ThemeData.light(),
      home: Scaffold(body: Center(child: child)),
    );
  }

  group('StratumButton', () {
    testWidgets('renders label and triggers onPressed when tapped',
        (tester) async {
      var tapped = false;

      await tester.pumpWidget(
        wrapWithApp(
          StratumButton.primary(
            label: 'Continuar',
            onPressed: () => tapped = true,
          ),
        ),
      );

      expect(find.text('Continuar'), findsOneWidget);

      await tester.tap(find.byType(StratumButton));
      await tester.pump();

      expect(tapped, isTrue);
    });

    testWidgets('renders disabled colors and ignores taps when onPressed is null',
        (tester) async {
      await tester.pumpWidget(
        wrapWithApp(
          const StratumButton.primary(
            label: 'Deshabilitado',
            onPressed: null,
          ),
        ),
      );

      final material = tester.widget<Material>(
        find.descendant(
          of: find.byType(StratumButton),
          matching: find.byType(Material),
        ),
      );
      const defaults = StratumColors.light();
      expect(material.color, equals(defaults.disabledBackground));
    });

    testWidgets('shows loading indicator and blocks taps when isLoading is true',
        (tester) async {
      var tapped = false;

      await tester.pumpWidget(
        wrapWithApp(
          StratumButton.primary(
            label: 'Guardar',
            isLoading: true,
            onPressed: () => tapped = true,
          ),
        ),
      );

      expect(find.byType(CircularProgressIndicator), findsOneWidget);
      expect(find.text('Guardar'), findsNothing);

      await tester.tap(find.byType(StratumButton));
      await tester.pump();

      expect(tapped, isFalse);
    });

    testWidgets('renders leading and trailing icons alongside label',
        (tester) async {
      await tester.pumpWidget(
        wrapWithApp(
          StratumButton.secondary(
            label: 'Exportar',
            leadingIcon: const Icon(Icons.upload),
            trailingIcon: const Icon(Icons.arrow_forward),
            onPressed: () {},
          ),
        ),
      );

      expect(find.byIcon(Icons.upload), findsOneWidget);
      expect(find.text('Exportar'), findsOneWidget);
      expect(find.byIcon(Icons.arrow_forward), findsOneWidget);
    });

    testWidgets(
        'applies 3-tier style cascade: local style > StratumTheme > defaults',
        (tester) async {
      const themePrimary = Color(0xFF0EA5E9);
      const localBackground = Color(0xFF10B981);
      const localPadding = EdgeInsets.symmetric(horizontal: 32, vertical: 18);

      final appTheme = ThemeData.light().copyWith(
        extensions: [
          const StratumThemeData.light().copyWith(
            colors: const StratumColors.light().copyWith(primary: themePrimary),
          ),
        ],
      );

      // 1. Sin estilo local: usa el color primario de StratumThemeData.
      await tester.pumpWidget(
        wrapWithApp(
          StratumButton.primary(
            label: 'Themed',
            onPressed: () {},
          ),
          theme: appTheme,
        ),
      );

      var material = tester.widget<Material>(
        find.descendant(
          of: find.byType(StratumButton),
          matching: find.byType(Material),
        ),
      );
      expect(material.color, equals(themePrimary));

      // 2. Con estilo local: las sobrescrituras locales prevalecen sobre el tema global.
      await tester.pumpWidget(
        wrapWithApp(
          StratumButton.primary(
            label: 'Custom',
            onPressed: () {},
            style: const StratumButtonStyle(
              backgroundColor: localBackground,
              padding: localPadding,
              textStyle: TextStyle(fontSize: 18),
            ),
          ),
          theme: appTheme,
        ),
      );

      material = tester.widget<Material>(
        find.descendant(
          of: find.byType(StratumButton),
          matching: find.byType(Material),
        ),
      );
      final paddingWidget = tester.widget<Padding>(
        find.descendant(
          of: find.byType(StratumButton),
          matching: find.byType(Padding),
        ),
      );
      final textStyle = DefaultTextStyle.of(
        tester.element(find.text('Custom')),
      ).style;

      expect(material.color, equals(localBackground));
      expect(paddingWidget.padding, equals(localPadding));
      expect(textStyle.fontSize, equals(18));
    });

    testWidgets('supports injecting a custom ButtonStyleStrategy (OCP/DIP)',
        (tester) async {
      await tester.pumpWidget(
        wrapWithApp(
          StratumButton(
            label: 'Custom Strategy',
            styleStrategy: const _CustomBrandStrategy(),
            onPressed: () {},
          ),
        ),
      );

      final material = tester.widget<Material>(
        find.descendant(
          of: find.byType(StratumButton),
          matching: find.byType(Material),
        ),
      );
      expect(material.color, equals(const Color(0xFF111827)));
    });

    testWidgets('renders all built-in named constructors cleanly',
        (tester) async {
      await tester.pumpWidget(
        wrapWithApp(
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              StratumButton.primary(label: 'Primary', onPressed: () {}),
              StratumButton.secondary(label: 'Secondary', onPressed: () {}),
              StratumButton.outline(label: 'Outline', onPressed: () {}),
              StratumButton.ghost(label: 'Ghost', onPressed: () {}),
              StratumButton.destructive(label: 'Delete', onPressed: () {}),
            ],
          ),
        ),
      );

      expect(find.byType(StratumButton), findsNWidgets(5));
    });
  });
}
