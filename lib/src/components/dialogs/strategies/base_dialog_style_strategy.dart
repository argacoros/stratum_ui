import 'package:flutter/material.dart';
import '../../../core/contracts/stratum_status.dart';
import '../../../core/theme/stratum_theme_data.dart';
import '../../../core/tokens/stratum_spacing.dart';
import '../domain/dialog_style_context.dart';
import '../domain/dialog_style_strategy.dart';
import '../domain/stratum_dialog_style.dart';

/// Clase base con patrón Template Method para implementaciones de
/// [DialogStyleStrategy].
///
/// Calcula la superficie base y los colores semánticos a partir del tema y
/// [StratumStatus], y los combina con las particularidades de cada variante
/// provistas por las subclases en [resolveVariantStyle].
abstract base class BaseDialogStyleStrategy implements DialogStyleStrategy {
  /// Crea una estrategia base de estilo para diálogos.
  const BaseDialogStyleStrategy();

  @override
  StratumDialogStyle resolve(DialogStyleContext input) {
    final baseStyle = _resolveBaseStyle(input.theme, input.status);
    final variantStyle = resolveVariantStyle(input.theme);
    return baseStyle.merge(variantStyle);
  }

  /// Resuelve disposición y comportamientos visuales propios de la variante.
  @protected
  StratumDialogStyle resolveVariantStyle(StratumThemeData theme);

  StratumDialogStyle _resolveBaseStyle(
      StratumThemeData theme,
      StratumStatus status,
      ) {
    final colors = theme.colors;
    final accentColor = _resolveStatusColor(theme, status);

    return StratumDialogStyle(
      backgroundColor: colors.surface,
      barrierColor: Colors.black.withValues(alpha: 0.5),
      borderColor: colors.outline.withValues(alpha: 0.5),
      borderWidth: 1,
      borderRadius: BorderRadius.circular(theme.defaultBorderRadius + 4),
      elevation: 8,
      padding: const EdgeInsets.all(StratumSpacing.xl),
      insetPadding: const EdgeInsets.symmetric(
        horizontal: StratumSpacing.xl,
        vertical: StratumSpacing.xl,
      ),
      maxWidth: 420,
      contentSpacing: StratumSpacing.lg,
      actionsSpacing: StratumSpacing.sm,
      titleStyle: theme.typography.titleMedium.copyWith(
        color: colors.onSurface,
      ),
      descriptionStyle: theme.typography.bodyMedium.copyWith(
        color: colors.onSurface.withValues(alpha: 0.75),
      ),
      iconColor: accentColor,
      iconBackgroundColor: accentColor.withValues(alpha: 0.12),
      iconSize: 24,
      closeIconColor: colors.onSurface.withValues(alpha: 0.6),
    );
  }

  Color _resolveStatusColor(StratumThemeData theme, StratumStatus status) {
    final colors = theme.colors;
    return switch (status) {
      StratumStatus.neutral => colors.primary,
      StratumStatus.success => colors.success,
      StratumStatus.warning => colors.warning,
      StratumStatus.error => colors.destructive,
    };
  }
}