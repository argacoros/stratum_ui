# Diagramas de secuencia

Diagramas UML de secuencia de las funcionalidades principales. Los nombres de los participantes y
de los mensajes coinciden con el código de `lib/src/`.

| # | Escenario | Funcionalidad |
| :--- | :--- | :--- |
| 1 | Render de `StratumButton` con cascada de estilos | Botón + tema (**principal**) |
| 2 | `StratumDialog.show` hasta devolver el resultado | Diálogo |
| 3 | Escritura, limpieza y mostrar/ocultar en `StratumTextField` | Campo de texto |
| 4 | Extensión: la app inyecta una estrategia propia | Punto de extensión |

---

## 1. Render de `StratumButton` con cascada de estilos (funcionalidad principal)

Caso: `StratumButton.primary(label: 'Guardar', onPressed: ..., style: StratumButtonStyle(padding: ...))`
dentro de una `MaterialApp`, sin `styleStrategy` explícita.

```mermaid
sequenceDiagram
    autonumber
    actor App as App cliente
    participant Btn as StratumButton
    participant Theme as StratumTheme
    participant TD as ThemeData (Flutter)
    participant Reg as ButtonStrategyRegistry
    participant Strat as PrimaryButtonStrategy
    participant Base as BaseButtonStyleStrategy
    participant Style as StratumButtonStyle
    participant Content as ButtonContent

    App->>Btn: build(context)
    Btn->>Theme: of(context)
    Theme->>TD: Theme.of(context).extension#lt;StratumThemeData#gt;()
    alt Hay StratumThemeData registrado
        TD-->>Theme: themeData
    else No hay extensión
        TD-->>Theme: null
        Note over Theme: brightness == dark ? StratumThemeData.dark() : StratumThemeData.light()
    end
    Theme-->>Btn: theme

    alt styleStrategy != null
        Note over Btn: strategy = styleStrategy (inyectada por el cliente)
    else styleStrategy == null
        Btn->>Reg: resolve(StratumButtonVariant.primary)
        Reg-->>Btn: _primary (instancia const compartida)
    end

    Btn->>Strat: resolve(ButtonStyleContext(theme, size))
    Note over Strat,Base: Template Method: resolve() está en la clase base
    Strat->>Base: _resolveSizeMetrics(theme, size)
    Base-->>Strat: sizeStyle (padding, minHeight, iconSize, textStyle, borderRadius)
    Strat->>Strat: resolveSurfaceStyle(theme)
    Note right of Strat: colores primary / onPrimary / disabled*
    Strat->>Style: sizeStyle.merge(surfaceStyle)
    Style-->>Strat: baseStyle
    Strat-->>Btn: baseStyle

    Btn->>Style: baseStyle.merge(style)
    Note over Style: Nivel local gana: solo reemplaza los campos no nulos de style
    Style-->>Btn: effectiveStyle

    Note over Btn: isDisabled = onPressed == null<br/>isInteractive = !isDisabled y !isLoading<br/>calcula colores, borde, padding y elevación efectivos
    Btn->>Content: ButtonContent(label, foregroundColor, iconSize, iconSpacing, isLoading, icons)
    Btn-->>App: Semantics > Material > InkWell > ButtonContent
```

Puntos de diseño visibles en el diagrama:

- **Cascada de 3 niveles:** `style` local (paso `merge(style)`) > `StratumThemeData` (pasos del tema) > estrategia.
- **Strategy + DIP:** el botón trabaja con la abstracción `ButtonStyleStrategy`; la estrategia concreta llega inyectada o desde el registry.
- **Flyweight:** el registry devuelve siempre la misma instancia `const`.

---

## 2. `StratumDialog.show` hasta devolver el resultado

Caso: confirmación destructiva centrada. El usuario pulsa la acción principal.

