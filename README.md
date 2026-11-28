# Stratum UI

Librería de componentes UI personalizables y accesibles para Flutter, diseñada con **Clean Architecture**, principios **SOLID** y patrones de diseño componibles.

## Características

* **Cero configuración inicial:** funciona directamente al instalarse con paletas claro y oscuro automáticas según `Theme.of(context).brightness`.
* **Cascada de estilos en 3 niveles:** sobrescritura local por componente (`style`) > tema global opcional (`StratumThemeData`) > valores por defecto de la estrategia.
* **Extensible sin modificar la librería:** inyecta estrategias de estilo personalizadas (`ButtonStyleStrategy`, `DialogStyleStrategy`) respetando el principio Abierto/Cerrado (OCP).
* **Tokens de diseño consistentes:** escalas inmutables de colores, tipografía, espaciado y radios compartidas entre componentes.
* **Accesibilidad integrada:** soporte de `Semantics` en botones, diálogos y controles de cierre.
* **Sin dependencias externas:** solo depende del SDK de Flutter.

---

## Requisitos

* **Dart SDK:** `^3.12.2`
* **Flutter:** `>=1.17.0`

## Instalación

Agrega `stratum_ui` a tu `pubspec.yaml` como dependencia Git o ruta local:

```yaml
dependencies:
  stratum_ui:
    git:
      url: https://github.com/argacoros/stratum_ui.git
      ref: dev
```

O de forma local (por ejemplo, desde un monorepo):

```yaml
dependencies:
  stratum_ui:
    path: ../stratum_ui
```

Luego importa el único punto de entrada público:

```dart
import 'package:stratum_ui/stratum_ui.dart';
```

---

## Tema y Tokens

### Uso sin configuración (automático)

No es obligatorio registrar un tema. `StratumTheme.of(context)` detecta el brillo activo de tu `MaterialApp` y aplica `StratumThemeData.light()` o `StratumThemeData.dark()` automáticamente.

### Personalización global con `StratumThemeData`

Registra `StratumThemeData` dentro de `ThemeData.extensions` para personalizar la paleta, la tipografía y el radio de borde de toda la aplicación:

```dart
MaterialApp(
  theme: ThemeData.light(useMaterial3: true).copyWith(
    extensions: [
      StratumThemeData.light(
        colors: const StratumColors.light().copyWith(
          primary: const Color(0xFF0F766E),
        ),
        defaultBorderRadius: StratumRadius.lg,
      ),
    ],
  ),
  darkTheme: ThemeData.dark(useMaterial3: true).copyWith(
    extensions: [
      const StratumThemeData.dark(),
    ],
  ),
  home: const MyHomePage(),
);
```

### Tokens y contratos disponibles

| Elemento | Descripción |
| :--- | :--- |
| `StratumColors` | Paleta semántica (`primary`, `secondary`, `surface`, `outline`, `destructive`, `success`, `warning`, estados deshabilitados) con presets `.light()` y `.dark()`. |
| `StratumTypography` | Escala tipográfica (`labelSmall`, `labelMedium`, `labelLarge`, `bodyMedium`, `titleMedium`, `titleLarge`) con preset `.defaults()`. |
| `StratumSpacing` | Escala de espaciado (`xs: 4`, `sm: 8`, `md: 12`, `lg: 16`, `xl: 24`, `xxl: 32`). |
| `StratumRadius` | Escala de radios (`sm: 6`, `md: 10`, `lg: 14`, `full: 999`) y constantes `BorderRadius` (`borderSm`, `borderMd`, `borderLg`, `borderFull`). |
| `StratumSize` | Escala de tamaños (`sm`, `md`, `lg`). |
| `StratumStatus` | Estados semánticos compartidos (`neutral`, `success`, `warning`, `error`). |

---

## Componentes

### 1. `StratumButton`

