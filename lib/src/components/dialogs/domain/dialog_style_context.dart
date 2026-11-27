import 'package:flutter/foundation.dart';
import '../../../core/contracts/stratum_status.dart';
import '../../../core/theme/stratum_theme_data.dart';

/// Especificación de entrada enviada a una `DialogStyleStrategy` para calcular
/// el estilo de un diálogo.
@immutable
class DialogStyleContext {
  /// Crea un contexto de resolución de estilo para un diálogo.
  const DialogStyleContext({
    required this.theme,
    this.status = StratumStatus.neutral,
  });

  /// Tema activo de Stratum UI (desde el contexto o los valores por defecto).
  final StratumThemeData theme;

  /// Estado semántico del diálogo (neutral, success, warning, error).
  final StratumStatus status;
}