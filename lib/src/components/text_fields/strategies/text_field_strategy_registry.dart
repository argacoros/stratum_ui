import '../domain/stratum_text_field_variant.dart';
import '../domain/text_field_style_strategy.dart';
import 'outlined_text_field_strategy.dart';
import 'search_text_field_strategy.dart';

/// Asocia cada [StratumTextFieldVariant] integrado con su
/// [TextFieldStyleStrategy] por defecto.
abstract final class TextFieldStrategyRegistry {
  static const _outlined = OutlinedTextFieldStrategy();
  static const _search = SearchTextFieldStrategy();

  /// Devuelve la [TextFieldStyleStrategy] por defecto para [variant].
  static TextFieldStyleStrategy resolve(StratumTextFieldVariant variant) {
    return switch (variant) {
      StratumTextFieldVariant.outlined => _outlined,
      StratumTextFieldVariant.search => _search,
    };
  }
}
