import '../../../core/contracts/style_resolver.dart';
import 'button_style_context.dart';
import 'stratum_button_style.dart';

/// Contrato de estrategia para calcular el [StratumButtonStyle] base de un
/// botón.
///
/// Implementa esta interfaz para crear variantes de botón personalizadas sin
/// modificar `StratumButton` (principios Abierto/Cerrado e Inversión de
/// Dependencias).
abstract interface class ButtonStyleStrategy
    implements StratumStyleResolver<ButtonStyleContext, StratumButtonStyle> {
  @override
  StratumButtonStyle resolve(ButtonStyleContext input);
}
