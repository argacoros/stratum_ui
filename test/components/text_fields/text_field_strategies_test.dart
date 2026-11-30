import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:stratum_ui/stratum_ui.dart';

void main() {
  const lightTheme = StratumThemeData.light();
  const darkTheme = StratumThemeData.dark();

  group('TextField style strategies', () {
    test(
      'OutlinedTextFieldStrategy resolves surface palette and size metrics',
      () {
        const strategy = OutlinedTextFieldStrategy();

        final sm = strategy.resolve(
          const TextFieldStyleContext(theme: lightTheme, size: StratumSize.sm),
        );
        final lg = strategy.resolve(
          const TextFieldStyleContext(theme: lightTheme, size: StratumSize.lg),
        );

        expect(sm.fillColor, equals(lightTheme.colors.surface));
        expect(sm.borderColor, equals(lightTheme.colors.outline));
        expect(sm.focusedBorderColor, equals(lightTheme.colors.primary));
        expect(
          sm.borderRadius,
          equals(BorderRadius.circular(lightTheme.defaultBorderRadius)),
        );
        expect(sm.iconSize, lessThan(lg.iconSize!));
        expect(sm.textStyle!.fontSize, lessThan(lg.textStyle!.fontSize!));
      },
    );

    test(
      'SearchTextFieldStrategy resolves secondary fill and pill border radius',
      () {
        const strategy = SearchTextFieldStrategy();
        final resolved = strategy.resolve(
          const TextFieldStyleContext(theme: darkTheme, size: StratumSize.md),
        );

        expect(resolved.fillColor, equals(darkTheme.colors.secondary));
        expect(resolved.borderRadius, equals(StratumRadius.borderFull));
        expect(resolved.focusedBorderColor, equals(darkTheme.colors.primary));
      },
    );

    test(
      'BaseTextFieldStyleStrategy maps StratumStatus to semantic border and cursor colors',
      () {
        const strategy = OutlinedTextFieldStrategy();

        final neutral = strategy.resolve(
          const TextFieldStyleContext(
            theme: lightTheme,
            size: StratumSize.md,
            status: StratumStatus.neutral,
          ),
        );
        final success = strategy.resolve(
          const TextFieldStyleContext(
            theme: lightTheme,
            size: StratumSize.md,
            status: StratumStatus.success,
          ),
        );
        final warning = strategy.resolve(
          const TextFieldStyleContext(
            theme: lightTheme,
            size: StratumSize.md,
            status: StratumStatus.warning,
          ),
        );
        final error = strategy.resolve(
          const TextFieldStyleContext(
            theme: lightTheme,
            size: StratumSize.md,
            status: StratumStatus.error,
          ),
        );

        expect(neutral.borderColor, equals(lightTheme.colors.outline));
        expect(neutral.focusedBorderColor, equals(lightTheme.colors.primary));

        expect(success.borderColor, equals(lightTheme.colors.success));
        expect(success.focusedBorderColor, equals(lightTheme.colors.success));
        expect(success.cursorColor, equals(lightTheme.colors.success));

        expect(warning.borderColor, equals(lightTheme.colors.warning));
        expect(warning.focusedBorderColor, equals(lightTheme.colors.warning));

        expect(error.borderColor, equals(lightTheme.colors.destructive));
        expect(error.focusedBorderColor, equals(lightTheme.colors.destructive));
      },
    );
  });
}
