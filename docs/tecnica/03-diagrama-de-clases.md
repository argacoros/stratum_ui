# Diagramas de clases

Diagramas UML de clases de `stratum_ui`, escritos en Mermaid para versionarlos junto al código.
Los nombres de clases, atributos y métodos coinciden con `lib/`.

**Convenciones**

| Notación | Significado |
| :--- | :--- |
| `<<interface>>` | `abstract interface class` de Dart: solo se implementa. |
| `<<abstract>>` | `abstract base class`: se extiende, define un método abstracto (`*`). |
| `<<enumeration>>` | `enum` de Dart. |
| `<<static>>` | `abstract final class` con solo miembros estáticos (no se instancia). |
| `<<StatelessWidget>>`, `<<StatefulWidget>>`, `<<State>>`, `<<ThemeExtension>>` | Clase base de Flutter que extiende. |
| `$` | Miembro estático. |
| `#` | Miembro protegido (`@protected`). |
| `-` | Miembro privado de la librería (prefijo `_`). |
| `«interno»` | Clase que **no** se exporta en `lib/stratum_ui.dart`. |

Para no saturar los diagramas, en los estilos (`*Style`) se omiten `operator ==` y `hashCode`,
y en los widgets se muestran los atributos relevantes para el diseño, no todos los callbacks de Flutter.

---

## 1. Dependencias entre paquetes

Cada flecha significa "importa".

```mermaid
flowchart TB
    API["lib/stratum_ui.dart<br/>(API pública: export ... show)"]

    subgraph SRC["lib/src"]
        direction TB
        subgraph COMP["components"]
            direction LR
            BTN["buttons<br/>domain · strategies · presentation"]
            DLG["dialogs<br/>domain · strategies · presentation"]
            TXT["text_fields<br/>domain · strategies · presentation"]
        end
        CORE["core<br/>contracts · theme · tokens"]
    end

    API --> BTN
    API --> DLG
    API --> TXT
    API --> CORE

    DLG -- "presentation usa StratumButton" --> BTN
    BTN --> CORE
    DLG --> CORE
    TXT --> CORE
```

Dentro de cada componente la dependencia va en una sola dirección:
`presentation → strategies → domain → core`. `core` no depende de ningún componente.

---

## 2. Vista general de clases

Clases principales y sus relaciones, sin atributos.

```mermaid
classDiagram
    direction TB

    class StratumStyleResolver~TInput, TStyle~
    <<interface>> StratumStyleResolver
    class StratumTheme
    <<static>> StratumTheme
    class StratumThemeData
    <<ThemeExtension>> StratumThemeData

    class ButtonStyleStrategy
    <<interface>> ButtonStyleStrategy
    class BaseButtonStyleStrategy
    <<abstract>> BaseButtonStyleStrategy
    class ButtonStrategyRegistry
    <<static>> ButtonStrategyRegistry
    class StratumButton
    <<StatelessWidget>> StratumButton

    class DialogStyleStrategy
    <<interface>> DialogStyleStrategy
    class BaseDialogStyleStrategy
    <<abstract>> BaseDialogStyleStrategy
    class DialogStrategyRegistry
    <<static>> DialogStrategyRegistry
    class StratumDialog
    <<StatelessWidget>> StratumDialog

    class TextFieldStyleStrategy
    <<interface>> TextFieldStyleStrategy
    class BaseTextFieldStyleStrategy
    <<abstract>> BaseTextFieldStyleStrategy
    class TextFieldStrategyRegistry
    <<static>> TextFieldStrategyRegistry
    class StratumTextField
    <<StatefulWidget>> StratumTextField

    StratumStyleResolver <|.. ButtonStyleStrategy
    StratumStyleResolver <|.. DialogStyleStrategy
    StratumStyleResolver <|.. TextFieldStyleStrategy

    ButtonStyleStrategy <|.. BaseButtonStyleStrategy
    DialogStyleStrategy <|.. BaseDialogStyleStrategy
    TextFieldStyleStrategy <|.. BaseTextFieldStyleStrategy

    ButtonStrategyRegistry ..> ButtonStyleStrategy : devuelve
    DialogStrategyRegistry ..> DialogStyleStrategy : devuelve
    TextFieldStrategyRegistry ..> TextFieldStyleStrategy : devuelve

    StratumButton o-- ButtonStyleStrategy : styleStrategy (opcional)
    StratumDialog o-- DialogStyleStrategy : styleStrategy (opcional)
    StratumTextField o-- TextFieldStyleStrategy : styleStrategy (opcional)

    StratumButton ..> ButtonStrategyRegistry : fallback por variant
    StratumDialog ..> DialogStrategyRegistry : fallback por variant
    StratumTextField ..> TextFieldStrategyRegistry : fallback por variant

    StratumButton ..> StratumTheme : of(context)
    StratumDialog ..> StratumTheme : of(context)
    StratumTextField ..> StratumTheme : of(context)
    StratumTheme ..> StratumThemeData : devuelve

    StratumDialog ..> StratumButton : acciones integradas
```

