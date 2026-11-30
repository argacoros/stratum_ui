import 'package:flutter/material.dart';

import '../../../../core/tokens/stratum_spacing.dart';

/// Widget interno que renderiza la etiqueta superior de `StratumTextField`.
class TextFieldLabel extends StatelessWidget {
  /// Crea la etiqueta del campo de texto.
  const TextFieldLabel({
    super.key,
    required this.label,
    required this.style,
    required this.isRequired,
    required this.requiredColor,
  });

  final String label;
  final TextStyle style;
  final bool isRequired;
  final Color requiredColor;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: StratumSpacing.xs + 2),
      child: Text.rich(
        TextSpan(
          text: label,
          style: style,
          children: [
            if (isRequired)
              TextSpan(
                text: ' *',
                style: style.copyWith(color: requiredColor),
              ),
          ],
        ),
      ),
    );
  }
}
