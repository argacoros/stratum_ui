import 'package:flutter/material.dart';

import '../../../core/theme/stratum_theme_data.dart';
import '../domain/stratum_button_style.dart';
import 'base_button_style_strategy.dart';

/// Estrategia de estilo para botones con borde de énfasis medio.
final class OutlineButtonStrategy extends BaseButtonStyleStrategy {
  /// Crea una estrategia de estilo para botones con borde.
  const OutlineButtonStrategy();

  @override
  StratumButtonStyle resolveSurfaceStyle(StratumThemeData theme) {
    final colors = theme.colors;
    return StratumButtonStyle(
      backgroundColor: Colors.transparent,
      foregroundColor: colors.onSurface,
      disabledBackgroundColor: Colors.transparent,
      disabledForegroundColor: colors.disabledForeground,
      borderColor: colors.outline,
      borderWidth: 1.5,
      elevation: 0,
    );
  }
}