Soporta 5 variantes integradas mediante constructores nombrados (`primary`, `secondary`, `outline`, `ghost`, `destructive`), 3 tamaños (`StratumSize`), íconos (`leadingIcon`, `trailingIcon`), ancho completo (`isExpanded`), estado de carga (`isLoading`) y estado deshabilitado (`onPressed: null`).

```dart
// Variantes integradas
StratumButton.primary(
  label: 'Guardar',
  onPressed: () {},
);

StratumButton.secondary(
  label: 'Borrador',
  size: StratumSize.sm,
  onPressed: () {},
);

StratumButton.outline(
  label: 'Siguiente',
  trailingIcon: const Icon(Icons.arrow_forward),
  onPressed: () {},
);

StratumButton.ghost(
  label: 'Omitir',
  onPressed: () {},
);

StratumButton.destructive(
  label: 'Eliminar',
  isLoading: isDeleting,
  onPressed: () {},
);
```

#### Sobrescritura local con `StratumButtonStyle`

Solo necesitas especificar las propiedades que quieras cambiar; el resto se hereda del tema y la estrategia activa (incluyendo la fusión parcial de `TextStyle`):

```dart
StratumButton.primary(
  label: 'Acción destacada',
  leadingIcon: const Icon(Icons.auto_awesome),
  onPressed: () {},
  style: const StratumButtonStyle(
    backgroundColor: Color(0xFF0F766E),
    foregroundColor: Colors.white,
    padding: EdgeInsets.symmetric(horizontal: 24, vertical: 16),
    borderRadius: StratumRadius.borderFull,
    textStyle: TextStyle(fontWeight: FontWeight.w700),
  ),
);
```

#### Estrategia personalizada de botón (OCP / DIP)

Extiende `BaseButtonStyleStrategy` para heredar las métricas de tamaño y definir solo los tokens de superficie:

```dart
final class BrandGradientStyleStrategy extends BaseButtonStyleStrategy {
  const BrandGradientStyleStrategy();

  @override
  StratumButtonStyle resolveSurfaceStyle(StratumThemeData theme) {
    return StratumButtonStyle(
      backgroundColor: const Color(0xFF4F46E5),
      foregroundColor: Colors.white,
      disabledBackgroundColor: theme.colors.disabledBackground,
      disabledForegroundColor: theme.colors.disabledForeground,
      elevation: 2,
    );
  }
}

StratumButton(
  label: 'Plan Pro',
  styleStrategy: const BrandGradientStyleStrategy(),
  onPressed: () {},
);
```

---

### 2. `StratumDialog`

Soporta dos variantes integradas (`StratumDialogVariant.center` y `StratumDialogVariant.cancelable`), estados semánticos (`StratumStatus`), contenido personalizado (`content`), acciones integradas basadas en `StratumButton` o acciones totalmente personalizadas (`actions`).

* **`center`:** oculta el botón de cierre (`X`), centra el texto, expande los botones de acción y configura `barrierDismissible: false` por defecto en `StratumDialog.show`.
* **`cancelable`:** muestra botón de cierre (`X`) en el encabezado, alinea contenido al inicio y configura `barrierDismissible: true` por defecto en `StratumDialog.show`.
* Cuando `status == StratumStatus.error`, el botón de acción principal integrado cambia automáticamente a `StratumButtonVariant.destructive`.

```dart
// Diálogo de confirmación destructiva (centrado)
final confirmed = await StratumDialog.show<bool>(
  context,
  variant: StratumDialogVariant.center,
  status: StratumStatus.error,
  icon: const Icon(Icons.delete_outline),
  title: 'Eliminar elemento',
  description: 'Esta acción no se puede deshacer.',
  secondaryActionLabel: 'Cancelar',
  primaryActionLabel: 'Eliminar',
);

// Diálogo cancelable con contenido y estilo local
await StratumDialog.show<void>(
  context,
  variant: StratumDialogVariant.cancelable,
  status: StratumStatus.neutral,
  title: 'Renombrar archivo',
  content: const TextField(
    decoration: InputDecoration(hintText: 'Nuevo nombre'),
  ),
  secondaryActionLabel: 'Cancelar',
  primaryActionLabel: 'Guardar',
  onPrimaryAction: () => Navigator.of(context).pop(),
  style: const StratumDialogStyle(
    maxWidth: 480,
  ),
);
```

