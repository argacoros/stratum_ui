import 'dart:ui' show lerpDouble;

import 'package:flutter/material.dart';

import '../tokens/stratum_colors.dart';
import '../tokens/stratum_radius.dart';
import '../tokens/stratum_typography.dart';

/// Extensión de tema global opcional con los tokens visuales de Stratum UI.
///
/// Registra una instancia en [ThemeData.extensions] para personalizar colores,
/// tipografía y radio de borde de forma global. Cuando se omite, los
/// componentes usan automáticamente [StratumThemeData.light] o
/// [StratumThemeData.dark] según el brillo activo.
@immutable
class StratumThemeData extends ThemeExtension<StratumThemeData> {
  /// Crea una configuración de tema para Stratum UI.
  const StratumThemeData({
    required this.colors,
    required this.typography,
    this.defaultBorderRadius = StratumRadius.md,
  });

  /// Crea la configuración de tema claro por defecto.
  const StratumThemeData.light({
    this.colors = const StratumColors.light(),
    this.typography = const StratumTypography.defaults(),
    this.defaultBorderRadius = StratumRadius.md,
  });

  /// Crea la configuración de tema oscuro por defecto.
  const StratumThemeData.dark({
    this.colors = const StratumColors.dark(),
    this.typography = const StratumTypography.defaults(),
    this.defaultBorderRadius = StratumRadius.md,
  });

  /// Paleta semántica de colores para los componentes de Stratum UI.
  final StratumColors colors;

  /// Escala tipográfica para los componentes de Stratum UI.
  final StratumTypography typography;

  /// Radio de esquina por defecto aplicado a superficies rectangulares.
  final double defaultBorderRadius;

  @override
  StratumThemeData copyWith({
    StratumColors? colors,
    StratumTypography? typography,
    double? defaultBorderRadius,
  }) {
    return StratumThemeData(
      colors: colors ?? this.colors,
      typography: typography ?? this.typography,
      defaultBorderRadius: defaultBorderRadius ?? this.defaultBorderRadius,
    );
  }

  @override
  StratumThemeData lerp(
    covariant ThemeExtension<StratumThemeData>? other,
    double t,
  ) {
    if (other is! StratumThemeData) return this;
    return StratumThemeData(
      colors: StratumColors.lerp(colors, other.colors, t),
      typography: StratumTypography.lerp(typography, other.typography, t),
      defaultBorderRadius:
          lerpDouble(defaultBorderRadius, other.defaultBorderRadius, t) ??
              other.defaultBorderRadius,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is StratumThemeData &&
        other.colors == colors &&
        other.typography == typography &&
        other.defaultBorderRadius == defaultBorderRadius;
  }

  @override
  int get hashCode => Object.hash(colors, typography, defaultBorderRadius);
}
