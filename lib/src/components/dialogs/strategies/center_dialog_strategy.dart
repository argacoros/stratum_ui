import 'package:flutter/rendering.dart';
import '../../../core/theme/stratum_theme_data.dart';
import '../domain/stratum_dialog_style.dart';
import 'base_dialog_style_strategy.dart';

/// Estrategia de estilo para diálogos centrados de acciones principales.
///
/// Oculta el botón de cierre superior, centra el texto y expande las acciones
/// para dar protagonismo a la decisión principal.
final class CenterDialogStrategy extends BaseDialogStyleStrategy {
  /// Crea una estrategia de estilo para diálogos centrados.
  const CenterDialogStrategy();

  @override
  StratumDialogStyle resolveVariantStyle(StratumThemeData theme) {
    return const StratumDialogStyle(
      showCloseButton: false,
      textAlign: TextAlign.center,
      actionsAlignment: MainAxisAlignment.center,
      expandActions: true,
    );
  }
}