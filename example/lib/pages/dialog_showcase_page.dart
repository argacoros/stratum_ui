import 'package:flutter/material.dart';
import 'package:stratum_ui/stratum_ui.dart';

import '../widgets/section_title.dart';

final class _AccentBorderDialogStrategy extends BaseDialogStyleStrategy {
  const _AccentBorderDialogStrategy();

  @override
  StratumDialogStyle resolveVariantStyle(StratumThemeData theme) {
    return StratumDialogStyle(
      borderColor: theme.colors.primary,
      borderWidth: 2,
      borderRadius: BorderRadius.circular(20),
      showCloseButton: true,
      textAlign: TextAlign.start,
      actionsAlignment: MainAxisAlignment.end,
      expandActions: false,
    );
  }
}

/// Vista de demostración del componente [StratumDialog].
class DialogShowcasePage extends StatefulWidget {
  /// Crea la vista de demostración de diálogos.
  const DialogShowcasePage({super.key});

  @override
  State<DialogShowcasePage> createState() => _DialogShowcasePageState();
}

class _DialogShowcasePageState extends State<DialogShowcasePage> {
  TextEditingController? _controller;

  @override
  void initState() {
    // TODO: implement initState
    _controller = TextEditingController();
    super.initState();
  }

  @override
  void dispose() {
    // TODO: implement dispose
    _controller?.dispose();
    _controller = null;
    super.dispose();
  }

