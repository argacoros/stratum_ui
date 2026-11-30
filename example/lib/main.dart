import 'package:flutter/material.dart';

import 'pages/button_showcase_page.dart';
import 'pages/dialog_showcase_page.dart';
import 'pages/text_field_showcase_page.dart';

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
      home: StratumShowcaseShell(
        isDarkMode: _themeMode == ThemeMode.dark,
        onToggleTheme: _toggleTheme,
      ),
    );
  }
}

/// Contenedor principal con navegación entre las pantallas de demostración.
class StratumShowcaseShell extends StatefulWidget {
  /// Crea el contenedor de navegación de la app de ejemplo.
  const StratumShowcaseShell({
    super.key,
    required this.isDarkMode,
    required this.onToggleTheme,
  });

  /// Indica si el tema oscuro está activo.
  final bool isDarkMode;

  /// Callback para alternar entre modo claro y oscuro.
  final VoidCallback onToggleTheme;

  @override
  State<StratumShowcaseShell> createState() => _StratumShowcaseShellState();
}

class _StratumShowcaseShellState extends State<StratumShowcaseShell> {
  int _selectedIndex = 0;

  static const _titles = [
    'Stratum UI · Botones',
    'Stratum UI · Diálogos',
    'Stratum UI · Campos de texto',
  ];

  static const _pages = [
    ButtonShowcasePage(),
    DialogShowcasePage(),
    TextFieldShowcasePage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_titles[_selectedIndex]),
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
      body: _pages[_selectedIndex],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (index) {
          setState(() => _selectedIndex = index);
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.smart_button_outlined),
            selectedIcon: Icon(Icons.smart_button),
            label: 'Botones',
          ),
          NavigationDestination(
            icon: Icon(Icons.chat_bubble_outline),
            selectedIcon: Icon(Icons.chat_bubble),
            label: 'Diálogos',
          ),
          NavigationDestination(
            icon: Icon(Icons.text_fields_outlined),
            selectedIcon: Icon(Icons.text_fields),
            label: 'Campos',
          ),
        ],
      ),
    );
  }
}
