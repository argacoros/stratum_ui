import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../core/contracts/stratum_size.dart';
import '../../../core/contracts/stratum_status.dart';
import '../../../core/theme/stratum_theme.dart';
import '../../../core/tokens/stratum_radius.dart';
import '../../../core/tokens/stratum_spacing.dart';
import '../domain/stratum_text_field_style.dart';
import '../domain/stratum_text_field_variant.dart';
import '../domain/text_field_style_context.dart';
import '../domain/text_field_style_strategy.dart';
import '../strategies/text_field_strategy_registry.dart';
import 'widgets/text_field_label.dart';
import 'widgets/text_field_suffix.dart';

/// Componente de campo de texto personalizable y accesible de Stratum UI.
///
/// Las propiedades visuales se resuelven en una cascada de 3 niveles:
/// 1. Sobrescrituras locales provistas mediante [style].
/// 2. Tokens globales registrados en `StratumThemeData` (opcional).
/// 3. Valores por defecto resueltos por [styleStrategy] o [variant].
///
/// Usa los constructores nombrados ([StratumTextField.outlined],
/// [StratumTextField.password] y [StratumTextField.search]) para los casos más
/// frecuentes, o inyecta una [TextFieldStyleStrategy] personalizada en
/// [styleStrategy].
class StratumTextField extends StatefulWidget {
  /// Crea un campo de texto con la variante [variant] indicada.
  const StratumTextField({
    super.key,
    this.controller,
    this.focusNode,
    this.initialValue,
    this.label,
    this.hintText,
    this.helperText,
    this.errorText,
    this.variant = StratumTextFieldVariant.outlined,
    this.size = StratumSize.md,
    this.status = StratumStatus.neutral,
    this.enabled = true,
    this.readOnly = false,
    this.isRequired = false,
    this.obscureText = false,
    this.showPasswordToggle = false,
    this.showClearButton = false,
    this.autofocus = false,
    this.maxLines = 1,
    this.minLines,
    this.maxLength,
    this.keyboardType,
    this.textInputAction,
    this.inputFormatters,
    this.autovalidateMode,
    this.validator,
    this.onChanged,
    this.onSubmitted,
    this.onSaved,
    this.onTap,
    this.onClear,
    this.prefixIcon,
    this.suffixIcon,
    this.style,
    this.styleStrategy,
    this.semanticLabel,
  }) : assert(
          controller == null || initialValue == null,
          'No se puede proporcionar controller e initialValue al mismo tiempo.',
        );

  /// Crea un campo de texto con borde (`outlined`).
  const StratumTextField.outlined({
    super.key,
    this.controller,
    this.focusNode,
    this.initialValue,
    this.label,
    this.hintText,
    this.helperText,
    this.errorText,
    this.size = StratumSize.md,
    this.status = StratumStatus.neutral,
    this.enabled = true,
    this.readOnly = false,
    this.isRequired = false,
    this.obscureText = false,
    this.showClearButton = false,
    this.autofocus = false,
    this.maxLines = 1,
    this.minLines,
    this.maxLength,
    this.keyboardType,
    this.textInputAction,
    this.inputFormatters,
    this.autovalidateMode,
    this.validator,
    this.onChanged,
    this.onSubmitted,
    this.onSaved,
    this.onTap,
    this.onClear,
    this.prefixIcon,
    this.suffixIcon,
    this.style,
    this.styleStrategy,
    this.semanticLabel,
  })  : variant = StratumTextFieldVariant.outlined,
        showPasswordToggle = false,
        assert(
          controller == null || initialValue == null,
          'No se puede proporcionar controller e initialValue al mismo tiempo.',
        );

  /// Crea un campo de contraseña con botón integrado para mostrar/ocultar texto.
  const StratumTextField.password({
    super.key,
    this.controller,
    this.focusNode,
    this.initialValue,
    this.label,
    this.hintText,
    this.helperText,
    this.errorText,
    this.size = StratumSize.md,
    this.status = StratumStatus.neutral,
    this.enabled = true,
    this.readOnly = false,
    this.isRequired = false,
    this.autofocus = false,
    this.maxLength,
    this.textInputAction,
    this.inputFormatters,
    this.autovalidateMode,
    this.validator,
    this.onChanged,
    this.onSubmitted,
    this.onSaved,
    this.onTap,
    this.prefixIcon = const Icon(Icons.lock_outline),
    this.suffixIcon,
    this.style,
    this.styleStrategy,
    this.semanticLabel,
  })  : variant = StratumTextFieldVariant.outlined,
        obscureText = true,
        showPasswordToggle = true,
        showClearButton = false,
        maxLines = 1,
        minLines = null,
        keyboardType = TextInputType.visiblePassword,
        onClear = null,
        assert(
          controller == null || initialValue == null,
          'No se puede proporcionar controller e initialValue al mismo tiempo.',
        );

