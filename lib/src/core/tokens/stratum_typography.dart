import 'package:flutter/foundation.dart';
import 'package:flutter/painting.dart';

/// Tokens semánticos de tipografía usados por defecto en Stratum UI.
@immutable
class StratumTypography {
  /// Crea una escala semántica de tipografía.
  const StratumTypography({
    required this.labelSmall,
    required this.labelMedium,
    required this.labelLarge,
    required this.bodyMedium,
    required this.titleMedium,
    required this.titleLarge,
  });

  /// Crea la escala de tipografía por defecto.
  const StratumTypography.defaults()
      : labelSmall = const TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          height: 1.25,
          letterSpacing: 0.1,
        ),
        labelMedium = const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w600,
          height: 1.25,
          letterSpacing: 0.1,
        ),
        labelLarge = const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w600,
          height: 1.25,
          letterSpacing: 0.1,
        ),
        bodyMedium = const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w400,
          height: 1.45,
        ),
        titleMedium = const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w600,
          height: 1.3,
        ),
        titleLarge = const TextStyle(
          fontSize: 22,
          fontWeight: FontWeight.w700,
          height: 1.25,
        );

  /// Estilo de texto para etiquetas interactivas pequeñas.
  final TextStyle labelSmall;

  /// Estilo de texto para etiquetas interactivas medianas.
  final TextStyle labelMedium;

  /// Estilo de texto para etiquetas interactivas grandes.
  final TextStyle labelLarge;

  /// Estilo de texto para párrafos y valores de entrada.
  final TextStyle bodyMedium;

  /// Estilo de texto para títulos medianos, como encabezados de diálogos.
  final TextStyle titleMedium;

  /// Estilo de texto para encabezados destacados.
  final TextStyle titleLarge;

  /// Devuelve una copia de esta escala reemplazando los campos indicados.
  StratumTypography copyWith({
    TextStyle? labelSmall,
    TextStyle? labelMedium,
    TextStyle? labelLarge,
    TextStyle? bodyMedium,
    TextStyle? titleMedium,
    TextStyle? titleLarge,
  }) {
    return StratumTypography(
      labelSmall: labelSmall ?? this.labelSmall,
      labelMedium: labelMedium ?? this.labelMedium,
      labelLarge: labelLarge ?? this.labelLarge,
      bodyMedium: bodyMedium ?? this.bodyMedium,
      titleMedium: titleMedium ?? this.titleMedium,
      titleLarge: titleLarge ?? this.titleLarge,
    );
  }

  /// Interpola linealmente entre dos escalas [StratumTypography].
  static StratumTypography lerp(
    StratumTypography a,
    StratumTypography b,
    double t,
  ) {
    return StratumTypography(
      labelSmall:
          TextStyle.lerp(a.labelSmall, b.labelSmall, t) ?? b.labelSmall,
      labelMedium:
          TextStyle.lerp(a.labelMedium, b.labelMedium, t) ?? b.labelMedium,
      labelLarge:
          TextStyle.lerp(a.labelLarge, b.labelLarge, t) ?? b.labelLarge,
      bodyMedium:
          TextStyle.lerp(a.bodyMedium, b.bodyMedium, t) ?? b.bodyMedium,
      titleMedium:
          TextStyle.lerp(a.titleMedium, b.titleMedium, t) ?? b.titleMedium,
      titleLarge:
          TextStyle.lerp(a.titleLarge, b.titleLarge, t) ?? b.titleLarge,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is StratumTypography &&
        other.labelSmall == labelSmall &&
        other.labelMedium == labelMedium &&
        other.labelLarge == labelLarge &&
        other.bodyMedium == bodyMedium &&
        other.titleMedium == titleMedium &&
        other.titleLarge == titleLarge;
  }

  @override
  int get hashCode => Object.hash(
        labelSmall,
        labelMedium,
        labelLarge,
        bodyMedium,
        titleMedium,
        titleLarge,
      );
}
