import '../domain/dialog_style_strategy.dart';
import '../domain/stratum_dialog_variant.dart';
import 'cancelable_dialog_strategy.dart';
import 'center_dialog_strategy.dart';

/// Asocia cada [StratumDialogVariant] integrado con su [DialogStyleStrategy]
/// por defecto.
abstract final class DialogStrategyRegistry {
  static const _center = CenterDialogStrategy();
  static const _cancelable = CancelableDialogStrategy();

  /// Devuelve la [DialogStyleStrategy] por defecto correspondiente a [variant].
  static DialogStyleStrategy resolve(StratumDialogVariant variant) {
    return switch (variant) {
      StratumDialogVariant.center => _center,
      StratumDialogVariant.cancelable => _cancelable,
    };
  }
}