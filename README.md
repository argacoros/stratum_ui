# Stratum UI

Librería de componentes UI personalizables y accesibles para Flutter, diseñada con **Clean Architecture**, principios **SOLID** y patrones de diseño componibles.

## Características

* **Cero configuración inicial:** funciona directamente al instalarse con paletas claro y oscuro automáticas según `Theme.of(context).brightness`.
* **Cascada de estilos en 3 niveles:** sobrescritura local por componente (`style`) > tema global opcional (`StratumThemeData`) > valores por defecto de la estrategia.
* **Extensible sin modificar la librería:** inyecta estrategias de estilo personalizadas (`ButtonStyleStrategy`, `DialogStyleStrategy`, `TextFieldStyleStrategy`) respetando el principio Abierto/Cerrado (OCP).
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

### 3. `StratumTextField`

Campo de texto integrado con `Form` (`validator`, `onSaved`, `autovalidateMode`). Tres constructores nombrados:

* **`.outlined`:** campo con borde, etiqueta, marca de obligatorio (`isRequired`), ayuda (`helperText`) y error (`errorText`).
* **`.password`:** texto oculto con botón integrado para mostrar/ocultar.
* **`.search`:** forma de píldora con botón de limpiar que aparece solo cuando hay texto.

Soporta 3 tamaños (`StratumSize`), estados semánticos (`StratumStatus`; `errorText != null` fuerza `error`), `style` local y `styleStrategy` propia (`TextFieldStyleStrategy`).

```dart
Form(
  key: formKey,
  child: Column(
    children: [
      StratumTextField.outlined(
        label: 'Correo',
        hintText: 'nombre@empresa.com',
        isRequired: true,
        prefixIcon: const Icon(Icons.mail_outline),
        validator: (value) =>
            (value == null || !value.contains('@')) ? 'Correo inválido' : null,
      ),
      const StratumTextField.password(label: 'Contraseña'),
      StratumTextField.search(
        onChanged: (query) => filter(query),
        onClear: () => filter(''),
      ),
    ],
  ),
);
```

> No se puede pasar `controller` e `initialValue` al mismo tiempo: en modo debug falla un `assert`.

---

## Arquitectura

El paquete aplica **Clean Architecture adaptada a una librería UI**: contratos y tokens separados del renderizado, y una única API pública.

```text
lib/
├── stratum_ui.dart                  # Barrel público: export ... show (único import para consumidores)
└── src/
    ├── core/                        # Núcleo compartido (no depende de ningún componente)
    │   ├── contracts/               # StratumSize, StratumStatus, StratumStyleResolver
    │   ├── theme/                   # StratumTheme, StratumThemeData (ThemeExtension)
    │   └── tokens/                  # Colores, tipografía, espaciado y radios
    └── components/
        ├── buttons/                 # domain/ · strategies/ · presentation/
        ├── dialogs/                 # domain/ · strategies/ · presentation/
        └── text_fields/             # domain/ · strategies/ · presentation/
```

Cada componente sigue las mismas capas, con dependencias en una sola dirección:

```mermaid
flowchart LR
    P["presentation/<br/>widget público + sub-widgets"] --> S["strategies/<br/>base Template Method,<br/>estrategias, registry"]
    S --> D["domain/<br/>contrato, contexto,<br/>estilo, variantes"]
    D --> C["core/<br/>tema, tokens, contratos"]
```

### Cascada de resolución de estilos

```mermaid
flowchart LR
    A["style local<br/>(parámetro)"] -- "campos null" --> B["StratumThemeData<br/>(tema global opcional)"]
    B -- "sin extensión" --> C["light() / dark()<br/>según brightness"]
    B --> D["Estrategia<br/>styleStrategy ?? Registry.resolve(variant)"]
    C --> D
```

### Vista general de clases

