import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:stratum_ui/stratum_ui.dart';

void main() {
  const lightTheme = StratumThemeData.light();
  const darkTheme = StratumThemeData.dark();

  group('Dialog style strategies', () {
    test('CenterDialogStrategy resolves centered layout without close button',
        () {
      const strategy = CenterDialogStrategy();
      final resolved = strategy.resolve(
        const DialogStyleContext(theme: lightTheme),
      );

      expect(resolved.backgroundColor, equals(lightTheme.colors.surface));
      expect(resolved.showCloseButton, isFalse);
      expect(resolved.textAlign, equals(TextAlign.center));
      expect(resolved.actionsAlignment, equals(MainAxisAlignment.center));
      expect(resolved.expandActions, isTrue);
      expect(resolved.iconColor, equals(lightTheme.colors.primary));
      expect(
        resolved.borderRadius,
        equals(BorderRadius.circular(lightTheme.defaultBorderRadius + 4)),
      );
    });

    test(
      'CancelableDialogStrategy resolves start-aligned layout with close button',
      () {
        const strategy = CancelableDialogStrategy();
        final resolved = strategy.resolve(
          const DialogStyleContext(theme: darkTheme),
        );

        expect(resolved.backgroundColor, equals(darkTheme.colors.surface));
        expect(resolved.showCloseButton, isTrue);
        expect(resolved.textAlign, equals(TextAlign.start));
        expect(resolved.actionsAlignment, equals(MainAxisAlignment.end));
        expect(resolved.expandActions, isFalse);
        expect(resolved.titleStyle?.color, equals(darkTheme.colors.onSurface));
      },
    );

    test('BaseDialogStyleStrategy maps StratumStatus to semantic icon colors',
        () {
      const strategy = CenterDialogStrategy();

      final neutral = strategy.resolve(
        const DialogStyleContext(
          theme: lightTheme,
          status: StratumStatus.neutral,
        ),
      );
      final success = strategy.resolve(
        const DialogStyleContext(
          theme: lightTheme,
          status: StratumStatus.success,
        ),
      );
      final warning = strategy.resolve(
        const DialogStyleContext(
          theme: lightTheme,
          status: StratumStatus.warning,
        ),
      );
      final error = strategy.resolve(
        const DialogStyleContext(
          theme: lightTheme,
          status: StratumStatus.error,
        ),
      );

      expect(neutral.iconColor, equals(lightTheme.colors.primary));
      expect(success.iconColor, equals(lightTheme.colors.success));
      expect(warning.iconColor, equals(lightTheme.colors.warning));
      expect(error.iconColor, equals(lightTheme.colors.destructive));
    });
  });
}