---

## 3. Paquete `core`

`lib/src/core/` — contratos, tema y tokens compartidos por todos los componentes.

```mermaid
classDiagram
    direction LR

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
        <<static>>
        +of(BuildContext context)$ StratumThemeData
    }

    class StratumThemeData {
        <<ThemeExtension>>
        +StratumColors colors
        +StratumTypography typography
        +double defaultBorderRadius
        +StratumThemeData(colors, typography, defaultBorderRadius)
        +light(colors, typography, defaultBorderRadius)$ StratumThemeData
        +dark(colors, typography, defaultBorderRadius)$ StratumThemeData
        +copyWith(colors, typography, defaultBorderRadius) StratumThemeData
        +lerp(ThemeExtension other, double t) StratumThemeData
    }

    class StratumColors {
        +Color primary
        +Color onPrimary
        +Color secondary
        +Color onSecondary
        +Color surface
        +Color onSurface
        +Color outline
        +Color destructive
        +Color onDestructive
        +Color disabledBackground
        +Color disabledForeground
        +Color success
        +Color warning
        +light()$ StratumColors
        +dark()$ StratumColors
        +copyWith(...) StratumColors
        +lerp(StratumColors a, StratumColors b, double t)$ StratumColors
    }

    class StratumTypography {
        +TextStyle labelSmall
        +TextStyle labelMedium
        +TextStyle labelLarge
        +TextStyle bodyMedium
        +TextStyle titleMedium
        +TextStyle titleLarge
        +defaults()$ StratumTypography
        +copyWith(...) StratumTypography
        +lerp(StratumTypography a, StratumTypography b, double t)$ StratumTypography
    }

    class StratumSpacing {
        <<static>>
        +double xs = 4$
        +double sm = 8$
        +double md = 12$
        +double lg = 16$
        +double xl = 24$
        +double xxl = 32$
    }

    class StratumRadius {
        <<static>>
        +double sm = 6$
        +double md = 10$
        +double lg = 14$
        +double full = 999$
        +BorderRadius borderSm$
        +BorderRadius borderMd$
        +BorderRadius borderLg$
        +BorderRadius borderFull$
    }

    StratumTheme ..> StratumThemeData : devuelve extensión o light()/dark()
    StratumThemeData *-- StratumColors
    StratumThemeData *-- StratumTypography
    StratumThemeData ..> StratumRadius : valor por defecto
```

`StratumThemeData.light` y `.dark` son constructores nombrados `const` en el código; se dibujan como
miembros estáticos porque UML no tiene notación propia para constructores nombrados.

---

## 4. Paquete `components/buttons`

