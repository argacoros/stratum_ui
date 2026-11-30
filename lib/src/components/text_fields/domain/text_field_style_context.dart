import 'package:flutter/foundation.dart';

import '../../../core/contracts/stratum_size.dart';
import '../../../core/contracts/stratum_status.dart';
import '../../../core/theme/stratum_theme_data.dart';

/// Especificación de entrada enviada a una `TextFieldStyleStrategy` para
/// calcular el estilo de un campo de texto.
@immutable
class TextFieldStyleContext {
  /// Crea un contexto de resolución de estilo para un campo de texto.
  const TextFieldStyleContext({
    required this.theme,
    required this.size,
    this.status = StratumStatus.neutral,
  });

  /// Tema activo de Stratum UI (desde el contexto o los valores por defecto).
  final StratumThemeData theme;

  /// Nivel de tamaño solicitado para el campo de texto.
  final StratumSize size;

  /// Estado semántico del campo (neutral, success, warning, error).
  final StratumStatus status;
}
