import 'package:stratum_ui/src/components/dialogs/domain/stratum_dialog_style.dart';

import '../../../core/contracts/style_resolver.dart';
import 'dialog_style_context.dart';


/// Contrato de estrategia para calcular el [StratumDialogStyle] base de un
/// diálogo.
///
/// Implementa esta interfaz para crear variantes de diálogo personalizadas sin
/// modificar `StratumDialog` (principios Abierto/Cerrado e Inversión de
/// Dependencias).
abstract interface class DialogStyleStrategy
    implements StratumStyleResolver<DialogStyleContext, StratumDialogStyle> {
  @override
  StratumDialogStyle resolve(DialogStyleContext input);
}