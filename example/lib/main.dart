import 'package:flutter/material.dart';
import 'package:stratum_ui/stratum_ui.dart';

void main() {
  runApp(const StratumExampleApp());
}

/// Aplicación de ejemplo para probar los componentes de Stratum UI.
class StratumExampleApp extends StatefulWidget {
  /// Crea la aplicación de ejemplo.
  const StratumExampleApp({super.key});

  @override
  State<StratumExampleApp> createState() => _StratumExampleAppState();
}

class _StratumExampleAppState extends State<StratumExampleApp> {
  ThemeMode _themeMode = ThemeMode.light;

  void _toggleTheme() {
    setState(() {
      _themeMode =
          _themeMode == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Stratum UI - Ejemplo',
      debugShowCheckedModeBanner: false,
      themeMode: _themeMode,
      theme: ThemeData.light(useMaterial3: true),
      darkTheme: ThemeData.dark(useMaterial3: true),
      home: ButtonShowcasePage(
        isDarkMode: _themeMode == ThemeMode.dark,
        onToggleTheme: _toggleTheme,
      ),
    );
  }
}

/// Pantalla de demostración del componente [StratumButton].
class ButtonShowcasePage extends StatefulWidget {
  /// Crea la pantalla de demostración de botones.
  const ButtonShowcasePage({
    super.key,
    required this.isDarkMode,
    required this.onToggleTheme,
  });

  /// Indica si el tema oscuro está activo.
  final bool isDarkMode;

  /// Callback para alternar entre modo claro y oscuro.
  final VoidCallback onToggleTheme;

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
    return Scaffold(
      appBar: AppBar(
        title: const Text('Stratum UI · Botones'),
        actions: [
          IconButton(
            tooltip: widget.isDarkMode ? 'Modo claro' : 'Modo oscuro',
            onPressed: widget.onToggleTheme,
            icon: Icon(
              widget.isDarkMode ? Icons.light_mode : Icons.dark_mode,
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(StratumSpacing.lg),
        children: [
          const _SectionTitle('Variantes por defecto'),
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
          const _SectionTitle('Tamaños'),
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
          const _SectionTitle('Íconos y ancho completo'),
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
          const _SectionTitle('Estados (cargando y deshabilitado)'),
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
          const _SectionTitle('Personalización local (StratumButtonStyle)'),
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
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: StratumSpacing.sm),
      child: Text(
        text,
        style: Theme.of(context).textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w600,
            ),
      ),
    );
  }
}