```mermaid
classDiagram
    direction TB
    class StratumStyleResolver~TInput, TStyle~
    <<interface>> StratumStyleResolver
    class ButtonStyleStrategy
    <<interface>> ButtonStyleStrategy
    class DialogStyleStrategy
    <<interface>> DialogStyleStrategy
    class TextFieldStyleStrategy
    <<interface>> TextFieldStyleStrategy
    class ButtonStrategyRegistry
    <<static>> ButtonStrategyRegistry
    class DialogStrategyRegistry
    <<static>> DialogStrategyRegistry
    class TextFieldStrategyRegistry
    <<static>> TextFieldStrategyRegistry
    class StratumButton
    class StratumDialog
    class StratumTextField
    class StratumTheme
    class StratumThemeData
    <<ThemeExtension>> StratumThemeData

    StratumStyleResolver <|.. ButtonStyleStrategy
    StratumStyleResolver <|.. DialogStyleStrategy
    StratumStyleResolver <|.. TextFieldStyleStrategy
    StratumButton o-- ButtonStyleStrategy : styleStrategy
    StratumDialog o-- DialogStyleStrategy : styleStrategy
    StratumTextField o-- TextFieldStyleStrategy : styleStrategy
    StratumButton ..> ButtonStrategyRegistry : fallback
    StratumDialog ..> DialogStrategyRegistry : fallback
    StratumTextField ..> TextFieldStrategyRegistry : fallback
    ButtonStrategyRegistry ..> ButtonStyleStrategy : devuelve
    DialogStrategyRegistry ..> DialogStyleStrategy : devuelve
    TextFieldStrategyRegistry ..> TextFieldStyleStrategy : devuelve
    StratumButton ..> StratumTheme
    StratumDialog ..> StratumTheme
    StratumTextField ..> StratumTheme
    StratumTheme ..> StratumThemeData
    StratumDialog ..> StratumButton : acciones
```

