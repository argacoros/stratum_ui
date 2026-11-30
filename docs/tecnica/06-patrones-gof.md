# Patrones de diseño GoF

`stratum_ui` aplica patrones GoF de las tres categorías. Para cada uno se indica dónde está en el
código, qué rol GoF cumple cada clase, el beneficio que aporta y el costo que introduce.

## Resumen

| Categoría | Patrón | Dónde |
| :--- | :--- | :--- |
| Creacional | **Factory Method** (variante parametrizada) | `ButtonStrategyRegistry.resolve`, `DialogStrategyRegistry.resolve`, `TextFieldStrategyRegistry.resolve` |
| Creacional | **Prototype** | `copyWith` de `StratumThemeData`, `StratumColors`, `StratumTypography` y los `*Style` |
| Estructural | **Facade** | `StratumDialog.show`, `StratumTheme.of` |
| Estructural | **Flyweight** | Instancias `static const` en `*StrategyRegistry` |
| Estructural | **Composite** | Árbol de widgets de `StratumDialog` (incluye `StratumButton`) |
| Comportamiento | **Strategy** | `ButtonStyleStrategy`, `DialogStyleStrategy`, `TextFieldStyleStrategy` |
| Comportamiento | **Template Method** | `BaseButtonStyleStrategy`, `BaseDialogStyleStrategy`, `BaseTextFieldStyleStrategy` |

---

## Creacionales

### Factory Method (variante parametrizada)

GoF describe como variante del patrón el *factory method parametrizado*: un método que recibe un
identificador del tipo de producto y devuelve el objeto correspondiente a través de la interfaz del
producto. Es lo que hacen los registries: reciben la variante y devuelven un `*StyleStrategy`.

```mermaid
classDiagram
    direction LR
    class ButtonStrategyRegistry {
        <<static>>
        +resolve(StratumButtonVariant variant)$ ButtonStyleStrategy
    }
    class ButtonStyleStrategy {
        <<interface>>
        +resolve(ButtonStyleContext input) StratumButtonStyle
    }
    class PrimaryButtonStrategy
    class SecondaryButtonStrategy
    class OutlineButtonStrategy
    class GhostButtonStrategy
    class DestructiveButtonStrategy
    class StratumButton {
        +build(context) Widget
    }

    StratumButton ..> ButtonStrategyRegistry : resolve(variant)
    ButtonStrategyRegistry ..> ButtonStyleStrategy : devuelve Product
    ButtonStyleStrategy <|.. PrimaryButtonStrategy
    ButtonStyleStrategy <|.. SecondaryButtonStrategy
    ButtonStyleStrategy <|.. OutlineButtonStrategy
    ButtonStyleStrategy <|.. GhostButtonStrategy
    ButtonStyleStrategy <|.. DestructiveButtonStrategy
```

| Rol GoF | Clase |
| :--- | :--- |
| Creator (factory method parametrizado) | `ButtonStrategyRegistry`, `DialogStrategyRegistry`, `TextFieldStrategyRegistry` |
| Product | `ButtonStyleStrategy`, `DialogStyleStrategy`, `TextFieldStyleStrategy` |
| ConcreteProduct | `PrimaryButtonStrategy` … `CancelableDialogStrategy` … `SearchTextFieldStrategy` |
| Client | `StratumButton`, `StratumDialog`, `StratumTextField` (cuando `styleStrategy == null`) |

- **Beneficio:** el widget nunca nombra una estrategia concreta; solo pide "la de esta variante" y
  recibe la interfaz. La creación queda en un solo lugar por componente.
- **Costo y limitación:** el método es estático y el `switch` es cerrado. Un tercero no puede
  sobrescribirlo para cambiar la estrategia por defecto de una variante integrada; debe usar
  `styleStrategy` en cada widget. Agregar una variante integrada obliga a modificar el `enum` y el
  registry. Por ser estático, en sentido estricto está más cerca de una *Simple Factory* que del
  Factory Method clásico basado en subclases.

