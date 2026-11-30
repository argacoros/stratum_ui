import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:stratum_ui/stratum_ui.dart';

void main() {
  group('StratumTextFieldStyle', () {
    test('merge returns same instance when other is null', () {
      const base = StratumTextFieldStyle(
        fillColor: Colors.white,
        borderColor: Colors.grey,
      );

      expect(base.merge(null), same(base));
    });

    test('merge overrides only non-null properties from other', () {
      const base = StratumTextFieldStyle(
        fillColor: Colors.white,
        disabledFillColor: Colors.black12,
        borderColor: Colors.grey,
        focusedBorderColor: Colors.blue,
        errorBorderColor: Colors.red,
        borderWidth: 1,
        focusedBorderWidth: 1.5,
        borderRadius: StratumRadius.borderMd,
        contentPadding: EdgeInsets.all(12),
        iconSize: 20,
      );

      const override = StratumTextFieldStyle(
        fillColor: Color(0xFFF8FAFC),
        borderRadius: StratumRadius.borderFull,
        focusedBorderWidth: 2,
      );

      final merged = base.merge(override);

      expect(merged.fillColor, equals(const Color(0xFFF8FAFC)));
      expect(merged.disabledFillColor, equals(Colors.black12));
      expect(merged.borderColor, equals(Colors.grey));
      expect(merged.focusedBorderColor, equals(Colors.blue));
      expect(merged.errorBorderColor, equals(Colors.red));
      expect(merged.borderWidth, equals(1));
      expect(merged.focusedBorderWidth, equals(2));
      expect(merged.borderRadius, equals(StratumRadius.borderFull));
      expect(merged.contentPadding, equals(const EdgeInsets.all(12)));
      expect(merged.iconSize, equals(20));
    });

    test('merge combines TextStyle fields instead of discarding base fields',
        () {
      const base = StratumTextFieldStyle(
        textStyle: TextStyle(fontSize: 14, height: 1.4),
        labelStyle: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
        hintStyle: TextStyle(fontSize: 14, color: Colors.grey),
      );
      const override = StratumTextFieldStyle(
        textStyle: TextStyle(fontWeight: FontWeight.w500),
        labelStyle: TextStyle(color: Colors.indigo),
        hintStyle: TextStyle(fontStyle: FontStyle.italic),
      );

      final merged = base.merge(override);

      expect(merged.textStyle?.fontSize, equals(14));
      expect(merged.textStyle?.height, equals(1.4));
      expect(merged.textStyle?.fontWeight, equals(FontWeight.w500));

      expect(merged.labelStyle?.fontSize, equals(14));
      expect(merged.labelStyle?.fontWeight, equals(FontWeight.w600));
      expect(merged.labelStyle?.color, equals(Colors.indigo));

      expect(merged.hintStyle?.fontSize, equals(14));
      expect(merged.hintStyle?.color, equals(Colors.grey));
      expect(merged.hintStyle?.fontStyle, equals(FontStyle.italic));
    });

    test('copyWith updates specified fields and preserves equality', () {
      const original = StratumTextFieldStyle(
        fillColor: Colors.white,
        borderWidth: 1,
        iconSize: 20,
      );
      final updated = original.copyWith(borderWidth: 2, iconSize: 22);
      final identicalCopy = original.copyWith();

      expect(updated.fillColor, equals(Colors.white));
      expect(updated.borderWidth, equals(2));
      expect(updated.iconSize, equals(22));
      expect(updated, isNot(equals(original)));
      expect(identicalCopy, equals(original));
      expect(identicalCopy.hashCode, equals(original.hashCode));
    });
  });
}
