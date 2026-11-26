import 'package:flutter/material.dart';

/// Tokens semánticos de color usados por defecto en los componentes de Stratum UI.
///
/// Proporciona una instancia personalizada de [StratumColors] dentro de
/// `StratumThemeData` para sobrescribir la paleta global, o usa los valores por
/// defecto sin configuración adicional.
@immutable
class StratumColors {
  /// Crea una paleta semántica de colores.
  const StratumColors({
    required this.primary,
    required this.onPrimary,
    required this.secondary,
    required this.onSecondary,
    required this.surface,
    required this.onSurface,
    required this.outline,
    required this.destructive,
    required this.onDestructive,
    required this.disabledBackground,
    required this.disabledForeground,
    required this.success,
    required this.warning,
  });

  /// Crea la paleta de colores clara por defecto.
  const StratumColors.light()
      : primary = const Color(0xFF2563EB),
        onPrimary = const Color(0xFFFFFFFF),
        secondary = const Color(0xFFF1F5F9),
        onSecondary = const Color(0xFF0F172A),
        surface = const Color(0xFFFFFFFF),
        onSurface = const Color(0xFF0F172A),
        outline = const Color(0xFFCBD5E1),
        destructive = const Color(0xFFDC2626),
        onDestructive = const Color(0xFFFFFFFF),
        disabledBackground = const Color(0xFFE2E8F0),
        disabledForeground = const Color(0xFF94A3B8),
        success = const Color(0xFF16A34A),
        warning = const Color(0xFFD97706);

  /// Crea la paleta de colores oscura por defecto.
  const StratumColors.dark()
      : primary = const Color(0xFF3B82F6),
        onPrimary = const Color(0xFFFFFFFF),
        secondary = const Color(0xFF1E293B),
        onSecondary = const Color(0xFFF8FAFC),
        surface = const Color(0xFF0F172A),
        onSurface = const Color(0xFFF8FAFC),
        outline = const Color(0xFF334155),
        destructive = const Color(0xFFEF4444),
        onDestructive = const Color(0xFFFFFFFF),
        disabledBackground = const Color(0xFF1E293B),
        disabledForeground = const Color(0xFF64748B),
        success = const Color(0xFF22C55E),
        warning = const Color(0xFFF59E0B);

  /// Color principal de acento de la marca.
  final Color primary;

  /// Color de contenido mostrado sobre [primary].
  final Color onPrimary;

  /// Color de fondo para contenedores secundarios.
  final Color secondary;

  /// Color de contenido mostrado sobre [secondary].
  final Color onSecondary;

  /// Color de fondo base para superficies.
  final Color surface;

  /// Color de contenido mostrado sobre [surface].
  final Color onSurface;

  /// Color por defecto para bordes y divisores.
  final Color outline;

  /// Color para acciones destructivas o estados de error.
  final Color destructive;

  /// Color de contenido mostrado sobre [destructive].
  final Color onDestructive;

  /// Color de fondo para superficies interactivas deshabilitadas.
  final Color disabledBackground;

  /// Color de etiquetas e íconos en estado deshabilitado.
  final Color disabledForeground;

  /// Color para estados de éxito.
  final Color success;

  /// Color para estados de advertencia.
  final Color warning;

  /// Devuelve una copia de esta paleta reemplazando los campos indicados.
  StratumColors copyWith({
    Color? primary,
    Color? onPrimary,
    Color? secondary,
    Color? onSecondary,
    Color? surface,
    Color? onSurface,
    Color? outline,
    Color? destructive,
    Color? onDestructive,
    Color? disabledBackground,
    Color? disabledForeground,
    Color? success,
    Color? warning,
  }) {
    return StratumColors(
      primary: primary ?? this.primary,
      onPrimary: onPrimary ?? this.onPrimary,
      secondary: secondary ?? this.secondary,
      onSecondary: onSecondary ?? this.onSecondary,
      surface: surface ?? this.surface,
      onSurface: onSurface ?? this.onSurface,
      outline: outline ?? this.outline,
      destructive: destructive ?? this.destructive,
      onDestructive: onDestructive ?? this.onDestructive,
      disabledBackground: disabledBackground ?? this.disabledBackground,
      disabledForeground: disabledForeground ?? this.disabledForeground,
      success: success ?? this.success,
      warning: warning ?? this.warning,
    );
  }

  /// Interpola linealmente entre dos paletas [StratumColors].
  static StratumColors lerp(StratumColors a, StratumColors b, double t) {
    return StratumColors(
      primary: Color.lerp(a.primary, b.primary, t) ?? b.primary,
      onPrimary: Color.lerp(a.onPrimary, b.onPrimary, t) ?? b.onPrimary,
      secondary: Color.lerp(a.secondary, b.secondary, t) ?? b.secondary,
      onSecondary: Color.lerp(a.onSecondary, b.onSecondary, t) ?? b.onSecondary,
      surface: Color.lerp(a.surface, b.surface, t) ?? b.surface,
      onSurface: Color.lerp(a.onSurface, b.onSurface, t) ?? b.onSurface,
      outline: Color.lerp(a.outline, b.outline, t) ?? b.outline,
      destructive: Color.lerp(a.destructive, b.destructive, t) ?? b.destructive,
      onDestructive:
          Color.lerp(a.onDestructive, b.onDestructive, t) ?? b.onDestructive,
      disabledBackground:
          Color.lerp(a.disabledBackground, b.disabledBackground, t) ??
              b.disabledBackground,
      disabledForeground:
          Color.lerp(a.disabledForeground, b.disabledForeground, t) ??
              b.disabledForeground,
      success: Color.lerp(a.success, b.success, t) ?? b.success,
      warning: Color.lerp(a.warning, b.warning, t) ?? b.warning,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is StratumColors &&
        other.primary == primary &&
        other.onPrimary == onPrimary &&
        other.secondary == secondary &&
        other.onSecondary == onSecondary &&
        other.surface == surface &&
        other.onSurface == onSurface &&
        other.outline == outline &&
        other.destructive == destructive &&
        other.onDestructive == onDestructive &&
        other.disabledBackground == disabledBackground &&
        other.disabledForeground == disabledForeground &&
        other.success == success &&
        other.warning == warning;
  }

  @override
  int get hashCode => Object.hash(
        primary,
        onPrimary,
        secondary,
        onSecondary,
        surface,
        onSurface,
        outline,
        destructive,
        onDestructive,
        disabledBackground,
        disabledForeground,
        success,
        warning,
      );
}