  /// Crea un campo de búsqueda con ícono de lupa y botón integrado para limpiar.
  const StratumTextField.search({
    super.key,
    this.controller,
    this.focusNode,
    this.initialValue,
    this.label,
    this.hintText = 'Buscar...',
    this.helperText,
    this.errorText,
    this.size = StratumSize.md,
    this.status = StratumStatus.neutral,
    this.enabled = true,
    this.readOnly = false,
    this.autofocus = false,
    this.maxLength,
    this.textInputAction = TextInputAction.search,
    this.inputFormatters,
    this.autovalidateMode,
    this.validator,
    this.onChanged,
    this.onSubmitted,
    this.onSaved,
    this.onTap,
    this.onClear,
    this.prefixIcon = const Icon(Icons.search),
    this.suffixIcon,
    this.style,
    this.styleStrategy,
    this.semanticLabel,
  })  : variant = StratumTextFieldVariant.search,
        isRequired = false,
        obscureText = false,
        showPasswordToggle = false,
        showClearButton = true,
        maxLines = 1,
        minLines = null,
        keyboardType = TextInputType.text,
        assert(
          controller == null || initialValue == null,
          'No se puede proporcionar controller e initialValue al mismo tiempo.',
        );

  /// Controlador externo opcional del texto.
  final TextEditingController? controller;

  /// Nodo de foco externo opcional.
  final FocusNode? focusNode;

  /// Valor inicial cuando no se pasa [controller].
  final String? initialValue;

  /// Etiqueta descriptiva mostrada encima del campo.
  final String? label;

  /// Texto guía mostrado cuando el campo está vacío.
  final String? hintText;

  /// Texto de ayuda mostrado debajo del campo.
  final String? helperText;

  /// Mensaje de error explícito. Cuando no es nulo, activa el estado de error.
  final String? errorText;

  /// Variante visual usada cuando no se proporciona [styleStrategy].
  final StratumTextFieldVariant variant;

  /// Tamaño que controla padding, tipografía y tamaño de íconos.
  final StratumSize size;

  /// Estado semántico del campo (`neutral`, `success`, `warning`, `error`).
  final StratumStatus status;

  /// Indica si el campo acepta interacción del usuario.
  final bool enabled;

  /// Indica si el texto es de solo lectura.
  final bool readOnly;

  /// Muestra un indicador `*` junto a [label] para campos obligatorios.
  final bool isRequired;

  /// Oculta el texto ingresado (por ejemplo, contraseñas).
  final bool obscureText;

  /// Muestra el botón integrado para alternar la visibilidad del texto oculto.
  final bool showPasswordToggle;

  /// Muestra un botón `X` para limpiar el texto cuando hay contenido.
  final bool showClearButton;

  /// Solicita foco automáticamente al montarse.
  final bool autofocus;

  /// Número máximo de líneas visibles.
  final int? maxLines;

  /// Número mínimo de líneas visibles.
  final int? minLines;

  /// Límite máximo de caracteres.
  final int? maxLength;

  /// Tipo de teclado sugerido.
  final TextInputType? keyboardType;

  /// Acción principal del teclado.
  final TextInputAction? textInputAction;

  /// Formateadores de entrada aplicados al texto.
  final List<TextInputFormatter>? inputFormatters;

  /// Modo de validación automática dentro de un `Form`.
  final AutovalidateMode? autovalidateMode;

  /// Validador compatible con `Form`.
  final FormFieldValidator<String>? validator;

  /// Callback disparado al cambiar el texto.
  final ValueChanged<String>? onChanged;

  /// Callback disparado al enviar desde el teclado.
  final ValueChanged<String>? onSubmitted;

  /// Callback disparado al llamar `FormState.save()`.
  final FormFieldSetter<String>? onSaved;

