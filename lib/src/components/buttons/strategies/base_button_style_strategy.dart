import 'package:flutter/foundation.dart';
import 'package:flutter/painting.dart';

import '../../../core/contracts/stratum_size.dart';
import '../../../core/theme/stratum_theme_data.dart';
import '../../../core/tokens/stratum_spacing.dart';
import '../domain/button_style_context.dart';
import '../domain/button_style_strategy.dart';
import '../domain/stratum_button_style.dart';

/// Clase base con patrón Template Method para implementaciones de
/// [ButtonStyleStrategy].
///
/// Calcula las métricas de diseño dependientes del tamaño (padding, altura
/// mínima, tipografía y tamaño de íconos) y las combina con el estilo de
/// superficie provisto por las subclases en [resolveSurfaceStyle].
abstract base class BaseButtonStyleStrategy implements ButtonStyleStrategy {
  /// Crea una estrategia base de estilo para botones.
  const BaseButtonStyleStrategy();

  @override
  StratumButtonStyle resolve(ButtonStyleContext input) {
    final sizeStyle = _resolveSizeMetrics(input.theme, input.size);
    final surfaceStyle = resolveSurfaceStyle(input.theme);
    return sizeStyle.merge(surfaceStyle);
  }

  /// Resuelve colores, borde y elevación específicos de la variante a partir de
  /// [theme].
  @protected
  StratumButtonStyle resolveSurfaceStyle(StratumThemeData theme);

  StratumButtonStyle _resolveSizeMetrics(
    StratumThemeData theme,
    StratumSize size,
  ) {
    final borderRadius = BorderRadius.circular(theme.defaultBorderRadius);
    return switch (size) {
      StratumSize.sm => StratumButtonStyle(
          padding: const EdgeInsets.symmetric(
            horizontal: StratumSpacing.md,
            vertical: StratumSpacing.sm,
          ),
          textStyle: theme.typography.labelSmall,
          minHeight: 36,
          iconSize: 16,
          iconSpacing: StratumSpacing.xs + 2,
          borderRadius: borderRadius,
        ),
      StratumSize.md => StratumButtonStyle(
          padding: const EdgeInsets.symmetric(
            horizontal: StratumSpacing.lg,
            vertical: StratumSpacing.md,
          ),
          textStyle: theme.typography.labelMedium,
          minHeight: 44,
          iconSize: 18,
          iconSpacing: StratumSpacing.sm,
          borderRadius: borderRadius,
        ),
      StratumSize.lg => StratumButtonStyle(
          padding: const EdgeInsets.symmetric(
            horizontal: StratumSpacing.xl,
            vertical: StratumSpacing.lg - 2,
          ),
          textStyle: theme.typography.labelLarge,
          minHeight: 52,
          iconSize: 20,
          iconSpacing: StratumSpacing.sm + 2,
          borderRadius: borderRadius,
        ),
    };
  }
}
