import 'package:flutter/widgets.dart';

/// Tokens de radio de borde usados en los componentes de Stratum UI.
abstract final class StratumRadius {
  /// Radio de esquina pequeño (`6.0`).
  static const double sm = 6.0;

  /// Radio de esquina mediano (`10.0`).
  static const double md = 10.0;

  /// Radio de esquina grande (`14.0`).
  static const double lg = 14.0;

  /// Radio de esquina completo tipo píldora (`999.0`).
  static const double full = 999.0;

  /// [BorderRadius] circular usando [sm].
  static const BorderRadius borderSm = BorderRadius.all(Radius.circular(sm));

  /// [BorderRadius] circular usando [md].
  static const BorderRadius borderMd = BorderRadius.all(Radius.circular(md));

  /// [BorderRadius] circular usando [lg].
  static const BorderRadius borderLg = BorderRadius.all(Radius.circular(lg));

  /// [BorderRadius] circular usando [full].
  static const BorderRadius borderFull =
      BorderRadius.all(Radius.circular(full));
}