  /// Callback disparado al tocar el campo.
  final VoidCallback? onTap;

  /// Callback adicional disparado al presionar el botón de limpiar.
  final VoidCallback? onClear;

  /// Ícono opcional al inicio del campo.
  final Widget? prefixIcon;

  /// Ícono personalizado opcional al final del campo.
  final Widget? suffixIcon;

  /// Sobrescrituras locales de estilo combinadas sobre el estilo base resuelto.
  final StratumTextFieldStyle? style;

  /// Estrategia personalizada que reemplaza la estrategia por defecto de
  /// [variant].
  final TextFieldStyleStrategy? styleStrategy;

  /// Etiqueta semántica opcional para lectores de pantalla.
  final String? semanticLabel;

  @override
  State<StratumTextField> createState() => _StratumTextFieldState();
}

class _StratumTextFieldState extends State<StratumTextField> {
  TextEditingController? _internalController;
  late bool _isObscured;
  late bool _hasText;

  TextEditingController get _effectiveController =>
      widget.controller ?? _internalController!;

  @override
  void initState() {
    super.initState();
    _isObscured = widget.obscureText;
    if (widget.controller == null) {
      _internalController = TextEditingController(text: widget.initialValue);
    }
    _hasText = _effectiveController.text.isNotEmpty;
    _effectiveController.addListener(_handleTextChanged);
  }

  @override
  void didUpdateWidget(covariant StratumTextField oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.obscureText != widget.obscureText) {
      _isObscured = widget.obscureText;
    }

