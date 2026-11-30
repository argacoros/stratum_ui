import 'package:flutter/material.dart';
import 'package:stratum_ui/stratum_ui.dart';

import '../widgets/section_title.dart';

final class _SoftIndigoTextFieldStrategy extends BaseTextFieldStyleStrategy {
  const _SoftIndigoTextFieldStrategy();

  @override
  StratumTextFieldStyle resolveVariantStyle(
    StratumThemeData theme,
    StratumStatus status,
  ) {
    return StratumTextFieldStyle(
      fillColor: theme.colors.primary.withValues(alpha: 0.06),
      borderColor: theme.colors.primary.withValues(alpha: 0.35),
      focusedBorderColor: theme.colors.primary,
      borderRadius: BorderRadius.circular(14),
      borderWidth: 1.5,
      focusedBorderWidth: 2,
    );
  }
}

/// Vista de demostración del componente [StratumTextField].
class TextFieldShowcasePage extends StatefulWidget {
  /// Crea la vista de demostración de campos de texto.
  const TextFieldShowcasePage({super.key});

  @override
  State<TextFieldShowcasePage> createState() => _TextFieldShowcasePageState();
}

class _TextFieldShowcasePageState extends State<TextFieldShowcasePage> {
  final _formKey = GlobalKey<FormState>();
  String _searchQuery = '';

  void _showMessage(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      _showMessage('Formulario validado correctamente.');
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(StratumSpacing.lg),
      children: [
        const SectionTitle('Variantes y constructores'),
        const StratumTextField.outlined(
          label: 'Correo electrónico',
          isRequired: true,
          hintText: 'usuario@empresa.com',
          prefixIcon: Icon(Icons.email_outlined),
          keyboardType: TextInputType.emailAddress,
        ),
        const SizedBox(height: StratumSpacing.md),
        const StratumTextField.password(
          label: 'Contraseña',
          isRequired: true,
          hintText: 'Mínimo 8 caracteres',
          helperText: 'Usa letras, números y al menos un símbolo.',
        ),
        const SizedBox(height: StratumSpacing.md),
        StratumTextField.search(
          label: 'Búsqueda',
          hintText: 'Buscar componentes...',
          onChanged: (value) => setState(() => _searchQuery = value),
          onClear: () => _showMessage('Búsqueda limpiada.'),
        ),
        if (_searchQuery.isNotEmpty) ...[
          const SizedBox(height: StratumSpacing.xs),
          Text(
            'Buscando: "$_searchQuery"',
            style: Theme.of(context).textTheme.bodySmall,
          ),
        ],
        const SizedBox(height: StratumSpacing.xl),
        const SectionTitle('Tamaños (StratumSize)'),
        const StratumTextField.outlined(
          label: 'Pequeño (sm)',
          hintText: 'Entrada compacta',
          size: StratumSize.sm,
        ),
        const SizedBox(height: StratumSpacing.md),
        const StratumTextField.outlined(
          label: 'Mediano (md)',
          hintText: 'Entrada estándar',
          size: StratumSize.md,
        ),
        const SizedBox(height: StratumSpacing.md),
        const StratumTextField.outlined(
          label: 'Grande (lg)',
          hintText: 'Entrada destacada',
          size: StratumSize.lg,
        ),
        const SizedBox(height: StratumSpacing.xl),
        const SectionTitle('Estados semánticos (StratumStatus)'),
        const StratumTextField.outlined(
          label: 'Nombre de usuario',
          initialValue: 'stratum_dev',
          status: StratumStatus.success,
          helperText: 'Nombre de usuario disponible.',
          suffixIcon: Icon(Icons.check_circle_outline),
        ),
        const SizedBox(height: StratumSpacing.md),
        const StratumTextField.outlined(
          label: 'Alias público',
          initialValue: 'admin',
          status: StratumStatus.warning,
          helperText: 'Este alias es muy corto y poco descriptivo.',
          suffixIcon: Icon(Icons.warning_amber_rounded),
        ),
        const SizedBox(height: StratumSpacing.md),
        const StratumTextField.outlined(
          label: 'Código de verificación',
          initialValue: '123',
          errorText: 'El código debe tener 6 dígitos.',
          suffixIcon: Icon(Icons.error_outline),
        ),
        const SizedBox(height: StratumSpacing.xl),
        const SectionTitle('Validación con Form'),
        Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              StratumTextField.outlined(
                label: 'Nombre del proyecto',
                isRequired: true,
                hintText: 'Ej. stratum_ui',
                validator: (value) {
                  if (value == null || value.trim().length < 3) {
                    return 'Ingresa al menos 3 caracteres.';
                  }
                  return null;
                },
              ),
              const SizedBox(height: StratumSpacing.md),
              StratumButton.primary(
                label: 'Validar formulario',
                onPressed: _submitForm,
              ),
            ],
          ),
        ),
        const SizedBox(height: StratumSpacing.xl),
        const SectionTitle('Deshabilitado y solo lectura'),
        const StratumTextField.outlined(
          label: 'Deshabilitado',
          initialValue: 'No editable',
          enabled: false,
        ),
        const SizedBox(height: StratumSpacing.md),
        const StratumTextField.outlined(
          label: 'Solo lectura',
          initialValue: 'STRATUM-2026-KEY',
          readOnly: true,
          suffixIcon: Icon(Icons.copy_outlined),
        ),
        const SizedBox(height: StratumSpacing.xl),
        const SectionTitle('Personalización y extensibilidad'),
        const StratumTextField.outlined(
          label: 'Estilo local (StratumTextFieldStyle)',
          hintText: 'Bordes redondeados y acento teal',
          prefixIcon: Icon(Icons.auto_awesome),
          style: StratumTextFieldStyle(
            borderColor: Color(0xFF0F766E),
            focusedBorderColor: Color(0xFF0F766E),
            focusedBorderWidth: 2,
            borderRadius: BorderRadius.all(Radius.circular(18)),
            iconColor: Color(0xFF0F766E),
          ),
        ),
        const SizedBox(height: StratumSpacing.md),
        const StratumTextField(
          label: 'Estrategia propia (TextFieldStyleStrategy)',
          hintText: 'Inyectada sin modificar StratumTextField',
          prefixIcon: Icon(Icons.extension_outlined),
          styleStrategy: _SoftIndigoTextFieldStrategy(),
        ),
      ],
    );
  }
}
