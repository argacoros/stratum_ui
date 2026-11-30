import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:stratum_ui/stratum_ui.dart';

void main() {
  group('StratumDialogStyle', () {
    test('merge returns same instance when other is null', () {
      const base = StratumDialogStyle(
        backgroundColor: Colors.white,
        padding: EdgeInsets.all(24),
      );

      expect(base.merge(null), same(base));
    });

    test('merge overrides only non-null properties from other', () {
      const base = StratumDialogStyle(
        backgroundColor: Colors.white,
        barrierColor: Colors.black54,
        borderColor: Colors.grey,
        borderWidth: 1,
        borderRadius: StratumRadius.borderLg,
        elevation: 8,
        padding: EdgeInsets.all(24),
        maxWidth: 420,
        showCloseButton: false,
        textAlign: TextAlign.center,
        actionsAlignment: MainAxisAlignment.center,
        expandActions: true,
      );

      const override = StratumDialogStyle(
        backgroundColor: Color(0xFFF8FAFC),
        maxWidth: 480,
        showCloseButton: true,
      );

      final merged = base.merge(override);

      expect(merged.backgroundColor, equals(const Color(0xFFF8FAFC)));
      expect(merged.barrierColor, equals(Colors.black54));
      expect(merged.borderColor, equals(Colors.grey));
      expect(merged.borderWidth, equals(1));
      expect(merged.borderRadius, equals(StratumRadius.borderLg));
      expect(merged.elevation, equals(8));
      expect(merged.padding, equals(const EdgeInsets.all(24)));
      expect(merged.maxWidth, equals(480));
      expect(merged.showCloseButton, isTrue);
      expect(merged.textAlign, equals(TextAlign.center));
      expect(merged.actionsAlignment, equals(MainAxisAlignment.center));
      expect(merged.expandActions, isTrue);
    });

    test(
      'merge combines titleStyle and descriptionStyle fields instead of discarding base fields',
      () {
        const base = StratumDialogStyle(
          titleStyle: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
          descriptionStyle: TextStyle(fontSize: 14, height: 1.45),
        );
        const override = StratumDialogStyle(
          titleStyle: TextStyle(color: Colors.red, letterSpacing: 0.5),
          descriptionStyle: TextStyle(fontWeight: FontWeight.w500),
        );

        final merged = base.merge(override);

        expect(merged.titleStyle?.fontSize, equals(18));
        expect(merged.titleStyle?.fontWeight, equals(FontWeight.w600));
        expect(merged.titleStyle?.color, equals(Colors.red));
        expect(merged.titleStyle?.letterSpacing, equals(0.5));

        expect(merged.descriptionStyle?.fontSize, equals(14));
        expect(merged.descriptionStyle?.height, equals(1.45));
        expect(merged.descriptionStyle?.fontWeight, equals(FontWeight.w500));
      },
    );

    test('copyWith updates specified fields and preserves equality', () {
      const original = StratumDialogStyle(
        backgroundColor: Colors.white,
        elevation: 8,
        maxWidth: 420,
      );
      final updated = original.copyWith(elevation: 12, showCloseButton: true);
      final identicalCopy = original.copyWith();

      expect(updated.backgroundColor, equals(Colors.white));
      expect(updated.elevation, equals(12));
      expect(updated.maxWidth, equals(420));
      expect(updated.showCloseButton, isTrue);
      expect(updated, isNot(equals(original)));
      expect(identicalCopy, equals(original));
      expect(identicalCopy.hashCode, equals(original.hashCode));
    });
  });
}