```mermaid
classDiagram
    direction TB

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
        +Color? backgroundColor
        +Color? foregroundColor
        +Color? disabledBackgroundColor
        +Color? disabledForegroundColor
        +Color? borderColor
        +double? borderWidth
        +BorderRadiusGeometry? borderRadius
        +EdgeInsetsGeometry? padding
        +TextStyle? textStyle
        +double? minHeight
        +double? iconSize
        +double? iconSpacing
        +double? elevation
        +copyWith(...) StratumButtonStyle
        +merge(StratumButtonStyle? other) StratumButtonStyle
    }

    class ButtonStyleStrategy {
        <<interface>>
        +resolve(ButtonStyleContext input) StratumButtonStyle
    }

    class BaseButtonStyleStrategy {
        <<abstract>>
        +resolve(ButtonStyleContext input) StratumButtonStyle
        #resolveSurfaceStyle(StratumThemeData theme)* StratumButtonStyle
        -_resolveSizeMetrics(StratumThemeData theme, StratumSize size) StratumButtonStyle
    }

    class PrimaryButtonStrategy {
        #resolveSurfaceStyle(StratumThemeData theme) StratumButtonStyle
    }
    class SecondaryButtonStrategy {
        #resolveSurfaceStyle(StratumThemeData theme) StratumButtonStyle
    }
    class OutlineButtonStrategy {
        #resolveSurfaceStyle(StratumThemeData theme) StratumButtonStyle
    }
    class GhostButtonStrategy {
        #resolveSurfaceStyle(StratumThemeData theme) StratumButtonStyle
    }
    class DestructiveButtonStrategy {
        #resolveSurfaceStyle(StratumThemeData theme) StratumButtonStyle
    }

    class ButtonStrategyRegistry {
        <<static>>
        -PrimaryButtonStrategy _primary$
        -SecondaryButtonStrategy _secondary$
        -OutlineButtonStrategy _outline$
        -GhostButtonStrategy _ghost$
        -DestructiveButtonStrategy _destructive$
        +resolve(StratumButtonVariant variant)$ ButtonStyleStrategy
    }

    class StratumButton {
        <<StatelessWidget>>
        +String label
        +VoidCallback? onPressed
        +StratumButtonVariant variant
        +StratumSize size
        +bool isLoading
        +bool isExpanded
        +Widget? leadingIcon
        +Widget? trailingIcon
        +StratumButtonStyle? style
        +ButtonStyleStrategy? styleStrategy
        +String? semanticLabel
        +primary(...)$ StratumButton
        +secondary(...)$ StratumButton
        +outline(...)$ StratumButton
        +ghost(...)$ StratumButton
        +destructive(...)$ StratumButton
        +build(BuildContext context) Widget
    }

    class ButtonContent {
        <<StatelessWidget>>
        +String label
        +Color foregroundColor
        +double iconSize
        +double iconSpacing
        +bool isLoading
        +Widget? leadingIcon
        +Widget? trailingIcon
        +build(BuildContext context) Widget
    }

    StratumStyleResolver <|.. ButtonStyleStrategy
    ButtonStyleStrategy <|.. BaseButtonStyleStrategy
    BaseButtonStyleStrategy <|-- PrimaryButtonStrategy
    BaseButtonStyleStrategy <|-- SecondaryButtonStrategy
    BaseButtonStyleStrategy <|-- OutlineButtonStrategy
    BaseButtonStyleStrategy <|-- GhostButtonStrategy
    BaseButtonStyleStrategy <|-- DestructiveButtonStrategy

    ButtonStyleStrategy ..> ButtonStyleContext : recibe
    ButtonStyleStrategy ..> StratumButtonStyle : devuelve
    ButtonStyleContext --> StratumThemeData
    ButtonStyleContext --> StratumSize

    ButtonStrategyRegistry --> PrimaryButtonStrategy
    ButtonStrategyRegistry --> SecondaryButtonStrategy
    ButtonStrategyRegistry --> OutlineButtonStrategy
    ButtonStrategyRegistry --> GhostButtonStrategy
    ButtonStrategyRegistry --> DestructiveButtonStrategy
    ButtonStrategyRegistry ..> StratumButtonVariant

    StratumButton --> StratumButtonVariant
    StratumButton --> StratumSize
    StratumButton o-- StratumButtonStyle : style (opcional)
    StratumButton o-- ButtonStyleStrategy : styleStrategy (opcional)
    StratumButton ..> ButtonStrategyRegistry : fallback resolve(variant)
    StratumButton ..> StratumTheme : of(context)
    StratumButton *-- ButtonContent : «interno»
```

Exportado en la API pública: todo excepto `ButtonStrategyRegistry` y `ButtonContent`.

---

## 5. Paquete `components/dialogs`

