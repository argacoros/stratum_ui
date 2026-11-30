import '../../../core/theme/stratum_theme_data.dart';
import '../domain/stratum_button_style.dart';
import 'base_button_style_strategy.dart';

/// Estrategia de estilo para botones secundarios tonales de énfasis medio.
final class SecondaryButtonStrategy extends BaseButtonStyleStrategy {
  /// Crea una estrategia de estilo para botones secundarios.
  const SecondaryButtonStrategy();

  @override
  StratumButtonStyle resolveSurfaceStyle(StratumThemeData theme) {
    final colors = theme.colors;
    return StratumButtonStyle(
      backgroundColor: colors.secondary,
      foregroundColor: colors.onSecondary,
      disabledBackgroundColor: colors.disabledBackground,
      disabledForegroundColor: colors.disabledForeground,
      elevation: 0,
    );
  }
}
