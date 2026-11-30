import '../../../core/contracts/stratum_status.dart';
import '../../../core/theme/stratum_theme_data.dart';
import '../../../core/tokens/stratum_radius.dart';
import '../domain/stratum_text_field_style.dart';
import 'base_text_field_style_strategy.dart';

/// Estrategia de estilo para campos de búsqueda con forma tipo píldora y
/// superficie tonal suave.
final class SearchTextFieldStrategy extends BaseTextFieldStyleStrategy {
  /// Crea una estrategia de estilo para campos de búsqueda.
  const SearchTextFieldStrategy();

  @override
  StratumTextFieldStyle resolveVariantStyle(
    StratumThemeData theme,
    StratumStatus status,
  ) {
    return StratumTextFieldStyle(
      fillColor: theme.colors.secondary,
      borderColor: status == StratumStatus.neutral
          ? theme.colors.outline.withValues(alpha: 0.45)
          : null,
      borderRadius: StratumRadius.borderFull,
      borderWidth: 1,
      focusedBorderWidth: 1.5,
    );
  }
}
