import 'package:flutter/material.dart';
import 'package:stratum_ui/stratum_ui.dart';

/// Encabezado de sección reutilizable para las pantallas de demostración.
class SectionTitle extends StatelessWidget {
  /// Crea un título de sección.
  const SectionTitle(this.text, {super.key});

  /// Texto mostrado en el encabezado de la sección.
  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: StratumSpacing.sm),
      child: Text(
        text,
        style: Theme.of(context).textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w600,
            ),
      ),
    );
  }
}