  void _showMessage(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  Future<void> _openCenterDialog() async {
    final confirmed = await StratumDialog.show<bool>(
      context,
      variant: StratumDialogVariant.center,
      icon: const Icon(Icons.rocket_launch_outlined),
      title: 'Publicar nueva versión',
      description:
          'Se publicarán los cambios actuales para todos los usuarios activos.',
      secondaryActionLabel: 'Cancelar',
      primaryActionLabel: 'Publicar',
    );

    if (confirmed == true) {
      _showMessage('Versión publicada correctamente.');
    } else {
      _showMessage('Publicación cancelada.');
    }
  }

  Future<void> _openCancelableDialog() async {
    final confirmed = await StratumDialog.show<bool>(
      context,
      variant: StratumDialogVariant.cancelable,
      icon: const Icon(Icons.notifications_active_outlined),
      title: 'Activar notificaciones',
      description:
          'Recibe avisos en tiempo real cuando haya actualizaciones importantes.',
      secondaryActionLabel: 'Ahora no',
      primaryActionLabel: 'Activar',
    );

    if (confirmed == true) {
      _showMessage('Notificaciones activadas.');
    } else {
      _showMessage('Diálogo cerrado sin cambios.');
    }
  }

  Future<void> _openStatusDialog({
    required StratumStatus status,
    required IconData icon,
    required String title,
    required String description,
    required String primaryLabel,
    String? secondaryLabel,
  }) async {
    final confirmed = await StratumDialog.show<bool>(
      context,
      variant: StratumDialogVariant.center,
      status: status,
      icon: Icon(icon),
      title: title,
      description: description,
      secondaryActionLabel: secondaryLabel,
      primaryActionLabel: primaryLabel,
    );

    if (confirmed == true) {
      _showMessage('Acción confirmada: $title');
    }
  }

  Future<void> _openFormDialog() async {
    final controller = TextEditingController(text: 'stratum_ui_v1');

    final newName = await StratumDialog.show<String>(
      context,
      variant: StratumDialogVariant.cancelable,
      title: 'Renombrar proyecto',
      description: 'Ingresa un nombre único para identificar este proyecto.',
      content:
      StratumTextField.outlined(
        controller: _controller,
        hintText: 'Dialogo con formulario',
        onChanged: (value) {
          print(value);
        },
      )
      /*TextField(
        controller: controller,
        autofocus: true,
        decoration: const InputDecoration(
          labelText: 'Nombre del proyecto',
          border: OutlineInputBorder(),
        ),
      )*/
    ,
      secondaryActionLabel: 'Cancelar',
      onSecondaryAction: () => Navigator.of(context).pop(),
      primaryActionLabel: 'Guardar',
      onPrimaryAction: () => Navigator.of(context).pop(controller.text.trim()),
    );

    controller.dispose();

    if (newName != null && newName.isNotEmpty) {
      _showMessage('Proyecto renombrado a "$newName".');
    }
  }

  Future<void> _openCustomActionsDialog() async {
    final choice = await StratumDialog.show<String>(
      context,
      variant: StratumDialogVariant.cancelable,
      title: 'Cambios sin guardar',
      description: 'Elige cómo deseas proceder antes de salir del editor.',
      actions: [
        StratumButton.ghost(
          label: 'Descartar',
          size: StratumSize.sm,
          onPressed: () => Navigator.of(context).pop('descartar'),
        ),
        StratumButton.secondary(
          label: 'Borrador',
          size: StratumSize.sm,
          onPressed: () => Navigator.of(context).pop('borrador'),
        ),
        StratumButton.primary(
          label: 'Guardar',
          size: StratumSize.sm,
          onPressed: () => Navigator.of(context).pop('guardar'),
        ),
      ],
    );

    if (choice != null) {
      _showMessage('Opción seleccionada: $choice');
    }
  }

  Future<void> _openLocalStyleDialog() async {
    await StratumDialog.show<void>(
      context,
      variant: StratumDialogVariant.center,
      icon: const Icon(Icons.auto_awesome),
      title: 'Estilo personalizado',
      description:
          'Este diálogo sobrescribe colores, padding, borde y ancho máximo usando StratumDialogStyle.',
      primaryActionLabel: 'Entendido',
      style: const StratumDialogStyle(
        backgroundColor: Color(0xFF0F172A),
        borderColor: Color(0xFF14B8A6),
        borderWidth: 1.5,
        borderRadius: BorderRadius.all(Radius.circular(24)),
        maxWidth: 460,
        titleStyle: TextStyle(color: Colors.white),
        descriptionStyle: TextStyle(color: Color(0xFFCBD5E1)),
        iconColor: Color(0xFF2DD4BF),
        iconBackgroundColor: Color(0x262DD4BF),
      ),
    );
  }

  Future<void> _openCustomStrategyDialog() async {
    await StratumDialog.show<void>(
      context,
      styleStrategy: const _AccentBorderDialogStrategy(),
      icon: const Icon(Icons.extension_outlined),
      title: 'Estrategia personalizada',
      description:
          'Inyecta tu propia DialogStyleStrategy sin modificar StratumDialog (OCP/DIP).',
      primaryActionLabel: 'Genial',
    );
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
              label: 'Diálogo centrado',
              leadingIcon: const Icon(Icons.center_focus_strong_outlined),
              onPressed: _openCenterDialog,
            ),
            StratumButton.outline(
              label: 'Diálogo cancelable',
              leadingIcon: const Icon(Icons.close_fullscreen),
              onPressed: _openCancelableDialog,
            ),
          ],
        ),
        const SizedBox(height: StratumSpacing.xl),
        const SectionTitle('Estados semánticos (StratumStatus)'),
        Wrap(
          spacing: StratumSpacing.sm,
          runSpacing: StratumSpacing.sm,
          children: [
            StratumButton.secondary(
              label: 'Neutral',
              onPressed: () => _openStatusDialog(
                status: StratumStatus.neutral,
                icon: Icons.info_outline,
                title: 'Información general',
                description:
                    'El estado neutral utiliza el color primario del tema activo.',
                primaryLabel: 'Aceptar',
              ),
            ),
            StratumButton.secondary(
              label: 'Éxito',
              onPressed: () => _openStatusDialog(
                status: StratumStatus.success,
                icon: Icons.check_circle_outline,
                title: 'Pago completado',
                description:
                    'Tu suscripción se renovó correctamente y ya está activa.',
                primaryLabel: 'Continuar',
              ),
            ),
            StratumButton.secondary(
              label: 'Advertencia',
              onPressed: () => _openStatusDialog(
                status: StratumStatus.warning,
                icon: Icons.warning_amber_rounded,
                title: 'Espacio casi lleno',
                description:
                    'Has utilizado el 90% de tu cuota disponible de almacenamiento.',
                secondaryLabel: 'Más tarde',
                primaryLabel: 'Gestionar',
              ),
            ),
            StratumButton.destructive(
              label: 'Error / Destructivo',
              onPressed: () => _openStatusDialog(
                status: StratumStatus.error,
                icon: Icons.delete_outline,
                title: 'Eliminar proyecto',
                description:
                    'Esta acción es permanente y eliminará todos los archivos asociados.',
                secondaryLabel: 'Cancelar',
                primaryLabel: 'Eliminar',
              ),
            ),
          ],
        ),
        const SizedBox(height: StratumSpacing.xl),
        const SectionTitle('Contenido y acciones personalizadas'),
        Wrap(
          spacing: StratumSpacing.sm,
          runSpacing: StratumSpacing.sm,
          children: [
            StratumButton.primary(
              label: 'Con formulario',
              leadingIcon: const Icon(Icons.edit_outlined),
              onPressed: _openFormDialog,
            ),
            StratumButton.outline(
              label: 'Acciones personalizadas',
              leadingIcon: const Icon(Icons.tune),
              onPressed: _openCustomActionsDialog,
            ),
          ],
        ),
        const SizedBox(height: StratumSpacing.xl),
        const SectionTitle('Personalización y extensibilidad'),
        Wrap(
          spacing: StratumSpacing.sm,
          runSpacing: StratumSpacing.sm,
          children: [
            StratumButton.secondary(
              label: 'Estilo local (StratumDialogStyle)',
              leadingIcon: const Icon(Icons.palette_outlined),
              onPressed: _openLocalStyleDialog,
            ),
            StratumButton.outline(
              label: 'Estrategia propia',
              leadingIcon: const Icon(Icons.extension_outlined),
              onPressed: _openCustomStrategyDialog,
            ),
          ],
        ),
      ],
    );
  }
}
