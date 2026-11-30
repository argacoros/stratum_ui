import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:stratum_ui/stratum_ui.dart';

final class _CustomBrandDialogStrategy implements DialogStyleStrategy {
  const _CustomBrandDialogStrategy();

  @override
  StratumDialogStyle resolve(DialogStyleContext input) {
    return const StratumDialogStyle(
      backgroundColor: Color(0xFF111827),
      borderColor: Color(0xFFFDE047),
      borderWidth: 2,
      elevation: 16,
      showCloseButton: true,
      textAlign: TextAlign.start,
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

  group('StratumDialog', () {
    testWidgets(
      'renders title, description, icon, content and built-in actions',
      (tester) async {
        var primaryTapped = false;
        var secondaryTapped = false;

        await tester.pumpWidget(
          wrapWithApp(
            StratumDialog.center(
              icon: const Icon(Icons.info_outline),
              title: 'Confirmar operación',
              description: 'Revisa los datos antes de continuar.',
              content: const Text('Contenido adicional'),
              secondaryActionLabel: 'Cancelar',
              onSecondaryAction: () => secondaryTapped = true,
              primaryActionLabel: 'Aceptar',
              onPrimaryAction: () => primaryTapped = true,
            ),
          ),
        );

        expect(find.byIcon(Icons.info_outline), findsOneWidget);
        expect(find.text('Confirmar operación'), findsOneWidget);
        expect(
          find.text('Revisa los datos antes de continuar.'),
          findsOneWidget,
        );
        expect(find.text('Contenido adicional'), findsOneWidget);
        expect(find.text('Cancelar'), findsOneWidget);
        expect(find.text('Aceptar'), findsOneWidget);
        expect(find.byIcon(Icons.close), findsNothing);

        await tester.tap(find.text('Cancelar'));
        await tester.pump();
        expect(secondaryTapped, isTrue);

        await tester.tap(find.text('Aceptar'));
        await tester.pump();
        expect(primaryTapped, isTrue);
      },
    );

    testWidgets(
      'StratumDialog.cancelable shows close button and triggers onClose',
      (tester) async {
        var closed = false;

        await tester.pumpWidget(
          wrapWithApp(
            StratumDialog.cancelable(
              title: 'Diálogo cancelable',
              description: 'Puedes cerrarlo desde la esquina superior.',
              onClose: () => closed = true,
            ),
          ),
        );

        expect(find.byIcon(Icons.close), findsOneWidget);

        await tester.tap(find.byIcon(Icons.close));
        await tester.pump();

        expect(closed, isTrue);
      },
    );

    testWidgets(
      'uses destructive StratumButton variant when status is StratumStatus.error',
      (tester) async {
        await tester.pumpWidget(
          wrapWithApp(
            StratumDialog.center(
              title: 'Eliminar cuenta',
              status: StratumStatus.error,
              primaryActionLabel: 'Eliminar',
              onPrimaryAction: () {},
            ),
          ),
        );

        final button = tester.widget<StratumButton>(
          find.widgetWithText(StratumButton, 'Eliminar'),
        );
        expect(button.variant, equals(StratumButtonVariant.destructive));
      },
    );

    testWidgets('uses custom actions instead of built-in labels when provided',
        (tester) async {
      await tester.pumpWidget(
        wrapWithApp(
          StratumDialog.cancelable(
            title: 'Acciones personalizadas',
            primaryActionLabel: 'Ignorado',
            secondaryActionLabel: 'También ignorado',
            actions: [
              StratumButton.ghost(label: 'Más tarde', onPressed: () {}),
              StratumButton.secondary(label: 'Guardar borrador', onPressed: () {}),
            ],
          ),
        ),
      );

      expect(find.text('Ignorado'), findsNothing);
      expect(find.text('También ignorado'), findsNothing);
      expect(find.text('Más tarde'), findsOneWidget);
      expect(find.text('Guardar borrador'), findsOneWidget);
    });

    testWidgets(
      'StratumDialog.show returns true/false for default primary/secondary actions',
      (tester) async {
        bool? result;

        await tester.pumpWidget(
          wrapWithApp(
            Builder(
              builder: (context) => StratumButton.primary(
                label: 'Abrir',
                onPressed: () async {
                  result = await StratumDialog.show<bool>(
                    context,
                    variant: StratumDialogVariant.center,
                    title: 'Confirmar',
                    secondaryActionLabel: 'No',
                    primaryActionLabel: 'Sí',
                  );
                },
              ),
            ),
          ),
        );

        await tester.tap(find.text('Abrir'));
        await tester.pumpAndSettle();

        expect(find.byType(StratumDialog), findsOneWidget);

        await tester.tap(find.text('Sí'));
        await tester.pumpAndSettle();

        expect(find.byType(StratumDialog), findsNothing);
        expect(result, isTrue);

        // Volver a abrir y probar acción secundaria
        await tester.tap(find.text('Abrir'));
        await tester.pumpAndSettle();

        await tester.tap(find.text('No'));
        await tester.pumpAndSettle();

        expect(result, isFalse);
      },
    );

    testWidgets(
      'StratumDialog.show defaults barrierDismissible by variant (false for center, true for cancelable)',
      (tester) async {
        await tester.pumpWidget(
          wrapWithApp(
            Builder(
              builder: (context) => Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  StratumButton.primary(
                    label: 'Abrir center',
                    onPressed: () {
                      StratumDialog.show<void>(
                        context,
                        variant: StratumDialogVariant.center,
                        title: 'Bloqueante',
                        primaryActionLabel: 'Entendido',
                      );
                    },
                  ),
                  StratumButton.outline(
                    label: 'Abrir cancelable',
                    onPressed: () {
                      StratumDialog.show<void>(
                        context,
                        variant: StratumDialogVariant.cancelable,
                        title: 'Descartable',
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        );

        // 1. Center: tocar fuera NO cierra el diálogo.
        await tester.tap(find.text('Abrir center'));
        await tester.pumpAndSettle();
        expect(find.text('Bloqueante'), findsOneWidget);

        await tester.tapAt(const Offset(10, 10));
        await tester.pumpAndSettle();
        expect(find.text('Bloqueante'), findsOneWidget);

        await tester.tap(find.text('Entendido'));
        await tester.pumpAndSettle();
        expect(find.text('Bloqueante'), findsNothing);

        // 2. Cancelable: tocar fuera SÍ cierra el diálogo.
        await tester.tap(find.text('Abrir cancelable'));
        await tester.pumpAndSettle();
        expect(find.text('Descartable'), findsOneWidget);

        await tester.tapAt(const Offset(10, 10));
        await tester.pumpAndSettle();
        expect(find.text('Descartable'), findsNothing);
      },
    );

    testWidgets(
      'StratumDialog.cancelable close button pops modal route by default',
      (tester) async {
        await tester.pumpWidget(
          wrapWithApp(
            Builder(
              builder: (context) => StratumButton.primary(
                label: 'Abrir',
                onPressed: () {
                  StratumDialog.show<void>(
                    context,
                    variant: StratumDialogVariant.cancelable,
                    title: 'Cerrar con X',
                  );
                },
              ),
            ),
          ),
        );

        await tester.tap(find.text('Abrir'));
        await tester.pumpAndSettle();
        expect(find.text('Cerrar con X'), findsOneWidget);

        await tester.tap(find.byIcon(Icons.close));
        await tester.pumpAndSettle();
        expect(find.text('Cerrar con X'), findsNothing);
      },
    );

    testWidgets(
      'applies 3-tier style cascade: local style > StratumTheme > defaults',
      (tester) async {
        const themeSurface = Color(0xFFF0F9FF);
        const localBackground = Color(0xFFECFDF5);
        const localPadding = EdgeInsets.all(32);

        final appTheme = ThemeData.light().copyWith(
          extensions: [
            const StratumThemeData.light().copyWith(
              colors:
                  const StratumColors.light().copyWith(surface: themeSurface),
            ),
          ],
        );

        // 1. Sin estilo local: usa surface de StratumThemeData.
        await tester.pumpWidget(
          wrapWithApp(
            const StratumDialog.center(title: 'Themed'),
            theme: appTheme,
          ),
        );

        var dialog = tester.widget<Dialog>(find.byType(Dialog));
        expect(dialog.backgroundColor, equals(themeSurface));

        // 2. Con estilo local: sobrescribe el tema global.
        await tester.pumpWidget(
          wrapWithApp(
            const StratumDialog.center(
              title: 'Custom',
              style: StratumDialogStyle(
                backgroundColor: localBackground,
                padding: localPadding,
                elevation: 14,
              ),
            ),
            theme: appTheme,
          ),
        );

        dialog = tester.widget<Dialog>(find.byType(Dialog));
        final scrollView = tester.widget<SingleChildScrollView>(
          find.descendant(
            of: find.byType(StratumDialog),
            matching: find.byType(SingleChildScrollView),
          ),
        );

        expect(dialog.backgroundColor, equals(localBackground));
        expect(dialog.elevation, equals(14));
        expect(scrollView.padding, equals(localPadding));
      },
    );

    testWidgets('supports injecting a custom DialogStyleStrategy (OCP/DIP)',
        (tester) async {
      await tester.pumpWidget(
        wrapWithApp(
          const StratumDialog(
            title: 'Custom Strategy',
            styleStrategy: _CustomBrandDialogStrategy(),
          ),
        ),
      );

      final dialog = tester.widget<Dialog>(find.byType(Dialog));
      expect(dialog.backgroundColor, equals(const Color(0xFF111827)));
      expect(dialog.elevation, equals(16));
      expect(find.byIcon(Icons.close), findsOneWidget);
    });
  });
}