```mermaid
classDiagram
    direction TB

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
        +Color? backgroundColor
        +Color? barrierColor
        +Color? borderColor
        +double? borderWidth
        +BorderRadiusGeometry? borderRadius
        +double? elevation
        +EdgeInsetsGeometry? padding
        +EdgeInsets? insetPadding
        +double? maxWidth
        +double? contentSpacing
        +double? actionsSpacing
        +TextStyle? titleStyle
        +TextStyle? descriptionStyle
        +Color? iconColor
        +Color? iconBackgroundColor
        +double? iconSize
        +Color? closeIconColor
        +bool? showCloseButton
        +TextAlign? textAlign
        +MainAxisAlignment? actionsAlignment
        +bool? expandActions
        +copyWith(...) StratumDialogStyle
        +merge(StratumDialogStyle? other) StratumDialogStyle
    }

    class DialogStyleStrategy {
        <<interface>>
        +resolve(DialogStyleContext input) StratumDialogStyle
    }

    class BaseDialogStyleStrategy {
        <<abstract>>
        +resolve(DialogStyleContext input) StratumDialogStyle
        #resolveVariantStyle(StratumThemeData theme)* StratumDialogStyle
        -_resolveBaseStyle(StratumThemeData theme, StratumStatus status) StratumDialogStyle
        -_resolveStatusColor(StratumThemeData theme, StratumStatus status) Color
    }

    class CenterDialogStrategy {
        #resolveVariantStyle(StratumThemeData theme) StratumDialogStyle
    }
    class CancelableDialogStrategy {
        #resolveVariantStyle(StratumThemeData theme) StratumDialogStyle
    }

    class DialogStrategyRegistry {
        <<static>>
        -CenterDialogStrategy _center$
        -CancelableDialogStrategy _cancelable$
        +resolve(StratumDialogVariant variant)$ DialogStyleStrategy
    }

    class StratumDialog {
        <<StatelessWidget>>
        +String? title
        +String? description
        +Widget? content
        +Widget? icon
        +StratumDialogVariant variant
        +StratumStatus status
        +String? primaryActionLabel
        +VoidCallback? onPrimaryAction
        +String? secondaryActionLabel
        +VoidCallback? onSecondaryAction
        +List~Widget~? actions
        +VoidCallback? onClose
        +StratumDialogStyle? style
        +DialogStyleStrategy? styleStrategy
        +String? semanticLabel
        +center(...)$ StratumDialog
        +cancelable(...)$ StratumDialog
        +show(BuildContext context, ...)$ Future~T?~
        +build(BuildContext context) Widget
        -_buildResolvedActions(BuildContext context, bool expandActions) List~Widget~
    }

    class DialogHeader {
        <<StatelessWidget>>
        +String? title
        +TextStyle titleStyle
        +TextAlign textAlign
        +bool showCloseButton
        +Widget? icon
        +Color iconColor
        +Color iconBackgroundColor
        +double iconSize
        +Color closeIconColor
        +VoidCallback? onClose
        +build(BuildContext context) Widget
    }

    class DialogActions {
        <<StatelessWidget>>
        +List~Widget~ actions
        +MainAxisAlignment alignment
        +double spacing
        +bool expandActions
        +build(BuildContext context) Widget
    }

    StratumStyleResolver <|.. DialogStyleStrategy
    DialogStyleStrategy <|.. BaseDialogStyleStrategy
    BaseDialogStyleStrategy <|-- CenterDialogStrategy
    BaseDialogStyleStrategy <|-- CancelableDialogStrategy

    DialogStyleStrategy ..> DialogStyleContext : recibe
    DialogStyleStrategy ..> StratumDialogStyle : devuelve
    DialogStyleContext --> StratumThemeData
    DialogStyleContext --> StratumStatus

    DialogStrategyRegistry --> CenterDialogStrategy
    DialogStrategyRegistry --> CancelableDialogStrategy

    StratumDialog --> StratumDialogVariant
    StratumDialog --> StratumStatus
    StratumDialog o-- StratumDialogStyle : style (opcional)
    StratumDialog o-- DialogStyleStrategy : styleStrategy (opcional)
    StratumDialog ..> DialogStrategyRegistry : fallback resolve(variant)
    StratumDialog ..> StratumTheme : of(context)
    StratumDialog *-- DialogHeader : «interno»
    StratumDialog *-- DialogActions : «interno»
    StratumDialog ..> StratumButton : crea acciones integradas
    StratumDialog ..> StratumButtonVariant : destructive si status es error
```

Exportado en la API pública: todo excepto `DialogStrategyRegistry`, `DialogHeader` y `DialogActions`.

---

## 6. Paquete `components/text_fields`

