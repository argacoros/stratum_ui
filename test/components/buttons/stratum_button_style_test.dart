import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:stratum_ui/stratum_ui.dart';

void main() {
  group('StratumButtonStyle', () {
    test('merge returns same instance when other is null', () {
      const base = StratumButtonStyle(
        backgroundColor: Colors.blue,
        padding: EdgeInsets.all(12),
      );

      expect(base.merge(null), same(base));
    });

    test('merge overrides only non-null properties from other', () {
      const base = StratumButtonStyle(
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        borderRadius: StratumRadius.borderMd,
        minHeight: 44,
      );

      const override = StratumButtonStyle(
        backgroundColor: Colors.green,
        padding: EdgeInsets.symmetric(horizontal: 24, vertical: 14),
      );

      final merged = base.merge(override);

      expect(merged.backgroundColor, equals(Colors.green));
      expect(merged.foregroundColor, equals(Colors.white));
      expect(
        merged.padding,
        equals(const EdgeInsets.symmetric(horizontal: 24, vertical: 14)),
      );
      expect(merged.borderRadius, equals(StratumRadius.borderMd));
      expect(merged.minHeight, equals(44));
    });

    test('merge combines TextStyle fields instead of discarding base fields',
        () {
      const base = StratumButtonStyle(
        textStyle: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
      );
      const override = StratumButtonStyle(
        textStyle: TextStyle(fontWeight: FontWeight.w800, letterSpacing: 1.2),
      );

      final merged = base.merge(override);

      expect(merged.textStyle?.fontSize, equals(14));
      expect(merged.textStyle?.fontWeight, equals(FontWeight.w800));
      expect(merged.textStyle?.letterSpacing, equals(1.2));
    });

    test('copyWith updates specified fields and preserves equality', () {
      const original = StratumButtonStyle(
        backgroundColor: Colors.blue,
        elevation: 2,
      );
      final updated = original.copyWith(elevation: 4);

      expect(updated.backgroundColor, equals(Colors.blue));
      expect(updated.elevation, equals(4));
      expect(updated, isNot(equals(original)));
    });
  });
}
