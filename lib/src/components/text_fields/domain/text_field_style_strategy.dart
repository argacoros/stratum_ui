import '../../../core/contracts/style_resolver.dart';
import 'stratum_text_field_style.dart';
import 'text_field_style_context.dart';

/// Contrato de estrategia para calcular el [StratumTextFieldStyle] base de un
/// campo de texto.
///
/// Implementa esta interfaz para crear variantes personalizadas sin modificar
/// `StratumTextField` (principios Abierto/Cerrado e Inversión de Dependencias).
abstract interface class TextFieldStyleStrategy
    implements
        StratumStyleResolver<TextFieldStyleContext, StratumTextFieldStyle> {
  @override
  StratumTextFieldStyle resolve(TextFieldStyleContext input);
}
