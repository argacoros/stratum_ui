/// Contrato para resolver un estilo [TStyle] a partir de [TInput].
///
/// Los componentes dependen de esta abstracción en lugar de lógica concreta de
/// estilos, aplicando el patrón Strategy y el Principio de Inversión de
/// Dependencias.
abstract interface class StratumStyleResolver<TInput, TStyle> {
  /// Calcula y devuelve el estilo resuelto para [input].
  TStyle resolve(TInput input);
}
