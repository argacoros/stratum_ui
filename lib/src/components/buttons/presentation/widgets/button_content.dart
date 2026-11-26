import 'package:flutter/material.dart';

/// Widget interno que renderiza el contenido de `StratumButton`.
///
/// Gestiona la disposición de íconos opcionales, la etiqueta de texto y el
/// indicador de carga, manteniendo a `StratumButton` enfocado en la interacción
/// y la resolución de estilos.
class ButtonContent extends StatelessWidget {
  /// Crea el widget de diseño del contenido del botón.
  const ButtonContent({
    super.key,
    required this.label,
    required this.foregroundColor,
    required this.iconSize,
    required this.iconSpacing,
    required this.isLoading,
    this.leadingIcon,
    this.trailingIcon,
  });

  /// Texto mostrado dentro del botón.
  final String label;

  /// Color resuelto para la etiqueta, los íconos y el indicador de carga.
  final Color foregroundColor;

  /// Tamaño en píxeles lógicos aplicado a los íconos y al indicador de carga.
  final double iconSize;

  /// Separación horizontal entre los íconos y [label].
  final double iconSpacing;

  /// Indica si se debe mostrar un indicador de carga en lugar del contenido.
  final bool isLoading;

  /// Widget opcional mostrado antes de [label].
  final Widget? leadingIcon;

  /// Widget opcional mostrado después de [label].
  final Widget? trailingIcon;

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return SizedBox(
        width: iconSize,
        height: iconSize,
        child: CircularProgressIndicator(
          strokeWidth: 2,
          valueColor: AlwaysStoppedAnimation<Color>(foregroundColor),
        ),
      );
    }

    return IconTheme.merge(
      data: IconThemeData(
        color: foregroundColor,
        size: iconSize,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (leadingIcon != null) ...[
            leadingIcon!,
            SizedBox(width: iconSpacing),
          ],
          Flexible(
            child: Text(
              label,
              maxLines: 1,
              softWrap: false,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          if (trailingIcon != null) ...[
            SizedBox(width: iconSpacing),
            trailingIcon!,
          ],
        ],
      ),
    );
  }
}
