import '../domain/button_style_strategy.dart';
import '../domain/stratum_button_variant.dart';
import 'destructive_button_strategy.dart';
import 'ghost_button_strategy.dart';
import 'outline_button_strategy.dart';
import 'primary_button_strategy.dart';
import 'secondary_button_strategy.dart';

/// Asocia cada [StratumButtonVariant] integrado con su [ButtonStyleStrategy]
/// por defecto.
abstract final class ButtonStrategyRegistry {
  static const _primary = PrimaryButtonStrategy();
  static const _secondary = SecondaryButtonStrategy();
  static const _outline = OutlineButtonStrategy();
  static const _ghost = GhostButtonStrategy();
  static const _destructive = DestructiveButtonStrategy();

  /// Devuelve la [ButtonStyleStrategy] por defecto correspondiente a [variant].
  static ButtonStyleStrategy resolve(StratumButtonVariant variant) {
    return switch (variant) {
      StratumButtonVariant.primary => _primary,
      StratumButtonVariant.secondary => _secondary,
      StratumButtonVariant.outline => _outline,
      StratumButtonVariant.ghost => _ghost,
      StratumButtonVariant.destructive => _destructive,
    };
  }
}