### Prototype

Los objetos de configuración son inmutables y se crean **a partir de uno existente**: `copyWith`
clona el prototipo y reemplaza solo los campos indicados.

```dart
// README — personalizar solo el color primario del tema claro
StratumThemeData.light(
  colors: const StratumColors.light().copyWith(
    primary: const Color(0xFF0F766E),
  ),
);
```

```mermaid
classDiagram
    direction LR
    class StratumThemeData {
        +copyWith(colors, typography, defaultBorderRadius) StratumThemeData
    }
    class StratumColors {
        +copyWith(...) StratumColors
    }
    class StratumButtonStyle {
        +copyWith(...) StratumButtonStyle
    }
    class Cliente
    Cliente ..> StratumColors : light().copyWith(primary)
    note for StratumColors "Prototype: clona la paleta completa<br/>y reemplaza solo los campos dados"
```

| Rol GoF | Clase |
| :--- | :--- |
| Prototype | `StratumThemeData`, `StratumColors`, `StratumTypography`, `StratumButtonStyle`, `StratumDialogStyle`, `StratumTextFieldStyle` |
| Operación `clone` | `copyWith(...)` |
| Client | App cliente, estrategias, `StratumThemeData.lerp` |

- **Beneficio:** crear una variación de una paleta o estilo complejo (13 colores, 6 estilos de texto)
  sin conocer cómo se construyó el original ni repetir todos los campos.
- **Costo:** `copyWith` debe mantenerse sincronizado con cada campo nuevo. Al ser una copia con
  modificaciones de objetos inmutables (idioma habitual en Dart/Flutter), algunos autores lo
  consideran una aplicación débil de Prototype; por eso se presenta junto con el Factory Method.

---

## Estructurales

### Facade

```mermaid
flowchart LR
    Client["App cliente"] -->|"StratumDialog.show(context, ...)"| Facade["StratumDialog.show"]
    Facade --> T["StratumTheme.of"]
    Facade --> R["styleStrategy ?? DialogStrategyRegistry.resolve"]
    Facade --> M["strategy.resolve + merge(style)"]
    Facade --> B["regla barrierDismissible"]
    Facade --> SD["showDialog (Flutter)"]
    SD --> W["StratumDialog widget"]
```

- **Dónde:** `StratumDialog.show` y `StratumTheme.of`.
- **Beneficio:** una llamada reemplaza cinco pasos; el cliente no conoce la resolución de estilos ni
  la regla de `barrierDismissible` por variante. `StratumTheme.of` oculta el *fallback* claro/oscuro.
- **Costo:** la fachada puede ocultar opciones de `showDialog`; se exponen solo `barrierDismissible`
  y `useRootNavigator`. Si se necesita otra, hay que agregar un parámetro.

### Flyweight

```mermaid
flowchart LR
    B1["StratumButton #1<br/>primary, sm"] --> P(("PrimaryButtonStrategy<br/>instancia const única"))
    B2["StratumButton #2<br/>primary, md"] --> P
    B3["StratumButton #n<br/>primary, lg"] --> P
    X["estado extrínseco por llamada:<br/>ButtonStyleContext(theme, size)"] -.-> P
```

- **Dónde:** `ButtonStrategyRegistry`, `DialogStrategyRegistry`, `TextFieldStrategyRegistry`.
- **Beneficio:** todas las instancias de un widget con la misma variante comparten **una** estrategia
  `const` sin estado. No se crean objetos en cada `build`.
- **Costo:** exige que las estrategias sean inmutables y sin estado (el estado extrínseco —tema,
  tamaño, estado semántico— viaja en `*StyleContext`).

### Composite

```mermaid
flowchart TB
    D["StratumDialog"] --> H["DialogHeader"]
    D --> T["Text (description)"]
    D --> C["content (Widget del cliente)"]
    D --> A["DialogActions"]
    A --> B1["StratumButton.outline"]
    A --> B2["StratumButton (primary / destructive)"]
    B1 --> BC1["ButtonContent"]
    B2 --> BC2["ButtonContent"]
```

