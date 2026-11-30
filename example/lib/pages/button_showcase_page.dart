import 'package:flutter/material.dart';
import 'package:stratum_ui/stratum_ui.dart';

import '../widgets/section_title.dart';

/// Vista de demostración del componente [StratumButton].
class ButtonShowcasePage extends StatefulWidget {
  /// Crea la vista de demostración de botones.
  const ButtonShowcasePage({super.key});

  @override
  State<ButtonShowcasePage> createState() => _ButtonShowcasePageState();
}

class _ButtonShowcasePageState extends State<ButtonShowcasePage> {
  bool _isSaving = false;

  void _showMessage(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  Future<void> _simulateAsyncAction() async {
    setState(() => _isSaving = true);
    await Future<void>.delayed(const Duration(milliseconds: 1500));
    if (!mounted) return;
    setState(() => _isSaving = false);
    _showMessage('Cambios guardados correctamente.');
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(StratumSpacing.lg),
      children: [
        const SectionTitle('Variantes por defecto'),
        Wrap(
          spacing: StratumSpacing.sm,
          runSpacing: StratumSpacing.sm,
          children: [
            StratumButton.primary(
              label: 'Primario',
              onPressed: () => _showMessage('Botón primario presionado'),
            ),
            StratumButton.secondary(
              label: 'Secundario',
              onPressed: () => _showMessage('Botón secundario presionado'),
            ),
            StratumButton.outline(
              label: 'Outline',
              onPressed: () => _showMessage('Botón outline presionado'),
            ),
            StratumButton.ghost(
              label: 'Ghost',
              onPressed: () => _showMessage('Botón ghost presionado'),
            ),
            StratumButton.destructive(
              label: 'Eliminar',
              onPressed: () => _showMessage('Botón destructivo presionado'),
            ),
          ],
        ),
        const SizedBox(height: StratumSpacing.xl),
        const SectionTitle('Tamaños'),
        Wrap(
          spacing: StratumSpacing.sm,
          runSpacing: StratumSpacing.sm,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            StratumButton.primary(
              label: 'Pequeño',
              size: StratumSize.sm,
              onPressed: () => _showMessage('Tamaño sm'),
            ),
            StratumButton.primary(
              label: 'Mediano',
              size: StratumSize.md,
              onPressed: () => _showMessage('Tamaño md'),
            ),
            StratumButton.primary(
              label: 'Grande',
              size: StratumSize.lg,
              onPressed: () => _showMessage('Tamaño lg'),
            ),
          ],
        ),
        const SizedBox(height: StratumSpacing.xl),
        const SectionTitle('Íconos y ancho completo'),
        Wrap(
          spacing: StratumSpacing.sm,
          runSpacing: StratumSpacing.sm,
          children: [
            StratumButton.primary(
              label: 'Descargar',
              leadingIcon: const Icon(Icons.download),
              onPressed: () => _showMessage('Iniciando descarga...'),
            ),
            StratumButton.outline(
              label: 'Siguiente',
              trailingIcon: const Icon(Icons.arrow_forward),
              onPressed: () => _showMessage('Avanzando al siguiente paso'),
            ),
          ],
        ),
        const SizedBox(height: StratumSpacing.md),
        StratumButton.primary(
          label: 'Continuar (ancho completo)',
          isExpanded: true,
          onPressed: () => _showMessage('Botón expandido presionado'),
        ),
        const SizedBox(height: StratumSpacing.xl),
        const SectionTitle('Estados (cargando y deshabilitado)'),
        Wrap(
          spacing: StratumSpacing.sm,
          runSpacing: StratumSpacing.sm,
          children: [
            StratumButton.primary(
              label: 'Guardar cambios',
              isLoading: _isSaving,
              onPressed: _simulateAsyncAction,
            ),
            const StratumButton.primary(
              label: 'Deshabilitado',
              onPressed: null,
            ),
            const StratumButton.outline(
              label: 'Outline deshabilitado',
              onPressed: null,
            ),
          ],
        ),
        const SizedBox(height: StratumSpacing.xl),
        const SectionTitle('Personalización local (StratumButtonStyle)'),
        StratumButton.primary(
          label: 'Botón personalizado',
          leadingIcon: const Icon(Icons.auto_awesome),
          onPressed: () => _showMessage('Estilo local aplicado'),
          style: const StratumButtonStyle(
            backgroundColor: Color(0xFF0F766E),
            foregroundColor: Colors.white,
            padding: EdgeInsets.symmetric(horizontal: 24, vertical: 16),
            borderRadius: StratumRadius.borderFull,
            textStyle: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.4,
            ),
          ),
        ),
      ],
    );
  }
}
