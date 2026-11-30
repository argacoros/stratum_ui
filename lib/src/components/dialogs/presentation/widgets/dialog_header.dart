import 'package:flutter/material.dart';
import '../../../../core/tokens/stratum_spacing.dart';

/// Widget interno que renderiza el encabezado de `StratumDialog`.
class DialogHeader extends StatelessWidget {
  /// Crea el encabezado del diálogo.
  const DialogHeader({
    super.key,
    required this.title,
    required this.titleStyle,
    required this.textAlign,
    required this.showCloseButton,
    required this.iconColor,
    required this.iconBackgroundColor,
    required this.iconSize,
    required this.closeIconColor,
    this.icon,
    this.onClose,
  });

  final String? title;
  final TextStyle titleStyle;
  final TextAlign textAlign;
  final bool showCloseButton;
  final Color iconColor;
  final Color iconBackgroundColor;
  final double iconSize;
  final Color closeIconColor;
  final Widget? icon;
  final VoidCallback? onClose;

  @override
  Widget build(BuildContext context) {
    final isCentered = textAlign == TextAlign.center;

    if (isCentered) {
      return Stack(
        alignment: Alignment.topCenter,
        children: [
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (icon != null) ...[
                _IconBadge(
                  icon: icon!,
                  color: iconColor,
                  backgroundColor: iconBackgroundColor,
                  iconSize: iconSize,
                ),
                const SizedBox(height: StratumSpacing.md),
              ],
              if (title != null)
                Text(
                  title!,
                  style: titleStyle,
                  textAlign: TextAlign.center,
                ),
            ],
          ),
          if (showCloseButton)
            Positioned(
              top: -StratumSpacing.xs,
              right: -StratumSpacing.xs,
              child: _CloseButton(color: closeIconColor, onClose: onClose),
            ),
        ],
      );
    }

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (icon != null) ...[
          _IconBadge(
            icon: icon!,
            color: iconColor,
            backgroundColor: iconBackgroundColor,
            iconSize: iconSize,
          ),
          const SizedBox(width: StratumSpacing.md),
        ],
        Expanded(
          child: title != null
              ? Padding(
            padding: EdgeInsets.only(
              top: icon != null ? StratumSpacing.xs : 0,
            ),
            child: Text(
              title!,
              style: titleStyle,
              textAlign: textAlign,
            ),
          )
              : const SizedBox.shrink(),
        ),
        if (showCloseButton) ...[
          const SizedBox(width: StratumSpacing.sm),
          _CloseButton(color: closeIconColor, onClose: onClose),
        ],
      ],
    );
  }
}

class _IconBadge extends StatelessWidget {
  const _IconBadge({
    required this.icon,
    required this.color,
    required this.backgroundColor,
    required this.iconSize,
  });

  final Widget icon;
  final Color color;
  final Color backgroundColor;
  final double iconSize;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(StratumSpacing.md),
      decoration: BoxDecoration(
        color: backgroundColor,
        shape: BoxShape.circle,
      ),
      child: IconTheme.merge(
        data: IconThemeData(color: color, size: iconSize),
        child: icon,
      ),
    );
  }
}

class _CloseButton extends StatelessWidget {
  const _CloseButton({
    required this.color,
    required this.onClose,
  });

  final Color color;
  final VoidCallback? onClose;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: MaterialLocalizations.of(context).closeButtonTooltip,
      child: InkWell(
        onTap: onClose ?? () => Navigator.of(context).maybePop(),
        borderRadius: BorderRadius.circular(999),
        child: Padding(
          padding: const EdgeInsets.all(StratumSpacing.xs),
          child: Icon(Icons.close, size: 20, color: color),
        ),
      ),
    );
  }
}