- **Dónde:** composición de widgets (`Widget` es el *Component*, los sub-widgets son *Leaf* o *Composite*).
- **Beneficio:** el diálogo reutiliza `StratumButton` con sus variantes, accesibilidad y tema; el
  cliente puede inyectar cualquier `Widget` en `content` o `actions`.
- **Costo:** el patrón viene dado por Flutter; el diseño solo decide cómo descomponer. Más widgets
  pequeños implica más archivos.

---

## Comportamiento

### Strategy

```mermaid
classDiagram
    direction LR
    class StratumStyleResolver~TInput, TStyle~ {
        <<interface>>
        +resolve(TInput input) TStyle
    }
    class ButtonStyleStrategy {
        <<interface>>
        +resolve(ButtonStyleContext input) StratumButtonStyle
    }
    class PrimaryButtonStrategy
    class GhostButtonStrategy
    class CustomClientStrategy["Estrategia del cliente"]
    class StratumButton {
        +ButtonStyleStrategy? styleStrategy
    }
    StratumStyleResolver <|.. ButtonStyleStrategy
    ButtonStyleStrategy <|.. PrimaryButtonStrategy
    ButtonStyleStrategy <|.. GhostButtonStrategy
    ButtonStyleStrategy <|.. CustomClientStrategy
    StratumButton o-- ButtonStyleStrategy : Context
```

- **Dónde:** contrato genérico `StratumStyleResolver<TInput, TStyle>` y una interfaz por componente.
- **Beneficio:** el algoritmo de estilo cambia sin tocar el widget (OCP). Es el principal **punto de
  extensión** para terceros y la dependencia que las pruebas reemplazan con dobles.
- **Costo:** una clase por variante; el cliente debe conocer el parámetro `styleStrategy`.

### Template Method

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
        #resolveSurfaceStyle(StratumThemeData theme) StratumButtonStyle
    }
    class OutlineButtonStrategy {
        #resolveSurfaceStyle(StratumThemeData theme) StratumButtonStyle
    }
    BaseButtonStyleStrategy <|-- PrimaryButtonStrategy
    BaseButtonStyleStrategy <|-- OutlineButtonStrategy
    note for BaseButtonStyleStrategy "resolve():<br/>1. sizeStyle = _resolveSizeMetrics()<br/>2. surface = resolveSurfaceStyle() (paso variable)<br/>3. return sizeStyle.merge(surface)"
```

- **Dónde:** `BaseButtonStyleStrategy.resolve` → `resolveSurfaceStyle`; `BaseDialogStyleStrategy.resolve`
  → `resolveVariantStyle`; `BaseTextFieldStyleStrategy.resolve` → `resolveVariantStyle`.
- **Beneficio:** las métricas por tamaño y los colores por estado se escriben una vez; una variante
  nueva implementa un solo método.
- **Costo:** herencia rígida. Una estrategia que necesite otro flujo debe implementar la interfaz
  directamente (lo que sigue siendo posible por el contrato `*StyleStrategy`).

---

## Patrones no GoF también presentes

| Patrón | Dónde | Comentario |
| :--- | :--- | :--- |
| Value Object (`copyWith` + `merge`) | `StratumButtonStyle`, `StratumDialogStyle`, `StratumTextFieldStyle`, `StratumColors`, `StratumTypography` | Inmutables con igualdad por valor. `merge` implementa la cascada de estilos. |
| Registry | `*StrategyRegistry` | Mapea variante → instancia. Es interno (no se exporta). |
| Named Constructors | `StratumButton.primary`, `StratumTextField.password`, etc. | Idioma de Dart, no patrón GoF. |
| ThemeExtension | `StratumThemeData` en `ThemeData.extensions` | Mecanismo de Flutter para inyectar el tema (inversión de dependencias). |