También puede instanciarse directamente como widget con `StratumDialog.center(...)` o `StratumDialog.cancelable(...)`, o extenderse mediante una estrategia propia que herede de `BaseDialogStyleStrategy`:

```dart
final class GlassDialogStrategy extends BaseDialogStyleStrategy {
  const GlassDialogStrategy();

  @override
  StratumDialogStyle resolveVariantStyle(StratumThemeData theme) {
    return StratumDialogStyle(
      backgroundColor: theme.colors.surface.withValues(alpha: 0.92),
      borderColor: theme.colors.primary.withValues(alpha: 0.4),
      borderWidth: 1.5,
      showCloseButton: true,
      textAlign: TextAlign.start,
    );
  }
}
```

---

## Arquitectura y Patrones de Diseño

El paquete aplica **Clean Architecture adaptada a una librería UI**, separando contratos y tokens del renderizado de widgets:

```text
lib/
├── stratum_ui.dart                              # Barrel público (único import para consumidores)
└── src/
    ├── core/                                    # Núcleo compartido del Design System
    │   ├── contracts/                           # StratumSize, StratumStatus, StratumStyleResolver
    │   ├── theme/                               # StratumTheme, StratumThemeData (ThemeExtension)
    │   ├── tokens/                              # Colores, tipografía, espaciado y radios
    │   └── core.dart
    └── components/
        ├── buttons/
        │   ├── domain/                          # ButtonStyleStrategy, ButtonStyleContext, StratumButtonStyle, Variant
        │   ├── strategies/                      # BaseButtonStyleStrategy, estrategias por variante, Registry
        │   ├── presentation/                    # StratumButton y widgets internos (ButtonContent)
        │   └── buttons.dart
        └── dialogs/
            ├── domain/                          # DialogStyleStrategy, DialogStyleContext, StratumDialogStyle, Variant
            ├── strategies/                      # BaseDialogStyleStrategy, Center/Cancelable, Registry
            ├── presentation/                    # StratumDialog y widgets internos (DialogHeader, DialogActions)
            └── dialogs.dart
```

### Cascada de resolución de estilos

```text
style local (parámetro) ──(si es null)──► StratumThemeData (global opcional) ──(si es null)──► Estrategia / Defaults
```

### Diagrama de clases

