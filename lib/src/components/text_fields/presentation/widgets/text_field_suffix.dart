import 'package:flutter/material.dart';

import '../../../../core/tokens/stratum_spacing.dart';

/// Widget interno que construye el área de sufijo de `StratumTextField`
/// (toggle de contraseña, botón de limpiar o ícono personalizado).
class TextFieldSuffix extends StatelessWidget {
  /// Crea el área de sufijo del campo de texto.
  const TextFieldSuffix({
    super.key,
    required this.iconColor,
    required this.iconSize,
    required this.showPasswordToggle,
    required this.isObscured,
    required this.showClearButton,
    required this.hasText,
    required this.enabled,
    this.customSuffix,
    this.onToggleObscure,
    this.onClear,
  });

  final Color iconColor;
  final double iconSize;
  final bool showPasswordToggle;
  final bool isObscured;
  final bool showClearButton;
  final bool hasText;
  final bool enabled;
  final Widget? customSuffix;
  final VoidCallback? onToggleObscure;
  final VoidCallback? onClear;

  @override
  Widget build(BuildContext context) {
    final items = <Widget>[];

    if (showClearButton && hasText && enabled) {
      items.add(
        _SuffixIconButton(
          icon: Icons.close,
          color: iconColor,
          size: iconSize,
          tooltip: 'Limpiar',
          onTap: onClear,
        ),
      );
    }

    if (showPasswordToggle) {
      items.add(
        _SuffixIconButton(
          icon: isObscured
              ? Icons.visibility_outlined
              : Icons.visibility_off_outlined,
          color: iconColor,
          size: iconSize,
          tooltip: isObscured ? 'Mostrar contraseña' : 'Ocultar contraseña',
          onTap: enabled ? onToggleObscure : null,
        ),
      );
    }

    if (customSuffix != null) {
      items.add(
        IconTheme.merge(
          data: IconThemeData(color: iconColor, size: iconSize),
          child: customSuffix!,
        ),
      );
    }

    if (items.isEmpty) return const SizedBox.shrink();

    return Padding(
      padding: const EdgeInsets.only(right: StratumSpacing.sm),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (var i = 0; i < items.length; i++) ...[
            if (i > 0) const SizedBox(width: StratumSpacing.xs),
            items[i],
          ],
        ],
      ),
    );
  }
}

class _SuffixIconButton extends StatelessWidget {
  const _SuffixIconButton({
    required this.icon,
    required this.color,
    required this.size,
    required this.tooltip,
    required this.onTap,
  });

  final IconData icon;
  final Color color;
  final double size;
  final String tooltip;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: tooltip,
      child: Semantics(
        button: true,
        label: tooltip,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(999),
          child: Padding(
            padding: const EdgeInsets.all(StratumSpacing.xs),
            child: Icon(icon, size: size, color: color),
          ),
        ),
      ),
    );
  }
}