```mermaid
sequenceDiagram
    autonumber
    actor App as App cliente
    participant Show as StratumDialog.show
    participant Theme as StratumTheme
    participant Reg as DialogStrategyRegistry
    participant Strat as CenterDialogStrategy
    participant Nav as showDialog / Navigator (Flutter)
    participant Dlg as StratumDialog
    participant Btn as StratumButton
    actor User as Usuario final

    App->>Show: show#lt;bool#gt;(context, variant: center, status: error, title, description, primaryActionLabel, secondaryActionLabel)
    Show->>Theme: of(context)
    Theme-->>Show: theme
    Show->>Reg: resolve(center) (si styleStrategy == null)
    Reg-->>Show: strategy
    Show->>Strat: resolve(DialogStyleContext(theme, status: error))
    Note over Strat: base: colores por status (error -> destructive)<br/>variante: sin botón X, texto centrado, acciones expandidas
    Strat-->>Show: dialogStyle
    Show->>Show: resolvedStyle = dialogStyle.merge(style)
    Note over Show: barrierDismissible = barrierDismissible ?? (variant == cancelable) -> false

    Show->>Nav: showDialog#lt;bool#gt;(barrierDismissible: false, barrierColor, builder)
    Nav->>Dlg: builder -> StratumDialog(..., style, styleStrategy)
    Dlg->>Theme: of(context)
    Dlg->>Reg: resolve(center) (si styleStrategy == null)
    Dlg->>Strat: resolve(DialogStyleContext(theme, status))
    Strat-->>Dlg: baseStyle
    Dlg->>Dlg: _buildResolvedActions(expandActions: true)
    Note over Dlg: status == error -> variante primaria = destructive
    Dlg->>Btn: StratumButton.outline(label: secondaryActionLabel)
    Dlg->>Btn: StratumButton(label: primaryActionLabel, variant: destructive)
    Dlg-->>Nav: Semantics > Dialog > DialogHeader + texto + DialogActions
    Nav-->>User: diálogo visible

    User->>Btn: tap acción principal
    Btn->>Nav: onPrimaryAction ?? Navigator.of(context).pop(true)
    Nav-->>Show: Future completa con true
    Show-->>App: true
```

Puntos de diseño: **Facade** (`show` oculta `showDialog`, la resolución de estilo de la barrera y la
regla de `barrierDismissible`) y **Composite** (el diálogo compone `StratumButton`).

---

## 3. Interacción con `StratumTextField` (password y search)

Caso A: el usuario alterna la visibilidad de una contraseña. Caso B: el usuario escribe y limpia una búsqueda.

```mermaid
sequenceDiagram
    autonumber
    actor User as Usuario final
    participant State as _StratumTextFieldState
    participant Ctrl as TextEditingController
    participant Suffix as TextFieldSuffix
    participant App as App cliente (callbacks)

    Note over State: initState(): _isObscured = obscureText<br/>crea _internalController si controller == null<br/>_effectiveController.addListener(_handleTextChanged)

    rect rgba(120, 120, 200, 0.12)
    Note over User,App: Caso A — StratumTextField.password
    User->>Suffix: tap ícono de visibilidad
    Suffix->>State: onToggleObscure()
    State->>State: _toggleObscure(): setState(_isObscured = !_isObscured)
    State-->>User: rebuild: TextFormField(obscureText: _isObscured), ícono cambia
    end

    rect rgba(120, 200, 120, 0.12)
    Note over User,App: Caso B — StratumTextField.search
    User->>Ctrl: escribe "flutter"
    Ctrl->>State: listener: _handleTextChanged()
    alt hasText cambió de false a true
        State->>State: setState(_hasText = true)
        State-->>User: rebuild: aparece botón limpiar en TextFieldSuffix
    end
    Ctrl->>App: onChanged("flutter")

    User->>Suffix: tap botón limpiar
    Suffix->>State: onClear()
    State->>Ctrl: _handleClear(): clear()
    Ctrl->>State: listener: _handleTextChanged() -> setState(_hasText = false)
    State->>App: onChanged("")
    State->>App: onClear()
    State-->>User: rebuild: botón limpiar oculto
    end
```

---

## 4. Extensión: la app inyecta una estrategia propia

Caso: un tercero crea un estilo de botón de marca sin modificar la librería (ejemplo del README).

```mermaid
sequenceDiagram
    autonumber
    actor Dev as Desarrollador consumidor
    participant Custom as BrandGradientStyleStrategy (cliente)
    participant Base as BaseButtonStyleStrategy
    participant Btn as StratumButton
    participant Reg as ButtonStrategyRegistry

    Dev->>Custom: final class BrandGradientStyleStrategy extends BaseButtonStyleStrategy
    Note over Custom: sobrescribe solo resolveSurfaceStyle(theme)
    Dev->>Btn: StratumButton(label: 'Plan Pro', styleStrategy: const BrandGradientStyleStrategy(), onPressed: ...)

    Btn->>Btn: strategy = styleStrategy ?? ButtonStrategyRegistry.resolve(variant)
    Note over Btn,Reg: styleStrategy != null: el registry no se consulta
    Btn->>Custom: resolve(ButtonStyleContext(theme, size))
    Custom->>Base: resolve() heredado: _resolveSizeMetrics(theme, size)
    Custom->>Custom: resolveSurfaceStyle(theme)
    Custom-->>Btn: estilo de marca con métricas de tamaño estándar
    Btn-->>Dev: botón con estilo propio, librería sin cambios
```
