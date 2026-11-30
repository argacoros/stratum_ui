import 'package:flutter/foundation.dart';
import 'package:flutter/painting.dart';

import '../../../core/contracts/stratum_size.dart';
import '../../../core/contracts/stratum_status.dart';
import '../../../core/theme/stratum_theme_data.dart';
import '../../../core/tokens/stratum_spacing.dart';
import '../domain/stratum_text_field_style.dart';
import '../domain/text_field_style_context.dart';
import '../domain/text_field_style_strategy.dart';

/// Clase base con patrón Template Method para implementaciones de
/// [TextFieldStyleStrategy].
///
/// Calcula las métricas dependientes del tamaño y los colores semánticos de
/// [StratumStatus], y los combina con el estilo de superficie provisto por las
/// subclases en [resolveVariantStyle].
abstract base class BaseTextFieldStyleStrategy
    implements TextFieldStyleStrategy {
  /// Crea una estrategia base de estilo para campos de texto.
  const BaseTextFieldStyleStrategy();

  @override
  StratumTextFieldStyle resolve(TextFieldStyleContext input) {
    final baseStyle = _resolveBaseStyle(
      input.theme,
      input.size,
      input.status,
    );
    final variantStyle = resolveVariantStyle(input.theme, input.status);
    return baseStyle.merge(variantStyle);
  }

  /// Resuelve superficie, radio y detalles propios de la variante.
  @protected
  StratumTextFieldStyle resolveVariantStyle(
    StratumThemeData theme,
    StratumStatus status,
  );

  StratumTextFieldStyle _resolveBaseStyle(
    StratumThemeData theme,
    StratumSize size,
    StratumStatus status,
  ) {
    final colors = theme.colors;
    final accentColor = _resolveStatusColor(theme, status);
    final isSemanticStatus = status != StratumStatus.neutral;

    final sizeMetrics = _resolveSizeMetrics(theme, size);

    final paletteStyle = StratumTextFieldStyle(
      fillColor: colors.surface,
      disabledFillColor: colors.disabledBackground,
      borderColor: isSemanticStatus ? accentColor : colors.outline,
      focusedBorderColor: accentColor,
      errorBorderColor: colors.destructive,
      disabledBorderColor: colors.outline.withValues(alpha: 0.5),
      borderWidth: 1,
      focusedBorderWidth: 1.5,
      borderRadius: BorderRadius.circular(theme.defaultBorderRadius),
      textStyle: theme.typography.bodyMedium.copyWith(
        color: colors.onSurface,
      ),
      hintStyle: theme.typography.bodyMedium.copyWith(
        color: colors.onSurface.withValues(alpha: 0.5),
      ),
      labelStyle: theme.typography.labelMedium.copyWith(
        color: colors.onSurface,
      ),
      helperStyle: theme.typography.labelSmall.copyWith(
        fontWeight: FontWeight.w400,
        color: isSemanticStatus
            ? accentColor
            : colors.onSurface.withValues(alpha: 0.65),
      ),
      errorStyle: theme.typography.labelSmall.copyWith(
        fontWeight: FontWeight.w500,
        color: colors.destructive,
      ),
      iconColor: isSemanticStatus
          ? accentColor
          : colors.onSurface.withValues(alpha: 0.6),
      cursorColor: accentColor,
    );

    return paletteStyle.merge(sizeMetrics);
  }

  StratumTextFieldStyle _resolveSizeMetrics(
    StratumThemeData theme,
    StratumSize size,
  ) {
    return switch (size) {
      StratumSize.sm => StratumTextFieldStyle(
          contentPadding: const EdgeInsets.symmetric(
            horizontal: StratumSpacing.md,
            vertical: StratumSpacing.sm + 2,
          ),
          textStyle: theme.typography.bodyMedium.copyWith(fontSize: 13),
          hintStyle: theme.typography.bodyMedium.copyWith(fontSize: 13),
          labelStyle: theme.typography.labelSmall,
          iconSize: 18,
        ),
      StratumSize.md => StratumTextFieldStyle(
          contentPadding: const EdgeInsets.symmetric(
            horizontal: StratumSpacing.lg - 2,
            vertical: StratumSpacing.md,
          ),
          textStyle: theme.typography.bodyMedium,
          hintStyle: theme.typography.bodyMedium,
          labelStyle: theme.typography.labelMedium,
          iconSize: 20,
        ),
      StratumSize.lg => StratumTextFieldStyle(
          contentPadding: const EdgeInsets.symmetric(
            horizontal: StratumSpacing.lg,
            vertical: StratumSpacing.lg - 2,
          ),
          textStyle: theme.typography.bodyMedium.copyWith(fontSize: 16),
          hintStyle: theme.typography.bodyMedium.copyWith(fontSize: 16),
          labelStyle: theme.typography.labelLarge,
          iconSize: 22,
        ),
    };
  }

  Color _resolveStatusColor(StratumThemeData theme, StratumStatus status) {
    final colors = theme.colors;
    return switch (status) {
      StratumStatus.neutral => colors.primary,
      StratumStatus.success => colors.success,
      StratumStatus.warning => colors.warning,
      StratumStatus.error => colors.destructive,
    };
  }
}
