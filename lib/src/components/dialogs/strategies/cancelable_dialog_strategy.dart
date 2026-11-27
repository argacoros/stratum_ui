import 'package:flutter/rendering.dart';
import '../../../core/theme/stratum_theme_data.dart';
import '../domain/stratum_dialog_style.dart';
import 'base_dialog_style_strategy.dart';

/// Estrategia de estilo para diálogos cancelables.
///
/// Muestra el botón de cierre (`X`) en la cabecera, alinea el contenido al
/// inicio y coloca las acciones al final del contenedor.
final class CancelableDialogStrategy extends BaseDialogStyleStrategy {
  /// Crea una estrategia de estilo para diálogos cancelables.
  const CancelableDialogStrategy();

  @override
  StratumDialogStyle resolveVariantStyle(StratumThemeData theme) {
    return const StratumDialogStyle(
      showCloseButton: true,
      textAlign: TextAlign.start,
      actionsAlignment: MainAxisAlignment.end,
      expandActions: false,
    );
  }
}