    if (oldWidget.controller != widget.controller) {
      (oldWidget.controller ?? _internalController)
          ?.removeListener(_handleTextChanged);

      if (widget.controller == null && _internalController == null) {
        _internalController = TextEditingController(text: widget.initialValue);
      } else if (widget.controller != null && _internalController != null) {
        _internalController!.dispose();
        _internalController = null;
      }

      _effectiveController.addListener(_handleTextChanged);
      _hasText = _effectiveController.text.isNotEmpty;
    }
  }

  @override
  void dispose() {
    _effectiveController.removeListener(_handleTextChanged);
    _internalController?.dispose();
    super.dispose();
  }

  void _handleTextChanged() {
    final nextHasText = _effectiveController.text.isNotEmpty;
    if (nextHasText != _hasText) {
      setState(() => _hasText = nextHasText);
    }
  }

  void _toggleObscure() {
    setState(() => _isObscured = !_isObscured);
  }

  void _handleClear() {
    _effectiveController.clear();
    widget.onChanged?.call('');
    widget.onClear?.call();
  }

  @override
  Widget build(BuildContext context) {
    final theme = StratumTheme.of(context);
    final effectiveStatus =
        widget.errorText != null ? StratumStatus.error : widget.status;
    final strategy =
        widget.styleStrategy ?? TextFieldStrategyRegistry.resolve(widget.variant);
    final baseStyle = strategy.resolve(
      TextFieldStyleContext(
        theme: theme,
        size: widget.size,
        status: effectiveStatus,
      ),
    );
    final effectiveStyle = baseStyle.merge(widget.style);

    final fillColor = widget.enabled
        ? (effectiveStyle.fillColor ?? theme.colors.surface)
        : (effectiveStyle.disabledFillColor ?? theme.colors.disabledBackground);
    final borderColor = effectiveStyle.borderColor ?? theme.colors.outline;
    final focusedBorderColor =
        effectiveStyle.focusedBorderColor ?? theme.colors.primary;
    final errorBorderColor =
        effectiveStyle.errorBorderColor ?? theme.colors.destructive;
    final disabledBorderColor = effectiveStyle.disabledBorderColor ??
        theme.colors.outline.withValues(alpha: 0.5);
    final borderWidth = effectiveStyle.borderWidth ?? 1;
    final focusedBorderWidth = effectiveStyle.focusedBorderWidth ?? 1.5;
    final borderRadius = effectiveStyle.borderRadius ?? StratumRadius.borderMd;
    final contentPadding = effectiveStyle.contentPadding ??
        const EdgeInsets.symmetric(
          horizontal: StratumSpacing.lg - 2,
          vertical: StratumSpacing.md,
        );

    final iconColor = widget.enabled
        ? (effectiveStyle.iconColor ??
            theme.colors.onSurface.withValues(alpha: 0.6))
        : theme.colors.disabledForeground;
    final iconSize = effectiveStyle.iconSize ?? 20;

    final resolvedTextStyle =
        (effectiveStyle.textStyle ?? theme.typography.bodyMedium).copyWith(
      color: widget.enabled
          ? (effectiveStyle.textStyle?.color ?? theme.colors.onSurface)
          : theme.colors.disabledForeground,
    );
    final resolvedLabelStyle =
        (effectiveStyle.labelStyle ?? theme.typography.labelMedium).copyWith(
      color: widget.enabled
          ? (effectiveStyle.labelStyle?.color ?? theme.colors.onSurface)
          : theme.colors.disabledForeground,
    );

    OutlineInputBorder buildBorder(Color color, double width) {
      return OutlineInputBorder(
        borderRadius: borderRadius,
        borderSide: BorderSide(color: color, width: width),
      );
    }

    final hasSuffix = widget.showPasswordToggle ||
        (widget.showClearButton && _hasText && widget.enabled && !widget.readOnly) ||
        widget.suffixIcon != null;

    return Semantics(
      textField: true,
      enabled: widget.enabled,
      readOnly: widget.readOnly,
      label: widget.semanticLabel ?? widget.label ?? widget.hintText,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (widget.label != null)
            TextFieldLabel(
              label: widget.label!,
              style: resolvedLabelStyle,
              isRequired: widget.isRequired,
              requiredColor: theme.colors.destructive,
            ),
          TextFormField(
            controller: _effectiveController,
            focusNode: widget.focusNode,
            enabled: widget.enabled,
            readOnly: widget.readOnly,
            obscureText: _isObscured,
            autofocus: widget.autofocus,
            maxLines: _isObscured ? 1 : widget.maxLines,
            minLines: _isObscured ? 1 : widget.minLines,
            maxLength: widget.maxLength,
            keyboardType: widget.keyboardType,
            textInputAction: widget.textInputAction,
            inputFormatters: widget.inputFormatters,
            autovalidateMode: widget.autovalidateMode,
            validator: widget.validator,
            onChanged: widget.onChanged,
            onFieldSubmitted: widget.onSubmitted,
            onSaved: widget.onSaved,
            onTap: widget.onTap,
            style: resolvedTextStyle,
            cursorColor: effectiveStyle.cursorColor ?? theme.colors.primary,
            decoration: InputDecoration(
              filled: true,
              fillColor: fillColor,
              isDense: true,
              contentPadding: contentPadding,
              hintText: widget.hintText,
              hintStyle: effectiveStyle.hintStyle,
              helperText: widget.helperText,
              helperStyle: effectiveStyle.helperStyle,
              errorText: widget.errorText,
              errorStyle: effectiveStyle.errorStyle,
              prefixIcon: widget.prefixIcon != null
                  ? Padding(
                      padding: const EdgeInsets.only(
                        left: StratumSpacing.md,
                        right: StratumSpacing.sm,
                      ),
                      child: IconTheme.merge(
                        data: IconThemeData(color: iconColor, size: iconSize),
                        child: widget.prefixIcon!,
                      ),
                    )
                  : null,
              prefixIconConstraints: const BoxConstraints(
                minWidth: 0,
                minHeight: 0,
              ),
              suffixIcon: hasSuffix
                  ? TextFieldSuffix(
                      iconColor: iconColor,
                      iconSize: iconSize,
                      showPasswordToggle: widget.showPasswordToggle,
                      isObscured: _isObscured,
                      showClearButton:
                          widget.showClearButton && !widget.readOnly,
                      hasText: _hasText,
                      enabled: widget.enabled,
                      customSuffix: widget.suffixIcon,
                      onToggleObscure: _toggleObscure,
                      onClear: _handleClear,
                    )
                  : null,
              suffixIconConstraints: const BoxConstraints(
                minWidth: 0,
                minHeight: 0,
              ),
              enabledBorder: buildBorder(borderColor, borderWidth),
              focusedBorder:
                  buildBorder(focusedBorderColor, focusedBorderWidth),
              errorBorder: buildBorder(errorBorderColor, borderWidth),
              focusedErrorBorder:
                  buildBorder(errorBorderColor, focusedBorderWidth),
              disabledBorder: buildBorder(disabledBorderColor, borderWidth),
            ),
          ),
        ],
      ),
    );
  }
}
