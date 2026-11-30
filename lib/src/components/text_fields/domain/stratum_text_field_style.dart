import 'package:flutter/foundation.dart';
import 'package:flutter/painting.dart';

/// Sobrescrituras visuales inmutables para `StratumTextField`.
///
/// Todas las propiedades son opcionales. Las propiedades omitidas (`null`)
/// heredan el valor resuelto por la estrategia del campo y el
/// `StratumThemeData` activo, permitiendo personalización puntual mediante
/// [merge].
@immutable
class StratumTextFieldStyle {
  /// Crea una configuración de estilo para un campo de texto.
  const StratumTextFieldStyle({
    this.fillColor,
    this.disabledFillColor,
    this.borderColor,
    this.focusedBorderColor,
    this.errorBorderColor,
    this.disabledBorderColor,
    this.borderWidth,
    this.focusedBorderWidth,
    this.borderRadius,
    this.contentPadding,
    this.textStyle,
    this.hintStyle,
    this.labelStyle,
    this.helperStyle,
    this.errorStyle,
    this.iconColor,
    this.iconSize,
    this.cursorColor,
  });

  /// Color de fondo de la superficie del campo cuando está habilitado.
  final Color? fillColor;

  /// Color de fondo cuando el campo está deshabilitado.
  final Color? disabledFillColor;

  /// Color del borde en estado normal.
  final Color? borderColor;

  /// Color del borde cuando el campo tiene foco.
  final Color? focusedBorderColor;

  /// Color del borde en estado de error o validación fallida.
  final Color? errorBorderColor;

  /// Color del borde cuando el campo está deshabilitado.
  final Color? disabledBorderColor;

  /// Grosor del borde en reposo.
  final double? borderWidth;

  /// Grosor del borde cuando el campo tiene foco.
  final double? focusedBorderWidth;

  /// Radio de las esquinas del contorno del campo.
  final BorderRadius? borderRadius;

  /// Relleno interno del área editable del campo.
  final EdgeInsetsGeometry? contentPadding;

  /// Estilo de texto para el valor ingresado por el usuario.
  final TextStyle? textStyle;

  /// Estilo de texto para el placeholder (`hintText`).
  final TextStyle? hintStyle;

  /// Estilo de texto para la etiqueta superior (`label`).
  final TextStyle? labelStyle;

  /// Estilo de texto para el mensaje de ayuda inferior (`helperText`).
  final TextStyle? helperStyle;

  /// Estilo de texto para el mensaje de error (`errorText` / `validator`).
  final TextStyle? errorStyle;

  /// Color por defecto para íconos de prefijo y sufijo.
  final Color? iconColor;

  /// Tamaño por defecto para íconos de prefijo y sufijo.
  final double? iconSize;

  /// Color del cursor de escritura.
  final Color? cursorColor;

  /// Devuelve una copia de este estilo reemplazando las propiedades indicadas.
  StratumTextFieldStyle copyWith({
    Color? fillColor,
    Color? disabledFillColor,
    Color? borderColor,
    Color? focusedBorderColor,
    Color? errorBorderColor,
    Color? disabledBorderColor,
    double? borderWidth,
    double? focusedBorderWidth,
    BorderRadius? borderRadius,
    EdgeInsetsGeometry? contentPadding,
    TextStyle? textStyle,
    TextStyle? hintStyle,
    TextStyle? labelStyle,
    TextStyle? helperStyle,
    TextStyle? errorStyle,
    Color? iconColor,
    double? iconSize,
    Color? cursorColor,
  }) {
    return StratumTextFieldStyle(
      fillColor: fillColor ?? this.fillColor,
      disabledFillColor: disabledFillColor ?? this.disabledFillColor,
      borderColor: borderColor ?? this.borderColor,
      focusedBorderColor: focusedBorderColor ?? this.focusedBorderColor,
      errorBorderColor: errorBorderColor ?? this.errorBorderColor,
      disabledBorderColor: disabledBorderColor ?? this.disabledBorderColor,
      borderWidth: borderWidth ?? this.borderWidth,
      focusedBorderWidth: focusedBorderWidth ?? this.focusedBorderWidth,
      borderRadius: borderRadius ?? this.borderRadius,
      contentPadding: contentPadding ?? this.contentPadding,
      textStyle: textStyle ?? this.textStyle,
      hintStyle: hintStyle ?? this.hintStyle,
      labelStyle: labelStyle ?? this.labelStyle,
      helperStyle: helperStyle ?? this.helperStyle,
      errorStyle: errorStyle ?? this.errorStyle,
      iconColor: iconColor ?? this.iconColor,
      iconSize: iconSize ?? this.iconSize,
      cursorColor: cursorColor ?? this.cursorColor,
    );
  }

  /// Combina [other] sobre este estilo, priorizando los valores no nulos de
  /// [other].
  StratumTextFieldStyle merge(StratumTextFieldStyle? other) {
    if (other == null) return this;
    return StratumTextFieldStyle(
      fillColor: other.fillColor ?? fillColor,
      disabledFillColor: other.disabledFillColor ?? disabledFillColor,
      borderColor: other.borderColor ?? borderColor,
      focusedBorderColor: other.focusedBorderColor ?? focusedBorderColor,
      errorBorderColor: other.errorBorderColor ?? errorBorderColor,
      disabledBorderColor: other.disabledBorderColor ?? disabledBorderColor,
      borderWidth: other.borderWidth ?? borderWidth,
      focusedBorderWidth: other.focusedBorderWidth ?? focusedBorderWidth,
      borderRadius: other.borderRadius ?? borderRadius,
      contentPadding: other.contentPadding ?? contentPadding,
      textStyle: _mergeTextStyle(textStyle, other.textStyle),
      hintStyle: _mergeTextStyle(hintStyle, other.hintStyle),
      labelStyle: _mergeTextStyle(labelStyle, other.labelStyle),
      helperStyle: _mergeTextStyle(helperStyle, other.helperStyle),
      errorStyle: _mergeTextStyle(errorStyle, other.errorStyle),
      iconColor: other.iconColor ?? iconColor,
      iconSize: other.iconSize ?? iconSize,
      cursorColor: other.cursorColor ?? cursorColor,
    );
  }

  static TextStyle? _mergeTextStyle(TextStyle? base, TextStyle? override) {
    if (base != null && override != null) return base.merge(override);
    return override ?? base;
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is StratumTextFieldStyle &&
        other.fillColor == fillColor &&
        other.disabledFillColor == disabledFillColor &&
        other.borderColor == borderColor &&
        other.focusedBorderColor == focusedBorderColor &&
        other.errorBorderColor == errorBorderColor &&
        other.disabledBorderColor == disabledBorderColor &&
        other.borderWidth == borderWidth &&
        other.focusedBorderWidth == focusedBorderWidth &&
        other.borderRadius == borderRadius &&
        other.contentPadding == contentPadding &&
        other.textStyle == textStyle &&
        other.hintStyle == hintStyle &&
        other.labelStyle == labelStyle &&
        other.helperStyle == helperStyle &&
        other.errorStyle == errorStyle &&
        other.iconColor == iconColor &&
        other.iconSize == iconSize &&
        other.cursorColor == cursorColor;
  }

  @override
  int get hashCode => Object.hashAll([
        fillColor,
        disabledFillColor,
        borderColor,
        focusedBorderColor,
        errorBorderColor,
        disabledBorderColor,
        borderWidth,
        focusedBorderWidth,
        borderRadius,
        contentPadding,
        textStyle,
        hintStyle,
        labelStyle,
        helperStyle,
        errorStyle,
        iconColor,
        iconSize,
        cursorColor,
      ]);
}
