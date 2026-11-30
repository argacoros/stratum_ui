import '../../../core/contracts/stratum_status.dart';
import '../../../core/theme/stratum_theme_data.dart';
import '../domain/stratum_text_field_style.dart';
import 'base_text_field_style_strategy.dart';

/// Estrategia de estilo para campos de texto con contorno (`outlined`).
final class OutlinedTextFieldStrategy extends BaseTextFieldStyleStrategy {
  /// Crea una estrategia de estilo para campos de texto con contorno.
  const OutlinedTextFieldStrategy();

  @override
  StratumTextFieldStyle resolveVariantStyle(
    StratumThemeData theme,
    StratumStatus status,
  ) {
    return StratumTextFieldStyle(
      fillColor: theme.colors.surface,
      borderWidth: 1,
      focusedBorderWidth: 1.5,
    );
  }
}