```mermaid
classDiagram
    %% ===== CORE =====
    class StratumStyleResolver~TInput, TStyle~ {
        <<interface>>
        +resolve(TInput input) TStyle
    }

    class StratumSize {
        <<enumeration>>
        sm
        md
        lg
    }

    class StratumStatus {
        <<enumeration>>
        neutral
        success
        warning
        error
    }

    class StratumTheme {
        +of(BuildContext context)$ StratumThemeData
    }

    class StratumThemeData {
        <<ThemeExtension>>
        +StratumColors colors
        +StratumTypography typography
        +double defaultBorderRadius
        +copyWith() StratumThemeData
        +lerp(other, double t) StratumThemeData
    }

    class StratumColors {
        +Color primary
        +Color secondary
        +Color surface
        +Color outline
        +Color destructive
        +Color success
        +Color warning
        +copyWith() StratumColors
        +lerp(a, b, double t)$ StratumColors
    }

    class StratumTypography {
        +TextStyle labelSmall
        +TextStyle labelMedium
        +TextStyle labelLarge
        +TextStyle bodyMedium
        +TextStyle titleMedium
        +TextStyle titleLarge
        +copyWith() StratumTypography
        +lerp(a, b, double t)$ StratumTypography
    }

    StratumTheme ..> StratumThemeData : resuelve
    StratumThemeData *-- StratumColors
    StratumThemeData *-- StratumTypography

    %% ===== BUTTONS =====
    class StratumButtonVariant {
        <<enumeration>>
        primary
        secondary
        outline
        ghost
        destructive
    }

    class ButtonStyleContext {
        +StratumThemeData theme
        +StratumSize size
    }

    class StratumButtonStyle {
        +Color backgroundColor
        +Color foregroundColor
        +Color borderColor
        +BorderRadiusGeometry borderRadius
        +EdgeInsetsGeometry padding
        +TextStyle textStyle
        +copyWith() StratumButtonStyle
        +merge(other) StratumButtonStyle
    }

    class ButtonStyleStrategy {
        <<interface>>
        +resolve(ButtonStyleContext input) StratumButtonStyle
    }

    class BaseButtonStyleStrategy {
        <<abstract>>
        +resolve(ButtonStyleContext input) StratumButtonStyle
        #resolveSurfaceStyle(StratumThemeData theme)* StratumButtonStyle
    }

    class PrimaryButtonStrategy
    class SecondaryButtonStrategy
    class OutlineButtonStrategy
    class GhostButtonStrategy
    class DestructiveButtonStrategy

    class ButtonStrategyRegistry {
        +resolve(StratumButtonVariant variant)$ ButtonStyleStrategy
    }

    class StratumButton {
        <<StatelessWidget>>
        +String label
        +VoidCallback onPressed
        +StratumButtonVariant variant
        +StratumSize size
        +StratumButtonStyle style
        +ButtonStyleStrategy styleStrategy
        +build(BuildContext context) Widget
    }

    class ButtonContent {
        <<StatelessWidget>>
        +build(BuildContext context) Widget
    }

    StratumStyleResolver <|.. ButtonStyleStrategy
    ButtonStyleStrategy <|.. BaseButtonStyleStrategy
    BaseButtonStyleStrategy <|-- PrimaryButtonStrategy
    BaseButtonStyleStrategy <|-- SecondaryButtonStrategy
    BaseButtonStyleStrategy <|-- OutlineButtonStrategy
    BaseButtonStyleStrategy <|-- GhostButtonStrategy
    BaseButtonStyleStrategy <|-- DestructiveButtonStrategy

    ButtonStyleContext --> StratumThemeData
    ButtonStyleContext --> StratumSize
    ButtonStyleStrategy ..> ButtonStyleContext
    ButtonStyleStrategy ..> StratumButtonStyle
    ButtonStrategyRegistry ..> StratumButtonVariant
    ButtonStrategyRegistry ..> ButtonStyleStrategy : retorna

    StratumButton --> StratumButtonVariant
    StratumButton --> StratumSize
    StratumButton --> StratumButtonStyle
    StratumButton --> ButtonStyleStrategy : opcional
    StratumButton ..> StratumTheme : consulta
    StratumButton ..> ButtonStrategyRegistry : fallback
    StratumButton *-- ButtonContent

    %% ===== DIALOGS =====
    class StratumDialogVariant {
        <<enumeration>>
        center
        cancelable
    }

    class DialogStyleContext {
        +StratumThemeData theme
        +StratumStatus status
    }

    class StratumDialogStyle {
        +Color backgroundColor
        +Color barrierColor
        +double maxWidth
        +bool showCloseButton
        +TextAlign textAlign
        +bool expandActions
        +copyWith() StratumDialogStyle
        +merge(other) StratumDialogStyle
    }

    class DialogStyleStrategy {
        <<interface>>
        +resolve(DialogStyleContext input) StratumDialogStyle
    }

    class BaseDialogStyleStrategy {
        <<abstract>>
        +resolve(DialogStyleContext input) StratumDialogStyle
        #resolveVariantStyle(StratumThemeData theme)* StratumDialogStyle
    }

    class CenterDialogStrategy
    class CancelableDialogStrategy

    class DialogStrategyRegistry {
        +resolve(StratumDialogVariant variant)$ DialogStyleStrategy
    }

    class StratumDialog {
        <<StatelessWidget>>
        +String title
        +String description
        +StratumDialogVariant variant
        +StratumStatus status
        +StratumDialogStyle style
        +DialogStyleStrategy styleStrategy
        +show(BuildContext context)$ Future
        +build(BuildContext context) Widget
    }

    class DialogHeader {
        <<StatelessWidget>>
        +build(BuildContext context) Widget
    }

    class DialogActions {
        <<StatelessWidget>>
        +build(BuildContext context) Widget
    }

    StratumStyleResolver <|.. DialogStyleStrategy
    DialogStyleStrategy <|.. BaseDialogStyleStrategy
    BaseDialogStyleStrategy <|-- CenterDialogStrategy
    BaseDialogStyleStrategy <|-- CancelableDialogStrategy

    DialogStyleContext --> StratumThemeData
    DialogStyleContext --> StratumStatus
    DialogStyleStrategy ..> DialogStyleContext
    DialogStyleStrategy ..> StratumDialogStyle
    DialogStrategyRegistry ..> StratumDialogVariant
    DialogStrategyRegistry ..> DialogStyleStrategy : retorna

    StratumDialog --> StratumDialogVariant
    StratumDialog --> StratumStatus
    StratumDialog --> StratumDialogStyle
    StratumDialog --> DialogStyleStrategy : opcional
    StratumDialog ..> StratumTheme : consulta
    StratumDialog ..> DialogStrategyRegistry : fallback
    StratumDialog ..> StratumButton : acciones integradas
    StratumDialog *-- DialogHeader
    StratumDialog *-- DialogActions
```

