import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:stratum_ui/stratum_ui.dart';

void main() {
  group('StratumTheme', () {
    testWidgets('falls back to light defaults when no extension is registered',
        (tester) async {
      late StratumThemeData resolved;

      await tester.pumpWidget(
        MaterialApp(
          theme: ThemeData.light(),
          home: Builder(
            builder: (context) {
              resolved = StratumTheme.of(context);
              return const SizedBox.shrink();
            },
          ),
        ),
      );

      expect(resolved, equals(const StratumThemeData.light()));
    });

    testWidgets('falls back to dark defaults in dark brightness',
        (tester) async {
      late StratumThemeData resolved;

      await tester.pumpWidget(
        MaterialApp(
          theme: ThemeData.dark(),
          home: Builder(
            builder: (context) {
              resolved = StratumTheme.of(context);
              return const SizedBox.shrink();
            },
          ),
        ),
      );

      expect(resolved, equals(const StratumThemeData.dark()));
    });

    testWidgets('returns registered StratumThemeData extension when provided',
        (tester) async {
      const customPrimary = Color(0xFF7C3AED);
      final customTheme = const StratumThemeData.light().copyWith(
        colors: const StratumColors.light().copyWith(primary: customPrimary),
        defaultBorderRadius: StratumRadius.lg,
      );
      late StratumThemeData resolved;

      await tester.pumpWidget(
        MaterialApp(
          theme: ThemeData.light().copyWith(extensions: [customTheme]),
          home: Builder(
            builder: (context) {
              resolved = StratumTheme.of(context);
              return const SizedBox.shrink();
            },
          ),
        ),
      );

      expect(resolved, equals(customTheme));
      expect(resolved.colors.primary, equals(customPrimary));
      expect(resolved.defaultBorderRadius, equals(StratumRadius.lg));
    });

    test('lerp interpolates between light and dark theme data', () {
      const light = StratumThemeData.light(defaultBorderRadius: 8);
      const dark = StratumThemeData.dark(defaultBorderRadius: 16);

      final mid = light.lerp(dark, 0.5);

      expect(mid.defaultBorderRadius, equals(12));
      expect(
        mid.colors.primary,
        equals(Color.lerp(light.colors.primary, dark.colors.primary, 0.5)),
      );
    });
  });
}
