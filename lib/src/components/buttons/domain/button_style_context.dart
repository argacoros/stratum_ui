import 'package:flutter/foundation.dart';

import '../../../core/contracts/stratum_size.dart';
import '../../../core/theme/stratum_theme_data.dart';

/// Especificación de entrada enviada a una `ButtonStyleStrategy` para calcular
/// el estilo de un botón.
@immutable
class  ButtonStyleContext {
  /// Crea un contexto de resolución de estilo para un botón.
  const ButtonStyleContext({
    required this.theme,
    required this.size,
  });

  /// Tema activo de Stratum UI (desde el contexto o los valores por defecto).
  final StratumThemeData theme;

  /// Nivel de tamaño solicitado para el botón.
  final StratumSize size;
}
