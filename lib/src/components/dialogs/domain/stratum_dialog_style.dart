import 'package:flutter/material.dart';

/// Sobrescrituras visuales inmutables para `StratumDialog`.
///
/// Todas las propiedades son opcionales. Las propiedades omitidas (`null`)
/// heredan el valor resuelto por la estrategia del diálogo y el
/// `StratumThemeData` activo, permitiendo personalización puntual mediante
/// [merge].
@immutable
class StratumDialogStyle {
  /// Crea una configuración de estilo para un diálogo.
  const StratumDialogStyle({
    this.backgroundColor,
    this.barrierColor,
    this.borderColor,
    this.borderWidth,
    this.borderRadius,
    this.elevation,
    this.padding,
    this.insetPadding,
    this.maxWidth,
    this.contentSpacing,
    this.actionsSpacing,
    this.titleStyle,
    this.descriptionStyle,
    this.iconColor,
    this.iconBackgroundColor,
    this.iconSize,
    this.closeIconColor,
    this.showCloseButton,
    this.textAlign,
    this.actionsAlignment,
    this.expandActions,
  });

  /// Color de fondo de la superficie del diálogo.
  final Color? backgroundColor;

  /// Color del fondo semitransparente detrás del diálogo.
  final Color? barrierColor;

  /// Color del borde exterior del diálogo.
  final Color? borderColor;

  /// Grosor del borde exterior en píxeles lógicos.
  final double? borderWidth;

  /// Radio de las esquinas de la superficie del diálogo.
  final BorderRadiusGeometry? borderRadius;

  /// Elevación de sombra del diálogo.
  final double? elevation;

  /// Relleno interno alrededor del contenido del diálogo.
  final EdgeInsetsGeometry? padding;

  /// Margen externo mínimo entre el diálogo y los bordes de la pantalla.
  final EdgeInsets? insetPadding;

  /// Ancho máximo permitido para el contenedor del diálogo.
  final double? maxWidth;

  /// Separación vertical entre encabezado, cuerpo y barra de acciones.
  final double? contentSpacing;

  /// Separación horizontal entre botones de acción.
  final double? actionsSpacing;

  /// Estilo de texto aplicado al título del diálogo.
  final TextStyle? titleStyle;

  /// Estilo de texto aplicado a la descripción del diálogo.
  final TextStyle? descriptionStyle;

  /// Color del ícono principal del diálogo.
  final Color? iconColor;

  /// Color de fondo circular detrás del ícono principal.
  final Color? iconBackgroundColor;

  /// Tamaño del ícono principal.
  final double? iconSize;

  /// Color del ícono del botón de cierre (`X`).
  final Color? closeIconColor;

  /// Indica si se muestra el botón de cierre en la esquina superior.
  final bool? showCloseButton;

  /// Alineación de texto para título y descripción.
  final TextAlign? textAlign;

  /// Alineación horizontal de la fila de acciones.
  final MainAxisAlignment? actionsAlignment;

  /// Indica si las acciones se expanden para repartirse todo el ancho.
  final bool? expandActions;

  /// Devuelve una copia de este estilo reemplazando las propiedades indicadas.
  StratumDialogStyle copyWith({
    Color? backgroundColor,
    Color? barrierColor,
    Color? borderColor,
    double? borderWidth,
    BorderRadiusGeometry? borderRadius,
    double? elevation,
    EdgeInsetsGeometry? padding,
    EdgeInsets? insetPadding,
    double? maxWidth,
    double? contentSpacing,
    double? actionsSpacing,
    TextStyle? titleStyle,
    TextStyle? descriptionStyle,
    Color? iconColor,
    Color? iconBackgroundColor,
    double? iconSize,
    Color? closeIconColor,
    bool? showCloseButton,
    TextAlign? textAlign,
    MainAxisAlignment? actionsAlignment,
    bool? expandActions,
  }) {
    return StratumDialogStyle(
      backgroundColor: backgroundColor ?? this.backgroundColor,
      barrierColor: barrierColor ?? this.barrierColor,
      borderColor: borderColor ?? this.borderColor,
      borderWidth: borderWidth ?? this.borderWidth,
      borderRadius: borderRadius ?? this.borderRadius,
      elevation: elevation ?? this.elevation,
      padding: padding ?? this.padding,
      insetPadding: insetPadding ?? this.insetPadding,
      maxWidth: maxWidth ?? this.maxWidth,
      contentSpacing: contentSpacing ?? this.contentSpacing,
      actionsSpacing: actionsSpacing ?? this.actionsSpacing,
      titleStyle: titleStyle ?? this.titleStyle,
      descriptionStyle: descriptionStyle ?? this.descriptionStyle,
      iconColor: iconColor ?? this.iconColor,
      iconBackgroundColor: iconBackgroundColor ?? this.iconBackgroundColor,
      iconSize: iconSize ?? this.iconSize,
      closeIconColor: closeIconColor ?? this.closeIconColor,
      showCloseButton: showCloseButton ?? this.showCloseButton,
      textAlign: textAlign ?? this.textAlign,
      actionsAlignment: actionsAlignment ?? this.actionsAlignment,
      expandActions: expandActions ?? this.expandActions,
    );
  }

