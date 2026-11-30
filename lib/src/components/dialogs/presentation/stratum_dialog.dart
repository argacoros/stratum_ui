// lib/src/components/dialogs/presentation/stratum_dialog.dart
import 'package:flutter/material.dart';

import '../../../core/contracts/stratum_status.dart';
import '../../../core/theme/stratum_theme.dart';
import '../../../core/tokens/stratum_radius.dart';
import '../../../core/tokens/stratum_spacing.dart';
import '../../buttons/domain/stratum_button_variant.dart';
import '../../buttons/presentation/stratum_button.dart';
import '../domain/dialog_style_context.dart';
import '../domain/dialog_style_strategy.dart';
import '../domain/stratum_dialog_style.dart';
import '../domain/stratum_dialog_variant.dart';
import '../strategies/dialog_strategy_registry.dart';
import 'widgets/dialog_actions.dart';
import 'widgets/dialog_header.dart';

/// Componente de diálogo personalizable y accesible de Stratum UI.
///
/// Las propiedades visuales se resuelven en una cascada de 3 niveles:
/// 1. Sobrescrituras locales provistas mediante [style].
/// 2. Tokens globales registrados en `StratumThemeData` (opcional).
/// 3. Valores por defecto resueltos por [styleStrategy] o [variant].
///
/// Usa los constructores nombrados ([StratumDialog.center] y
/// [StratumDialog.cancelable]) o el método estático [StratumDialog.show] para
/// presentarlo en pantalla.
class StratumDialog extends StatelessWidget {
  /// Crea un diálogo con la variante [variant] indicada.
  const StratumDialog({
    super.key,
    this.title,
    this.description,
    this.content,
    this.icon,
    this.variant = StratumDialogVariant.center,
    this.status = StratumStatus.neutral,
    this.primaryActionLabel,
    this.onPrimaryAction,
    this.secondaryActionLabel,
    this.onSecondaryAction,
    this.actions,
    this.onClose,
    this.style,
    this.styleStrategy,
    this.semanticLabel,
  });

  /// Crea un diálogo centrado enfocado en una acción principal.
  const StratumDialog.center({
    super.key,
    this.title,
    this.description,
    this.content,
    this.icon,
    this.status = StratumStatus.neutral,
    this.primaryActionLabel,
    this.onPrimaryAction,
    this.secondaryActionLabel,
    this.onSecondaryAction,
    this.actions,
    this.onClose,
    this.style,
    this.styleStrategy,
    this.semanticLabel,
  }) : variant = StratumDialogVariant.center;

  /// Crea un diálogo cancelable con botón de cierre en la cabecera.
  const StratumDialog.cancelable({
    super.key,
    this.title,
    this.description,
    this.content,
    this.icon,
    this.status = StratumStatus.neutral,
    this.primaryActionLabel,
    this.onPrimaryAction,
    this.secondaryActionLabel,
    this.onSecondaryAction,
    this.actions,
    this.onClose,
    this.style,
    this.styleStrategy,
    this.semanticLabel,
  }) : variant = StratumDialogVariant.cancelable;