Diagramas completos (por paquete, C4, secuencia, estados): ver [Documentación](#documentación).

---

## Patrones de diseño implementados

El proyecto aplica patrones GoF de las **tres categorías**. Cada sección explica el problema, cómo está implementado (con el código real), el diagrama y su costo.

| Categoría | Patrón | Implementación |
| :--- | :--- | :--- |
| Creacional | [Factory Method (parametrizado)](#factory-method-parametrizado) | `ButtonStrategyRegistry.resolve(variant)` y equivalentes |
| Creacional | [Prototype](#prototype) | `copyWith` en tema, tokens y estilos |
| Estructural | [Facade](#facade) | `StratumDialog.show`, `StratumTheme.of` |
| Estructural | [Flyweight](#flyweight) | Instancias `static const` en `*StrategyRegistry` |
| Estructural | [Composite](#composite) | Árbol de `StratumDialog` que reutiliza `StratumButton` |
| Comportamiento | [Strategy](#strategy) | `ButtonStyleStrategy`, `DialogStyleStrategy`, `TextFieldStyleStrategy` |
| Comportamiento | [Template Method](#template-method) | `BaseButtonStyleStrategy`, `BaseDialogStyleStrategy`, `BaseTextFieldStyleStrategy` |

### Strategy

**Problema.** Cada componente necesita varias apariencias, y un tercero debe poder agregar las suyas sin modificar la librería.

**Implementación.** Un contrato genérico de un solo método, especializado por componente. El widget recibe la estrategia como dependencia opcional (`styleStrategy`).

```dart
// lib/src/core/contracts/style_resolver.dart
abstract interface class StratumStyleResolver<TInput, TStyle> {
  TStyle resolve(TInput input);
}

// lib/src/components/buttons/domain/button_style_strategy.dart
abstract interface class ButtonStyleStrategy
    implements StratumStyleResolver<ButtonStyleContext, StratumButtonStyle> {
  @override
  StratumButtonStyle resolve(ButtonStyleContext input);
}

// lib/src/components/buttons/presentation/stratum_button.dart (build)
final strategy = styleStrategy ?? ButtonStrategyRegistry.resolve(variant);
final baseStyle = strategy.resolve(
  ButtonStyleContext(theme: theme, size: size),
);
```

```mermaid
classDiagram
    direction LR
    class StratumButton {
        +ButtonStyleStrategy? styleStrategy
        +build(context) Widget
    }
    class ButtonStyleStrategy {
        <<interface>>
        +resolve(ButtonStyleContext input) StratumButtonStyle
    }
    class PrimaryButtonStrategy
    class OutlineButtonStrategy
    class GhostButtonStrategy
    class ClientStrategy["Estrategia del cliente"]
    StratumButton o-- ButtonStyleStrategy : Context
    ButtonStyleStrategy <|.. PrimaryButtonStrategy
    ButtonStyleStrategy <|.. OutlineButtonStrategy
    ButtonStyleStrategy <|.. GhostButtonStrategy
    ButtonStyleStrategy <|.. ClientStrategy
```

| Rol GoF | Clase |
| :--- | :--- |
| Strategy | `ButtonStyleStrategy`, `DialogStyleStrategy`, `TextFieldStyleStrategy` |
| ConcreteStrategy | `PrimaryButtonStrategy`, `SecondaryButtonStrategy`, `OutlineButtonStrategy`, `GhostButtonStrategy`, `DestructiveButtonStrategy`, `CenterDialogStrategy`, `CancelableDialogStrategy`, `OutlinedTextFieldStrategy`, `SearchTextFieldStrategy` |
| Context | `StratumButton`, `StratumDialog`, `StratumTextField` |

**Beneficio:** apariencias nuevas sin tocar el widget (OCP); el widget depende de una abstracción (DIP); las pruebas reemplazan la estrategia por una propia (`_CustomBrandStrategy` en `test/components/buttons/stratum_button_test.dart`). **Costo:** una clase por variante, y el consumidor debe conocer el parámetro `styleStrategy`.

### Template Method

**Problema.** Todas las variantes de un componente comparten las métricas por tamaño (padding, altura, íconos) y los colores por estado; solo cambia la "superficie".

**Implementación.** Una clase base `abstract base class` fija el algoritmo en `resolve()` y delega el paso variable a un método `@protected` abstracto.

```dart
// lib/src/components/buttons/strategies/base_button_style_strategy.dart
abstract base class BaseButtonStyleStrategy implements ButtonStyleStrategy {
  const BaseButtonStyleStrategy();

  @override
  StratumButtonStyle resolve(ButtonStyleContext input) {
    final sizeStyle = _resolveSizeMetrics(input.theme, input.size); // paso fijo
    final surfaceStyle = resolveSurfaceStyle(input.theme);          // paso variable
    return sizeStyle.merge(surfaceStyle);
  }

  @protected
  StratumButtonStyle resolveSurfaceStyle(StratumThemeData theme);
}

// lib/src/components/buttons/strategies/primary_button_strategy.dart
final class PrimaryButtonStrategy extends BaseButtonStyleStrategy {
  const PrimaryButtonStrategy();

  @override
  StratumButtonStyle resolveSurfaceStyle(StratumThemeData theme) {
    final colors = theme.colors;
    return StratumButtonStyle(
      backgroundColor: colors.primary,
      foregroundColor: colors.onPrimary,
      disabledBackgroundColor: colors.disabledBackground,
      disabledForegroundColor: colors.disabledForeground,
      elevation: 0,
    );
  }
}
```

```mermaid
classDiagram
    direction TB
    class BaseButtonStyleStrategy {
        <<abstract>>
        +resolve(ButtonStyleContext input) StratumButtonStyle
        #resolveSurfaceStyle(StratumThemeData theme)* StratumButtonStyle
        -_resolveSizeMetrics(theme, size) StratumButtonStyle
    }
    class PrimaryButtonStrategy {
        #resolveSurfaceStyle(theme) StratumButtonStyle
    }
    class DestructiveButtonStrategy {
        #resolveSurfaceStyle(theme) StratumButtonStyle
    }
    BaseButtonStyleStrategy <|-- PrimaryButtonStrategy
    BaseButtonStyleStrategy <|-- DestructiveButtonStrategy
    note for BaseButtonStyleStrategy "resolve():<br/>1. _resolveSizeMetrics()<br/>2. resolveSurfaceStyle() (paso variable)<br/>3. sizeStyle.merge(surface)"
```

Lo mismo ocurre en `BaseDialogStyleStrategy` (paso variable `resolveVariantStyle(theme)`) y `BaseTextFieldStyleStrategy` (`resolveVariantStyle(theme, status)`).

**Beneficio:** una variante nueva escribe un solo método; tamaños y colores por estado no se duplican. **Costo:** herencia rígida; quien necesite otro flujo implementa la interfaz `*StyleStrategy` directamente.

### Factory Method (parametrizado)

**Problema.** Cuando el cliente no inyecta una estrategia, el widget necesita una por defecto para su variante, pero no debe conocer las clases concretas.

**Implementación.** Cada componente tiene un registry interno con un método de fábrica parametrizado: recibe la variante y devuelve el producto a través de su interfaz. Es la variante *parameterized factory method* descrita por GoF.

```dart
// lib/src/components/buttons/strategies/button_strategy_registry.dart
abstract final class ButtonStrategyRegistry {
  static const _primary = PrimaryButtonStrategy();
  static const _secondary = SecondaryButtonStrategy();
  static const _outline = OutlineButtonStrategy();
  static const _ghost = GhostButtonStrategy();
  static const _destructive = DestructiveButtonStrategy();

  static ButtonStyleStrategy resolve(StratumButtonVariant variant) {
    return switch (variant) {
      StratumButtonVariant.primary => _primary,
      StratumButtonVariant.secondary => _secondary,
      StratumButtonVariant.outline => _outline,
      StratumButtonVariant.ghost => _ghost,
      StratumButtonVariant.destructive => _destructive,
    };
  }
}
```

```mermaid
classDiagram
    direction LR
    class ButtonStrategyRegistry {
        <<static>>
        +resolve(StratumButtonVariant variant)$ ButtonStyleStrategy
    }
    class ButtonStyleStrategy {
        <<interface>>
    }
    class PrimaryButtonStrategy
    class SecondaryButtonStrategy
    class OutlineButtonStrategy
    class GhostButtonStrategy
    class DestructiveButtonStrategy
    class StratumButton
    StratumButton ..> ButtonStrategyRegistry : resolve(variant)
    ButtonStrategyRegistry ..> ButtonStyleStrategy : Product
    ButtonStyleStrategy <|.. PrimaryButtonStrategy
    ButtonStyleStrategy <|.. SecondaryButtonStrategy
    ButtonStyleStrategy <|.. OutlineButtonStrategy
    ButtonStyleStrategy <|.. GhostButtonStrategy
    ButtonStyleStrategy <|.. DestructiveButtonStrategy
```

| Rol GoF | Clase |
| :--- | :--- |
| Creator (método parametrizado) | `ButtonStrategyRegistry`, `DialogStrategyRegistry`, `TextFieldStrategyRegistry` |
| Product | `ButtonStyleStrategy`, `DialogStyleStrategy`, `TextFieldStyleStrategy` |
| ConcreteProduct | Estrategias concretas de cada componente |
| Client | `StratumButton`, `StratumDialog`, `StratumTextField` |

**Beneficio:** la creación de estrategias por defecto está en un solo lugar por componente y el widget solo conoce la interfaz. Los registries no se exportan, así que pueden cambiar sin afectar al consumidor. **Costo:** el método es estático y el `switch` es cerrado; para cambiar la estrategia por defecto de una variante integrada hay que modificar el registry, y un tercero solo puede reemplazarla con `styleStrategy` en cada widget.

### Prototype

**Problema.** Las paletas y estilos tienen muchos campos (13 colores, 6 estilos de texto, 13–21 propiedades de estilo). Crear una variación desde cero sería repetitivo y frágil.

**Implementación.** Los objetos de configuración son inmutables y exponen `copyWith`, que clona el prototipo y reemplaza solo los campos indicados.

```dart
// Personalizar solo el color primario del tema claro
StratumThemeData.light(
  colors: const StratumColors.light().copyWith(
    primary: const Color(0xFF0F766E),
  ),
);
```

```mermaid
flowchart LR
    P["Prototipo<br/>StratumColors.light()"] -- "copyWith(primary: ...)" --> C["Clon<br/>13 colores, 1 reemplazado"]
    C --> T["StratumThemeData.light(colors: clon)"]
```

| Rol GoF | Clase |
| :--- | :--- |
| Prototype | `StratumThemeData`, `StratumColors`, `StratumTypography`, `StratumButtonStyle`, `StratumDialogStyle`, `StratumTextFieldStyle` |
| Operación de clonado | `copyWith(...)` |

**Beneficio:** variaciones de una configuración compleja sin conocer cómo se construyó la original. **Costo:** `copyWith` debe actualizarse con cada campo nuevo.

### Facade

**Problema.** Mostrar un diálogo requiere resolver el tema, elegir la estrategia, mezclar estilos, decidir si la barrera cierra el diálogo y llamar a `showDialog`.

**Implementación.** `StratumDialog.show` encapsula todo en una llamada. `StratumTheme.of` es otra fachada: oculta la búsqueda de la extensión y el *fallback* claro/oscuro.

```dart
// lib/src/components/dialogs/presentation/stratum_dialog.dart (resumido)
static Future<T?> show<T>(BuildContext context, { /* title, status, variant, ... */ }) {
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
    builder: (_) => StratumDialog(/* ... */),
  );
}
```

```mermaid
sequenceDiagram
    actor App as App cliente
    participant Show as StratumDialog.show (Facade)
    participant Sub as Subsistema
    App->>Show: show#lt;bool#gt;(context, title, status, ...)
    Show->>Sub: StratumTheme.of(context)
    Show->>Sub: styleStrategy ?? DialogStrategyRegistry.resolve(variant)
    Show->>Sub: strategy.resolve(...).merge(style)
    Show->>Sub: regla barrierDismissible por variante
    Show->>Sub: showDialog(...)
    Sub-->>Show: Future con el resultado
    Show-->>App: true / false / null
```

**Beneficio:** API mínima para el caso común. **Costo:** oculta opciones de `showDialog`; solo se exponen `barrierDismissible` y `useRootNavigator`.

### Flyweight

**Problema.** Cientos de botones con la misma variante crearían cientos de estrategias idénticas en cada `build`.

**Implementación.** Las estrategias son `const` y sin estado; cada registry guarda **una** instancia por variante (ver el código del [Factory Method](#factory-method-parametrizado)). El estado extrínseco (tema, tamaño, estado semántico) viaja en el `*StyleContext`.

```mermaid
flowchart LR
    B1["StratumButton #1<br/>primary, sm"] --> P(("PrimaryButtonStrategy<br/>instancia const única"))
    B2["StratumButton #2<br/>primary, md"] --> P
    B3["StratumButton #n<br/>primary, lg"] --> P
    X["estado extrínseco por llamada:<br/>ButtonStyleContext(theme, size)"] -.-> P
```

**Beneficio:** cero asignaciones de estrategias por `build`. **Costo:** obliga a estrategias inmutables y sin estado.

### Composite

**Implementación.** `StratumDialog` se compone de sub-widgets internos y **reutiliza `StratumButton`** para sus acciones; si `status == StratumStatus.error`, la acción principal usa la variante `destructive`.

```mermaid
flowchart TB
    D["StratumDialog"] --> H["DialogHeader<br/>(ícono, título, botón X)"]
    D --> T["Text (description)"]
    D --> C["content (Widget del cliente)"]
    D --> A["DialogActions"]
    A --> B1["StratumButton.outline"]
    A --> B2["StratumButton primary / destructive"]
    B1 --> BC1["ButtonContent"]
    B2 --> BC2["ButtonContent"]
```

**Beneficio:** las acciones heredan variantes, accesibilidad y tema del botón sin duplicar código; el cliente puede inyectar cualquier widget en `content` o `actions`. **Costo:** más archivos pequeños; el patrón lo provee Flutter, el diseño decide la descomposición.

### Patrones complementarios (no GoF)

| Patrón | Dónde | Para qué |
| :--- | :--- | :--- |
| Value Object (`copyWith` + `merge`) | `StratumButtonStyle`, `StratumDialogStyle`, `StratumTextFieldStyle`, `StratumColors`, `StratumTypography` | Estilos inmutables con igualdad por valor; `merge` implementa la cascada local > base. |
| ThemeExtension | `StratumThemeData` | Inyecta tokens en `ThemeData` con soporte de animación (`lerp`). |
| Named Constructors | `StratumButton.primary`, `StratumDialog.cancelable`, `StratumTextField.password`, etc. | Creación legible sin constructores telescópicos. |

---

## Documentación

| Documento | Contenido |
| :--- | :--- |
| [Casos de uso](docs/funcional/02-casos-de-uso.md) | Diagrama de casos de uso y criterios de aceptación enlazados a las pruebas. |
| [Arquitectura C4](docs/tecnica/02-arquitectura-c4.md) | Contexto, contenedores y componentes, con justificación de decisiones. |
| [Diagramas de clases](docs/tecnica/03-diagrama-de-clases.md) | Vista general y un diagrama por paquete (`core`, `buttons`, `dialogs`, `text_fields`). |
| [Diagramas de secuencia](docs/tecnica/04-diagramas-de-secuencia.md) | Render de `StratumButton`, `StratumDialog.show`, interacción con `StratumTextField`, extensión con estrategia propia. |
| [Patrones GoF](docs/tecnica/06-patrones-gof.md) | Roles GoF, beneficio y costo de cada patrón. |
| [Actividad y estados](docs/tecnica/08-diagramas-de-comportamiento.md) | Flujo de la cascada de estilos, estados de botón y campo de texto, guía de decisión de extensión. |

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
flutter test --coverage   # genera coverage/lcov.info
```

## Estado del proyecto (Roadmap)

- [x] `core/`: tokens, contratos y `StratumThemeData` (`ThemeExtension`) con pruebas.
- [x] `StratumButton`: variantes, estrategias, cascada de estilos, pruebas y app de ejemplo.
- [x] `StratumDialog`: variantes `center` y `cancelable`, estados semánticos, estrategias, fachada `show`, pruebas y ejemplos.
- [x] `StratumTextField`: constructores `outlined`, `password` y `search`, integración con `Form`, estrategias y pruebas.
- [ ] Documentación técnica completa en `docs/` (ADR, matriz SOLID/GRASP, ISO/IEC 25010).
- [ ] Versión `1.0.0`.

## Licencia

Consulta el archivo [LICENSE](LICENSE) para más detalles.
