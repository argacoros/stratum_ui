import 'package:flutter/foundation.dart';
import 'package:flutter/painting.dart';

/// Sobrescrituras visuales inmutables para `StratumButton`.
///
/// Todas las propiedades son opcionales. Las propiedades omitidas (`null`)
/// heredan el valor resuelto por la estrategia del botón y el
/// `StratumThemeData` activo, permitiendo personalización puntual mediante
/// [merge].
@immutable
class StratumButtonStyle {
  /// Crea una configuración de estilo para un botón.
  const StratumButtonStyle({
    this.backgroundColor,
    this.foregroundColor,
    this.disabledBackgroundColor,
    this.disabledForegroundColor,
    this.borderColor,
    this.borderWidth,
    this.borderRadius,
    this.padding,
    this.textStyle,
    this.minHeight,
    this.iconSize,
    this.iconSpacing,
    this.elevation,
  });

  /// Color de fondo cuando el botón está habilitado.
  final Color? backgroundColor;

  /// Color de la etiqueta, íconos e indicador de carga cuando está habilitado.
  final Color? foregroundColor;

  /// Color de fondo cuando el botón está deshabilitado.
  final Color? disabledBackgroundColor;

  /// Color de la etiqueta e íconos cuando el botón está deshabilitado.
  final Color? disabledForegroundColor;

  /// Color del borde exterior, si aplica.
  final Color? borderColor;

  /// Grosor del borde exterior en píxeles lógicos.
  final double? borderWidth;

  /// Radio de las esquinas de la superficie del botón.
  final BorderRadiusGeometry? borderRadius;

  /// Relleno interno alrededor del contenido del botón.
  final EdgeInsetsGeometry? padding;

  /// Estilo de texto aplicado a la etiqueta del botón.
  ///
  /// Al combinarse con un estilo base mediante [merge], los campos individuales
  /// de [TextStyle] se fusionan en lugar de reemplazar todo el objeto.
  final TextStyle? textStyle;

  /// Altura mínima del botón en píxeles lógicos.
  final double? minHeight;

  /// Tamaño aplicado a los íconos laterales y al indicador de carga.
  final double? iconSize;

  /// Separación horizontal entre los íconos y la etiqueta del botón.
  final double? iconSpacing;

  /// Elevación de sombra cuando el botón está habilitado.
  final double? elevation;

  /// Devuelve una copia de este estilo reemplazando las propiedades indicadas.
  StratumButtonStyle copyWith({
    Color? backgroundColor,
    Color? foregroundColor,
    Color? disabledBackgroundColor,
    Color? disabledForegroundColor,
    Color? borderColor,
    double? borderWidth,
    BorderRadiusGeometry? borderRadius,
    EdgeInsetsGeometry? padding,
    TextStyle? textStyle,
    double? minHeight,
    double? iconSize,
    double? iconSpacing,
    double? elevation,
  }) {
    return StratumButtonStyle(
      backgroundColor: backgroundColor ?? this.backgroundColor,
      foregroundColor: foregroundColor ?? this.foregroundColor,
      disabledBackgroundColor:
          disabledBackgroundColor ?? this.disabledBackgroundColor,
      disabledForegroundColor:
          disabledForegroundColor ?? this.disabledForegroundColor,
      borderColor: borderColor ?? this.borderColor,
      borderWidth: borderWidth ?? this.borderWidth,
      borderRadius: borderRadius ?? this.borderRadius,
      padding: padding ?? this.padding,
      textStyle: textStyle ?? this.textStyle,
      minHeight: minHeight ?? this.minHeight,
      iconSize: iconSize ?? this.iconSize,
      iconSpacing: iconSpacing ?? this.iconSpacing,
      elevation: elevation ?? this.elevation,
    );
  }

  /// Combina [other] sobre este estilo, priorizando los valores no nulos de
  /// [other].
  ///
  /// Si [other] es `null`, devuelve `this` sin cambios.
  StratumButtonStyle merge(StratumButtonStyle? other) {
    if (other == null) return this;
    return StratumButtonStyle(
      backgroundColor: other.backgroundColor ?? backgroundColor,
      foregroundColor: other.foregroundColor ?? foregroundColor,
      disabledBackgroundColor:
          other.disabledBackgroundColor ?? disabledBackgroundColor,
      disabledForegroundColor:
          other.disabledForegroundColor ?? disabledForegroundColor,
      borderColor: other.borderColor ?? borderColor,
      borderWidth: other.borderWidth ?? borderWidth,
      borderRadius: other.borderRadius ?? borderRadius,
      padding: other.padding ?? padding,
      textStyle: textStyle != null && other.textStyle != null
          ? textStyle!.merge(other.textStyle)
          : other.textStyle ?? textStyle,
      minHeight: other.minHeight ?? minHeight,
      iconSize: other.iconSize ?? iconSize,
      iconSpacing: other.iconSpacing ?? iconSpacing,
      elevation: other.elevation ?? elevation,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is StratumButtonStyle &&
        other.backgroundColor == backgroundColor &&
        other.foregroundColor == foregroundColor &&
        other.disabledBackgroundColor == disabledBackgroundColor &&
        other.disabledForegroundColor == disabledForegroundColor &&
        other.borderColor == borderColor &&
        other.borderWidth == borderWidth &&
        other.borderRadius == borderRadius &&
        other.padding == padding &&
        other.textStyle == textStyle &&
        other.minHeight == minHeight &&
        other.iconSize == iconSize &&
        other.iconSpacing == iconSpacing &&
        other.elevation == elevation;
  }

  @override
  int get hashCode => Object.hash(
        backgroundColor,
        foregroundColor,
        disabledBackgroundColor,
        disabledForegroundColor,
        borderColor,
        borderWidth,
        borderRadius,
        padding,
        textStyle,
        minHeight,
        iconSize,
        iconSpacing,
        elevation,
      );
}
