import 'package:flutter/material.dart';

import 'stratum_theme_data.dart';

/// Resuelve el [StratumThemeData] activo desde el árbol de widgets.
abstract final class StratumTheme {
  /// Devuelve el [StratumThemeData] más cercano registrado en
  /// [ThemeData.extensions].
  ///
  /// Si no se ha registrado ninguna extensión, devuelve automáticamente
  /// [StratumThemeData.dark] o [StratumThemeData.light] según el
  /// [ThemeData.brightness] activo.
  static StratumThemeData of(BuildContext context) {
    final theme = Theme.of(context);
    final extension = theme.extension<StratumThemeData>();
    if (extension != null) return extension;

    return theme.brightness == Brightness.dark
        ? const StratumThemeData.dark()
        : const StratumThemeData.light();
  }
}