### Patrones aplicados

| Patrón | Implementación |
| :--- | :--- |
| **Strategy** | `StratumStyleResolver<TInput, TStyle>`, `ButtonStyleStrategy`, `DialogStyleStrategy` y sus implementaciones concretas. |
| **Template Method** | `BaseButtonStyleStrategy` y `BaseDialogStyleStrategy` encapsulan el flujo base de resolución y delegan las particularidades de cada variante a las subclases. |
| **Registry + Flyweight** | `ButtonStrategyRegistry` y `DialogStrategyRegistry` mapean variantes a instancias `static const` reutilizables. |
| **Value Object (`copyWith` + `merge`)** | `StratumButtonStyle`, `StratumDialogStyle`, `StratumColors` y `StratumTypography` evitan constructores telescópicos y permiten sobrescrituras parciales. |
| **Named Constructors** | `StratumButton.primary(...)`, `StratumDialog.cancelable(...)`, etc. |
| **Facade** | `StratumDialog.show(...)` y `StratumTheme.of(context)`. |
| **ThemeExtension** | `StratumThemeData` inyecta tokens inmutables en el árbol de widgets con soporte para `lerp`. |
| **Composición de Widgets** | Sub-widgets internos (`ButtonContent`, `DialogHeader`, `DialogActions`) y reutilización de `StratumButton` dentro de `StratumDialog`. |

---

## Aplicación de ejemplo

El directorio `example/` contiene una aplicación Flutter que demuestra variantes, tamaños, íconos, estados, modo claro/oscuro y personalización local:

```bash
cd example
flutter pub get
flutter run
```

## Pruebas y análisis estático

Desde la raíz del proyecto:

```bash
dart analyze --fatal-infos
flutter test
```

## Estado del proyecto (Roadmap)

- [x] `core/`: tokens, contratos y `StratumThemeData` (`ThemeExtension`) con pruebas.
- [x] `StratumButton`: variantes, estrategias, cascada de estilos, pruebas y app de ejemplo.
- [x] `StratumDialog`: variantes `center` y `cancelable`, estados semánticos, estrategias y fachada `show`.
- [ ] Pruebas unitarias/widget y ejemplos en `example/` para `StratumDialog`.
- [ ] `StratumTextField`: campos de texto con estilos por estrategia y validadores componibles (`CompositeValidator`).

## Licencia

Consulta el archivo [LICENSE](LICENSE) para más detalles.
