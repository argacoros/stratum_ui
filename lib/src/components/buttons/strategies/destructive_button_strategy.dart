import '../../../core/theme/stratum_theme_data.dart';
import '../domain/stratum_button_style.dart';
import 'base_button_style_strategy.dart';

/// Estrategia de estilo para botones de acciones destructivas de alto énfasis.
final class DestructiveButtonStrategy extends BaseButtonStyleStrategy {
  /// Crea una estrategia de estilo para botones destructivos.
  const DestructiveButtonStrategy();

  @override
  StratumButtonStyle resolveSurfaceStyle(StratumThemeData theme) {
    final colors = theme.colors;
    return StratumButtonStyle(
      backgroundColor: colors.destructive,
      foregroundColor: colors.onDestructive,
      disabledBackgroundColor: colors.disabledBackground,
      disabledForegroundColor: colors.disabledForeground,
      elevation: 0,
    );
  }
}