  /// Combina [other] sobre este estilo, priorizando los valores no nulos de
  /// [other].
  StratumDialogStyle merge(StratumDialogStyle? other) {
    if (other == null) return this;
    return StratumDialogStyle(
      backgroundColor: other.backgroundColor ?? backgroundColor,
      barrierColor: other.barrierColor ?? barrierColor,
      borderColor: other.borderColor ?? borderColor,
      borderWidth: other.borderWidth ?? borderWidth,
      borderRadius: other.borderRadius ?? borderRadius,
      elevation: other.elevation ?? elevation,
      padding: other.padding ?? padding,
      insetPadding: other.insetPadding ?? insetPadding,
      maxWidth: other.maxWidth ?? maxWidth,
      contentSpacing: other.contentSpacing ?? contentSpacing,
      actionsSpacing: other.actionsSpacing ?? actionsSpacing,
      titleStyle: titleStyle != null && other.titleStyle != null
          ? titleStyle!.merge(other.titleStyle)
          : other.titleStyle ?? titleStyle,
      descriptionStyle: descriptionStyle != null && other.descriptionStyle != null
          ? descriptionStyle!.merge(other.descriptionStyle)
          : other.descriptionStyle ?? descriptionStyle,
      iconColor: other.iconColor ?? iconColor,
      iconBackgroundColor: other.iconBackgroundColor ?? iconBackgroundColor,
      iconSize: other.iconSize ?? iconSize,
      closeIconColor: other.closeIconColor ?? closeIconColor,
      showCloseButton: other.showCloseButton ?? showCloseButton,
      textAlign: other.textAlign ?? textAlign,
      actionsAlignment: other.actionsAlignment ?? actionsAlignment,
      expandActions: other.expandActions ?? expandActions,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is StratumDialogStyle &&
        other.backgroundColor == backgroundColor &&
        other.barrierColor == barrierColor &&
        other.borderColor == borderColor &&
        other.borderWidth == borderWidth &&
        other.borderRadius == borderRadius &&
        other.elevation == elevation &&
        other.padding == padding &&
        other.insetPadding == insetPadding &&
        other.maxWidth == maxWidth &&
        other.contentSpacing == contentSpacing &&
        other.actionsSpacing == actionsSpacing &&
        other.titleStyle == titleStyle &&
        other.descriptionStyle == descriptionStyle &&
        other.iconColor == iconColor &&
        other.iconBackgroundColor == iconBackgroundColor &&
        other.iconSize == iconSize &&
        other.closeIconColor == closeIconColor &&
        other.showCloseButton == showCloseButton &&
        other.textAlign == textAlign &&
        other.actionsAlignment == actionsAlignment &&
        other.expandActions == expandActions;
  }

  @override
  int get hashCode => Object.hashAll([
        backgroundColor,
        barrierColor,
        borderColor,
        borderWidth,
        borderRadius,
        elevation,
        padding,
        insetPadding,
        maxWidth,
        contentSpacing,
        actionsSpacing,
        titleStyle,
        descriptionStyle,
        iconColor,
        iconBackgroundColor,
        iconSize,
        closeIconColor,
        showCloseButton,
        textAlign,
        actionsAlignment,
        expandActions,
      ]);
}