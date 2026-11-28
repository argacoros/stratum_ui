import 'package:flutter/material.dart';

import '../../../core/contracts/stratum_size.dart';
import '../../../core/theme/stratum_theme.dart';
import '../../../core/tokens/stratum_radius.dart';
import '../../../core/tokens/stratum_spacing.dart';
import '../domain/button_style_context.dart';
import '../domain/button_style_strategy.dart';
import '../domain/stratum_button_style.dart';
import '../domain/stratum_button_variant.dart';
import '../strategies/button_strategy_registry.dart';
import 'widgets/button_content.dart';

/// Componente de botón personalizable y accesible de Stratum UI.
///
/// Las propiedades visuales se resuelven en una cascada de 3 niveles:
/// 1. Sobrescrituras locales provistas mediante [style].
/// 2. Tokens globales registrados en `StratumThemeData` (opcional).
/// 3. Valores por defecto resueltos por [styleStrategy] o [variant].
///
/// Usa los constructores nombrados ([StratumButton.primary],
/// [StratumButton.secondary], [StratumButton.outline], [StratumButton.ghost] y
/// [StratumButton.destructive]) para una creación directa, o inyecta una
/// [ButtonStyleStrategy] personalizada en [styleStrategy] para extender estilos
/// sin modificar este widget.
class StratumButton extends StatelessWidget {
  /// Texto mostrado dentro del botón.
  final String label;

  /// Callback ejecutado al presionar el botón.
  ///
  /// Cuando es `null`, el botón entra en estado deshabilitado visual e
  /// interactivamente.
  final VoidCallback? onPressed;

  /// Variante visual usada cuando no se proporciona [styleStrategy].
  final StratumButtonVariant variant;

  /// Tamaño que controla el padding, la altura mínima y la tipografía base.
  final StratumSize size;

  /// Indica si el botón muestra un indicador de carga y bloquea pulsaciones.
  final bool isLoading;

  /// Indica si el botón se expande horizontalmente para ocupar el ancho disponible.
  final bool isExpanded;

  /// Widget opcional mostrado antes de [label].
  final Widget? leadingIcon;

  /// Widget opcional mostrado después de [label].
  final Widget? trailingIcon;

  /// Sobrescrituras locales de estilo combinadas sobre el estilo base resuelto.
  final StratumButtonStyle? style;

  /// Estrategia personalizada que reemplaza la estrategia por defecto de
  /// [variant].
  final ButtonStyleStrategy? styleStrategy;

  /// Etiqueta semántica opcional que reemplaza a [label] en lectores de pantalla.
  final String? semanticLabel;

