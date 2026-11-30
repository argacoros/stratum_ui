import 'package:flutter/material.dart';

import '../../../core/theme/stratum_theme_data.dart';
import '../domain/stratum_button_style.dart';
import 'base_button_style_strategy.dart';

/// Estrategia de estilo para botones ghost de solo texto y bajo énfasis.
final class GhostButtonStrategy extends BaseButtonStyleStrategy {
  /// Crea una estrategia de estilo para botones ghost.
  const GhostButtonStrategy();

  @override
  StratumButtonStyle resolveSurfaceStyle(StratumThemeData theme) {
    final colors = theme.colors;
    return StratumButtonStyle(
      backgroundColor: Colors.transparent,
      foregroundColor: colors.primary,
      disabledBackgroundColor: Colors.transparent,
      disabledForegroundColor: colors.disabledForeground,
      elevation: 0,
    );
  }
}