  /// Muestra un [StratumDialog] modal utilizando la configuración de barrera
  /// coherente con [variant] y [style].
  static Future<T?> show<T>(
      BuildContext context, {
        String? title,
        String? description,
        Widget? content,
        Widget? icon,
        StratumDialogVariant variant = StratumDialogVariant.center,
        StratumStatus status = StratumStatus.neutral,
        String? primaryActionLabel,
        VoidCallback? onPrimaryAction,
        String? secondaryActionLabel,
        VoidCallback? onSecondaryAction,
        List<Widget>? actions,
        VoidCallback? onClose,
        StratumDialogStyle? style,
        DialogStyleStrategy? styleStrategy,
        String? semanticLabel,
        bool? barrierDismissible,
        bool useRootNavigator = true,
      }) {
    final theme = StratumTheme.of(context);
    final strategy = styleStrategy ?? DialogStrategyRegistry.resolve(variant);
    final resolvedStyle = strategy
        .resolve(DialogStyleContext(theme: theme, status: status))
        .merge(style);

    final isDismissible =
        barrierDismissible ?? (variant == StratumDialogVariant.cancelable);

    return showDialog<T>(
      context: context,
      barrierDismissible: isDismissible,
      barrierColor: resolvedStyle.barrierColor,
      useRootNavigator: useRootNavigator,
      builder: (_) => StratumDialog(
        title: title,
        description: description,
        content: content,
        icon: icon,
        variant: variant,
        status: status,
        primaryActionLabel: primaryActionLabel,
        onPrimaryAction: onPrimaryAction,
        secondaryActionLabel: secondaryActionLabel,
        onSecondaryAction: onSecondaryAction,
        actions: actions,
        onClose: onClose,
        style: style,
        styleStrategy: styleStrategy,
        semanticLabel: semanticLabel,
      ),
    );
  }

  /// Título principal mostrado en el encabezado del diálogo.
  final String? title;

  /// Texto descriptivo opcional debajo del título.
  final String? description;

  /// Contenido personalizado adicional (por ejemplo, formularios o listas).
  final Widget? content;

  /// Ícono opcional mostrado en el encabezado.
  final Widget? icon;

  /// Variante visual usada cuando no se proporciona [styleStrategy].
  final StratumDialogVariant variant;

  /// Estado semántico usado para acentos de color y variante del botón primario.
  final StratumStatus status;

  /// Etiqueta del botón de acción principal integrado.
  ///
  /// Se ignora si se proporciona [actions].
  final String? primaryActionLabel;

  /// Callback del botón de acción principal integrado.
  final VoidCallback? onPrimaryAction;

  /// Etiqueta del botón de acción secundaria integrado.
  ///
  /// Se ignora si se proporciona [actions].
  final String? secondaryActionLabel;

  /// Callback del botón de acción secundaria integrado.
  final VoidCallback? onSecondaryAction;

  /// Lista personalizada de widgets de acción que reemplaza a los botones
  /// integrados ([primaryActionLabel] / [secondaryActionLabel]).
  final List<Widget>? actions;

  /// Callback opcional ejecutado al pulsar el botón de cierre (`X`).
  final VoidCallback? onClose;

  /// Sobrescrituras locales de estilo combinadas sobre el estilo base resuelto.
  final StratumDialogStyle? style;

  /// Estrategia personalizada que reemplaza la estrategia por defecto de
  /// [variant].
  final DialogStyleStrategy? styleStrategy;

  /// Etiqueta semántica opcional para lectores de pantalla.
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final theme = StratumTheme.of(context);
    final strategy = styleStrategy ?? DialogStrategyRegistry.resolve(variant);
    final baseStyle = strategy.resolve(
      DialogStyleContext(theme: theme, status: status),
    );
    final effectiveStyle = baseStyle.merge(style);

    final backgroundColor =
        effectiveStyle.backgroundColor ?? theme.colors.surface;
    final borderWidth = effectiveStyle.borderWidth ?? 0;
    final borderColor = effectiveStyle.borderColor;
    final borderSide = borderColor != null && borderWidth > 0
        ? BorderSide(color: borderColor, width: borderWidth)
        : BorderSide.none;
    final borderRadius = effectiveStyle.borderRadius ?? StratumRadius.borderLg;
    final elevation = effectiveStyle.elevation ?? 8;
    final padding =
        effectiveStyle.padding ?? const EdgeInsets.all(StratumSpacing.xl);
    final insetPadding = effectiveStyle.insetPadding ??
        const EdgeInsets.symmetric(
          horizontal: StratumSpacing.xl,
          vertical: StratumSpacing.xl,
        );
    final maxWidth = effectiveStyle.maxWidth ?? 420;
    final contentSpacing = effectiveStyle.contentSpacing ?? StratumSpacing.lg;
    final actionsSpacing = effectiveStyle.actionsSpacing ?? StratumSpacing.sm;
    final textAlign = effectiveStyle.textAlign ?? TextAlign.start;
    final showCloseButton = effectiveStyle.showCloseButton ?? false;
    final actionsAlignment =
        effectiveStyle.actionsAlignment ?? MainAxisAlignment.end;
    final expandActions = effectiveStyle.expandActions ?? false;