```mermaid
classDiagram
    direction TB

    class StratumTextFieldVariant {
        <<enumeration>>
        outlined
        search
    }

    class TextFieldStyleContext {
        +StratumThemeData theme
        +StratumSize size
        +StratumStatus status
    }

    class StratumTextFieldStyle {
        +Color? fillColor
        +Color? disabledFillColor
        +Color? borderColor
        +Color? focusedBorderColor
        +Color? errorBorderColor
        +Color? disabledBorderColor
        +double? borderWidth
        +double? focusedBorderWidth
        +BorderRadius? borderRadius
        +EdgeInsetsGeometry? contentPadding
        +TextStyle? textStyle
        +TextStyle? hintStyle
        +TextStyle? labelStyle
        +TextStyle? helperStyle
        +TextStyle? errorStyle
        +Color? iconColor
        +double? iconSize
        +Color? cursorColor
        +copyWith(...) StratumTextFieldStyle
        +merge(StratumTextFieldStyle? other) StratumTextFieldStyle
    }

    class TextFieldStyleStrategy {
        <<interface>>
        +resolve(TextFieldStyleContext input) StratumTextFieldStyle
    }

    class BaseTextFieldStyleStrategy {
        <<abstract>>
        +resolve(TextFieldStyleContext input) StratumTextFieldStyle
        #resolveVariantStyle(StratumThemeData theme, StratumStatus status)* StratumTextFieldStyle
        -_resolveBaseStyle(StratumThemeData theme, StratumSize size, StratumStatus status) StratumTextFieldStyle
        -_resolveSizeMetrics(StratumThemeData theme, StratumSize size) StratumTextFieldStyle
        -_resolveStatusColor(StratumThemeData theme, StratumStatus status) Color
    }

    class OutlinedTextFieldStrategy {
        #resolveVariantStyle(StratumThemeData theme, StratumStatus status) StratumTextFieldStyle
    }
    class SearchTextFieldStrategy {
        #resolveVariantStyle(StratumThemeData theme, StratumStatus status) StratumTextFieldStyle
    }

    class TextFieldStrategyRegistry {
        <<static>>
        -OutlinedTextFieldStrategy _outlined$
        -SearchTextFieldStrategy _search$
        +resolve(StratumTextFieldVariant variant)$ TextFieldStyleStrategy
    }

    class StratumTextField {
        <<StatefulWidget>>
        +TextEditingController? controller
        +FocusNode? focusNode
        +String? initialValue
        +String? label
        +String? hintText
        +String? helperText
        +String? errorText
        +StratumTextFieldVariant variant
        +StratumSize size
        +StratumStatus status
        +bool enabled
        +bool readOnly
        +bool isRequired
        +bool obscureText
        +bool showPasswordToggle
        +bool showClearButton
        +FormFieldValidator~String~? validator
        +ValueChanged~String~? onChanged
        +VoidCallback? onClear
        +Widget? prefixIcon
        +Widget? suffixIcon
        +StratumTextFieldStyle? style
        +TextFieldStyleStrategy? styleStrategy
        +String? semanticLabel
        +outlined(...)$ StratumTextField
        +password(...)$ StratumTextField
        +search(...)$ StratumTextField
        +createState() State
    }

    class _StratumTextFieldState {
        <<State>>
        -TextEditingController? _internalController
        -bool _isObscured
        -bool _hasText
        -TextEditingController _effectiveController
        +initState() void
        +didUpdateWidget(StratumTextField oldWidget) void
        +dispose() void
        -_handleTextChanged() void
        -_toggleObscure() void
        -_handleClear() void
        +build(BuildContext context) Widget
    }

    class TextFieldLabel {
        <<StatelessWidget>>
        +String label
        +TextStyle style
        +bool isRequired
        +Color requiredColor
        +build(BuildContext context) Widget
    }

    class TextFieldSuffix {
        <<StatelessWidget>>
        +Color iconColor
        +double iconSize
        +bool showPasswordToggle
        +bool isObscured
        +bool showClearButton
        +bool hasText
        +bool enabled
        +Widget? customSuffix
        +VoidCallback onToggleObscure
        +VoidCallback onClear
        +build(BuildContext context) Widget
    }

    StratumStyleResolver <|.. TextFieldStyleStrategy
    TextFieldStyleStrategy <|.. BaseTextFieldStyleStrategy
    BaseTextFieldStyleStrategy <|-- OutlinedTextFieldStrategy
    BaseTextFieldStyleStrategy <|-- SearchTextFieldStrategy

    TextFieldStyleStrategy ..> TextFieldStyleContext : recibe
    TextFieldStyleStrategy ..> StratumTextFieldStyle : devuelve
    TextFieldStyleContext --> StratumThemeData
    TextFieldStyleContext --> StratumSize
    TextFieldStyleContext --> StratumStatus

    TextFieldStrategyRegistry --> OutlinedTextFieldStrategy
    TextFieldStrategyRegistry --> SearchTextFieldStrategy

    StratumTextField --> StratumTextFieldVariant
    StratumTextField o-- StratumTextFieldStyle : style (opcional)
    StratumTextField o-- TextFieldStyleStrategy : styleStrategy (opcional)
    StratumTextField ..> _StratumTextFieldState : createState()
    _StratumTextFieldState ..> TextFieldStrategyRegistry : fallback resolve(variant)
    _StratumTextFieldState ..> StratumTheme : of(context)
    _StratumTextFieldState *-- TextFieldLabel : «interno»
    _StratumTextFieldState *-- TextFieldSuffix : «interno»
```

`StratumTextField.password` usa la variante `outlined` con `obscureText = true` y
`showPasswordToggle = true`; `StratumTextField.search` usa la variante `search` con
`showClearButton = true`. Exportado en la API pública: todo excepto `TextFieldStrategyRegistry`,
`_StratumTextFieldState`, `TextFieldLabel` y `TextFieldSuffix`.
