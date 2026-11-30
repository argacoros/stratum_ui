/// Estado semántico de retroalimentación compartido en Stratum UI.
enum StratumStatus {
  /// Apariencia neutral por defecto.
  neutral,

  /// Retroalimentación positiva o completada.
  success,

  /// Retroalimentación de advertencia que requiere atención.
  warning,

  /// Retroalimentación de error o acción destructiva.
  error,
}