    final titleStyle = effectiveStyle.titleStyle ??
        theme.typography.titleMedium.copyWith(color: theme.colors.onSurface);
    final descriptionStyle = effectiveStyle.descriptionStyle ??
        theme.typography.bodyMedium.copyWith(
          color: theme.colors.onSurface.withValues(alpha: 0.75),
        );
    final iconColor = effectiveStyle.iconColor ?? theme.colors.primary;
    final iconBackgroundColor = effectiveStyle.iconBackgroundColor ??
        iconColor.withValues(alpha: 0.12);
    final iconSize = effectiveStyle.iconSize ?? 24;
    final closeIconColor = effectiveStyle.closeIconColor ??
        theme.colors.onSurface.withValues(alpha: 0.6);

    final resolvedActions = _buildResolvedActions(
      context,
      expandActions: expandActions,
    );
    final hasHeader = title != null || icon != null || showCloseButton;

    return Semantics(
      scopesRoute: true,
      explicitChildNodes: true,
      namesRoute: true,
      label: semanticLabel ?? title,
      child: Dialog(
        backgroundColor: backgroundColor,
        elevation: elevation,
        insetPadding: insetPadding,
        shape: RoundedRectangleBorder(
          borderRadius: borderRadius,
          side: borderSide,
        ),
        clipBehavior: Clip.antiAlias,
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: maxWidth),
          child: SingleChildScrollView(
            padding: padding,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: textAlign == TextAlign.center
                  ? CrossAxisAlignment.center
                  : CrossAxisAlignment.stretch,
              children: [
                if (hasHeader)
                  DialogHeader(
                    title: title,
                    titleStyle: titleStyle,
                    textAlign: textAlign,
                    showCloseButton: showCloseButton,
                    icon: icon,
                    iconColor: iconColor,
                    iconBackgroundColor: iconBackgroundColor,
                    iconSize: iconSize,
                    closeIconColor: closeIconColor,
                    onClose: onClose,
                  ),
                if (description != null) ...[
                  if (hasHeader) const SizedBox(height: StratumSpacing.sm),
                  Text(
                    description!,
                    style: descriptionStyle,
                    textAlign: textAlign,
                  ),
                ],
                if (content != null) ...[
                  SizedBox(height: contentSpacing),
                  content!,
                ],
                if (resolvedActions.isNotEmpty) ...[
                  SizedBox(height: contentSpacing),
                  DialogActions(
                    actions: resolvedActions,
                    alignment: actionsAlignment,
                    spacing: actionsSpacing,
                    expandActions: expandActions,
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }

  List<Widget> _buildResolvedActions(
      BuildContext context, {
        required bool expandActions,
      }) {
    if (actions != null) return actions!;

    final primaryVariant = status == StratumStatus.error
        ? StratumButtonVariant.destructive
        : StratumButtonVariant.primary;

    return [
      if (secondaryActionLabel != null)
        StratumButton.outline(
          label: secondaryActionLabel!,
          isExpanded: expandActions,
          onPressed: onSecondaryAction ?? () => Navigator.of(context).pop(false),
        ),
      if (primaryActionLabel != null)
        StratumButton(
          label: primaryActionLabel!,
          variant: primaryVariant,
          isExpanded: expandActions,
          onPressed: onPrimaryAction ?? () => Navigator.of(context).pop(true),
        ),
    ];
  }
}