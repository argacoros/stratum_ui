import '../../../core/theme/stratum_theme_data.dart';
import '../domain/stratum_button_style.dart';
import 'base_button_style_strategy.dart';

/// Estrategia de estilo para botones primarios de alto énfasis.
final class PrimaryButtonStrategy extends BaseButtonStyleStrategy {
  /// Crea una estrategia de estilo para botones primarios.
  const PrimaryButtonStrategy();

  @override
  StratumButtonStyle resolveSurfaceStyle(StratumThemeData theme) {
    final colors = theme.colors;
    return StratumButtonStyle(
      backgroundColor: colors.primary,
      foregroundColor: colors.onPrimary,
      disabledBackgroundColor: colors.disabledBackground,
      disabledForegroundColor: colors.disabledForeground,
      elevation: 0,
    );
  }
}