  /// Crea un botón con la variante [variant] indicada.
  const StratumButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.variant = StratumButtonVariant.primary,
    this.size = StratumSize.md,
    this.isLoading = false,
    this.isExpanded = false,
    this.leadingIcon,
    this.trailingIcon,
    this.style,
    this.styleStrategy,
    this.semanticLabel,
  });

  /// Crea un botón primario de alto énfasis.
  const StratumButton.primary({
    super.key,
    required this.label,
    required this.onPressed,
    this.size = StratumSize.md,
    this.isLoading = false,
    this.isExpanded = false,
    this.leadingIcon,
    this.trailingIcon,
    this.style,
    this.styleStrategy,
    this.semanticLabel,
  }) : variant = StratumButtonVariant.primary;

  /// Crea un botón secundario tonal de énfasis medio.
  const StratumButton.secondary({
    super.key,
    required this.label,
    required this.onPressed,
    this.size = StratumSize.md,
    this.isLoading = false,
    this.isExpanded = false,
    this.leadingIcon,
    this.trailingIcon,
    this.style,
    this.styleStrategy,
    this.semanticLabel,
  }) : variant = StratumButtonVariant.secondary;

  /// Crea un botón con borde de énfasis medio.
  const StratumButton.outline({
    super.key,
    required this.label,
    required this.onPressed,
    this.size = StratumSize.md,
    this.isLoading = false,
    this.isExpanded = false,
    this.leadingIcon,
    this.trailingIcon,
    this.style,
    this.styleStrategy,
    this.semanticLabel,
  }) : variant = StratumButtonVariant.outline;

  /// Crea un botón ghost de solo texto y bajo énfasis.
  const StratumButton.ghost({
    super.key,
    required this.label,
    required this.onPressed,
    this.size = StratumSize.md,
    this.isLoading = false,
    this.isExpanded = false,
    this.leadingIcon,
    this.trailingIcon,
    this.style,
    this.styleStrategy,
    this.semanticLabel,
  }) : variant = StratumButtonVariant.ghost;

  /// Crea un botón de acción destructiva de alto énfasis.
  const StratumButton.destructive({
    super.key,
    required this.label,
    required this.onPressed,
    this.size = StratumSize.md,
    this.isLoading = false,
    this.isExpanded = false,
    this.leadingIcon,
    this.trailingIcon,
    this.style,
    this.styleStrategy,
    this.semanticLabel,
  }) : variant = StratumButtonVariant.destructive;

  @override
  Widget build(BuildContext context) {
    final theme = StratumTheme.of(context);
    final strategy = styleStrategy ?? ButtonStrategyRegistry.resolve(variant);
    final baseStyle = strategy.resolve(
      ButtonStyleContext(theme: theme, size: size),
    );
    final effectiveStyle = baseStyle.merge(style);

    final isDisabled = onPressed == null;
    final isInteractive = !isDisabled && !isLoading;

    final backgroundColor = isDisabled
        ? (effectiveStyle.disabledBackgroundColor ?? Colors.transparent)
        : (effectiveStyle.backgroundColor ?? Colors.transparent);

    final foregroundColor = isDisabled
        ? (effectiveStyle.disabledForegroundColor ??
            theme.colors.disabledForeground)
        : (effectiveStyle.foregroundColor ?? theme.colors.onSurface);

    final borderWidth = effectiveStyle.borderWidth ?? 0;
    final borderColor = isDisabled
        ? (effectiveStyle.disabledForegroundColor ?? effectiveStyle.borderColor)
        : effectiveStyle.borderColor;
    final borderSide = borderColor != null && borderWidth > 0
        ? BorderSide(color: borderColor, width: borderWidth)
        : BorderSide.none;

    final borderRadius = effectiveStyle.borderRadius ?? StratumRadius.borderMd;
    final shape = RoundedRectangleBorder(
      borderRadius: borderRadius,
      side: borderSide,
    );

    final padding = effectiveStyle.padding ??
        const EdgeInsets.symmetric(
          horizontal: StratumSpacing.lg,
          vertical: StratumSpacing.md,
        );
    final minHeight = effectiveStyle.minHeight ?? 44;
    final iconSize = effectiveStyle.iconSize ?? 18;
    final iconSpacing = effectiveStyle.iconSpacing ?? StratumSpacing.sm;
    final elevation = isDisabled ? 0.0 : (effectiveStyle.elevation ?? 0.0);

    final effectiveTextColor = isDisabled
        ? foregroundColor
        : (effectiveStyle.textStyle?.color ?? foregroundColor);
    final resolvedTextStyle = (effectiveStyle.textStyle ??
            theme.typography.labelMedium)
        .copyWith(color: effectiveTextColor);

    final buttonWidget = Semantics(
      button: true,
      enabled: isInteractive,
      label: semanticLabel ?? label,
      child: Material(
        color: backgroundColor,
        elevation: elevation,
        shape: shape,
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: isInteractive ? onPressed : null,
          customBorder: shape,
          child: ConstrainedBox(
            constraints: BoxConstraints(
              minHeight: minHeight,
              minWidth: isExpanded ? double.infinity : 0,
            ),
            child: Padding(
              padding: padding,
              child: DefaultTextStyle.merge(
                style: resolvedTextStyle,
                child: Center(
                  widthFactor: isExpanded ? null : 1,
                  heightFactor: 1,
                  child: ButtonContent(
                    label: label,
                    foregroundColor: foregroundColor,
                    iconSize: iconSize,
                    iconSpacing: iconSpacing,
                    isLoading: isLoading,
                    leadingIcon: leadingIcon,
                    trailingIcon: trailingIcon,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );

    return buttonWidget;
  }
}
