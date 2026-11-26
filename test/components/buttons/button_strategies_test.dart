import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:stratum_ui/stratum_ui.dart';

void main() {
  const lightTheme = StratumThemeData.light();

  group('Button style strategies', () {
    test('PrimaryButtonStrategy resolves primary palette and size metrics', () {
      const strategy = PrimaryButtonStrategy();

      final sm = strategy.resolve(
        const ButtonStyleContext(theme: lightTheme, size: StratumSize.sm),
      );
      final lg = strategy.resolve(
        const ButtonStyleContext(theme: lightTheme, size: StratumSize.lg),
      );

      expect(sm.backgroundColor, equals(lightTheme.colors.primary));
      expect(sm.foregroundColor, equals(lightTheme.colors.onPrimary));
      expect(sm.minHeight, lessThan(lg.minHeight!));
      expect(sm.textStyle, equals(lightTheme.typography.labelSmall));
      expect(lg.textStyle, equals(lightTheme.typography.labelLarge));
    });

    test('OutlineButtonStrategy resolves transparent surface with border', () {
      const strategy = OutlineButtonStrategy();
      final resolved = strategy.resolve(
        const ButtonStyleContext(theme: lightTheme, size: StratumSize.md),
      );

      expect(resolved.backgroundColor, equals(Colors.transparent));
      expect(resolved.borderColor, equals(lightTheme.colors.outline));
      expect(resolved.borderWidth, greaterThan(0));
    });

    test('GhostButtonStrategy resolves transparent surface without border', () {
      const strategy = GhostButtonStrategy();
      final resolved = strategy.resolve(
        const ButtonStyleContext(theme: lightTheme, size: StratumSize.md),
      );

      expect(resolved.backgroundColor, equals(Colors.transparent));
      expect(resolved.foregroundColor, equals(lightTheme.colors.primary));
      expect(resolved.borderColor, isNull);
    });

    test('DestructiveButtonStrategy resolves destructive palette', () {
      const strategy = DestructiveButtonStrategy();
      final resolved = strategy.resolve(
        const ButtonStyleContext(theme: lightTheme, size: StratumSize.md),
      );

      expect(resolved.backgroundColor, equals(lightTheme.colors.destructive));
      expect(resolved.foregroundColor, equals(lightTheme.colors.onDestructive));
    });
  });
}
