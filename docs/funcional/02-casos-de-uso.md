# Casos de uso de la API

Requerimientos funcionales de `stratum_ui` expresados como casos de uso de su API pública.
El actor principal es el **desarrollador consumidor**, que integra el paquete en su aplicación
Flutter. El **usuario final** interactúa con los componentes ya construidos.

## Diagrama de casos de uso

UML no tiene un diagrama de casos de uso nativo en Mermaid; se representa con un `flowchart`
siguiendo la notación UML: actores a los lados, casos de uso como óvalos dentro del límite del sistema,
y relaciones `«include»` / `«extend»` punteadas.

```mermaid
flowchart LR
    Dev(["👤 Desarrollador<br/>consumidor"])
    User(["👤 Usuario final"])

    subgraph SYS["stratum_ui"]
        direction TB
        CU01(["CU-01 Aplicar tema<br/>por defecto"])
        CU02(["CU-02 Personalizar<br/>tema global"])
        CU03(["CU-03 Mostrar botón<br/>por variante"])
        CU04(["CU-04 Sobrescribir estilo<br/>local"])
        CU05(["CU-05 Mostrar diálogo<br/>y obtener resultado"])
        CU06(["CU-06 Capturar texto<br/>con validación"])
        CU07(["CU-07 Ingresar contraseña<br/>con mostrar/ocultar"])
        CU08(["CU-08 Buscar y limpiar"])
        CU09(["CU-09 Extender con<br/>estrategia propia"])
        RES(["Resolver estilo<br/>en cascada"])
    end

    Dev --- CU02
    Dev --- CU03
    Dev --- CU05
    Dev --- CU06
    Dev --- CU09

    User --- CU07
    User --- CU08
    User --- CU05

    CU03 -. "«include»" .-> RES
    CU05 -. "«include»" .-> RES
    CU06 -. "«include»" .-> RES
    RES -. "«include»" .-> CU01
    CU02 -. "«extend»" .-> CU01
    CU04 -. "«extend»" .-> CU03
    CU07 -. "«extend»" .-> CU06
    CU08 -. "«extend»" .-> CU06
    CU05 -. "«include»" .-> CU03
    CU09 -. "«extend»" .-> RES
```

## Resumen de casos de uso

| Id | Caso de uso | Actor | API principal | Funcionalidad |
| :--- | :--- | :--- | :--- | :--- |
| CU-01 | Aplicar tema por defecto | Desarrollador | `StratumTheme.of`, `StratumThemeData.light/dark` | Tema y tokens |
| CU-02 | Personalizar tema global | Desarrollador | `StratumThemeData`, `StratumColors.copyWith` | Tema y tokens |
| CU-03 | Mostrar botón por variante | Desarrollador | `StratumButton.primary/secondary/outline/ghost/destructive` | Botón |
| CU-04 | Sobrescribir estilo local | Desarrollador | `StratumButtonStyle`, `StratumDialogStyle`, `StratumTextFieldStyle` | Todas |
| CU-05 | Mostrar diálogo y obtener resultado | Desarrollador, Usuario final | `StratumDialog.show<T>` | Diálogo |
| CU-06 | Capturar texto con validación | Desarrollador | `StratumTextField.outlined`, `validator`, `Form` | Campo de texto |
| CU-07 | Ingresar contraseña con mostrar/ocultar | Usuario final | `StratumTextField.password` | Campo de texto |
| CU-08 | Buscar y limpiar | Usuario final | `StratumTextField.search`, `onClear` | Campo de texto |
| CU-09 | Extender con estrategia propia | Desarrollador | `ButtonStyleStrategy`, `DialogStyleStrategy`, `TextFieldStyleStrategy`, `Base*StyleStrategy` | Extensión |

## Criterios de aceptación

Formato Dado / Cuando / Entonces. La última columna indica el test automatizado que verifica el
criterio (ruta relativa a `test/` y nombre del test).

### CU-01 Aplicar tema por defecto

| Id | Dado | Cuando | Entonces | Test |
| :--- | :--- | :--- | :--- | :--- |
| CA-01.1 | Una `MaterialApp` clara sin `StratumThemeData` registrado | Un componente llama a `StratumTheme.of(context)` | Recibe `StratumThemeData.light()` | `core/theme/stratum_theme_test.dart` — *falls back to light defaults when no extension is registered* |
| CA-01.2 | Una `MaterialApp` con brillo oscuro sin extensión | Igual | Recibe `StratumThemeData.dark()` | *falls back to dark defaults in dark brightness* |

### CU-02 Personalizar tema global

| Id | Dado | Cuando | Entonces | Test |
| :--- | :--- | :--- | :--- | :--- |
| CA-02.1 | `StratumThemeData` registrado en `ThemeData.extensions` | Un componente resuelve el tema | Usa la extensión registrada, no el *fallback* | `core/theme/stratum_theme_test.dart` — *returns registered StratumThemeData extension when provided* |
| CA-02.2 | Dos temas (claro y oscuro) | Flutter anima el cambio de tema | `lerp` interpola colores, tipografía y radio | *lerp interpolates between light and dark theme data* |

### CU-03 Mostrar botón por variante

| Id | Dado | Cuando | Entonces | Test |
| :--- | :--- | :--- | :--- | :--- |
| CA-03.1 | Un `StratumButton.primary` con `onPressed` | El usuario lo pulsa | Se ejecuta `onPressed` y se ve la etiqueta | `components/buttons/stratum_button_test.dart` — *renders label and triggers onPressed when tapped* |
| CA-03.2 | Un botón con `onPressed: null` | El usuario lo pulsa | Usa colores de deshabilitado y no ejecuta nada | *renders disabled colors and ignores taps when onPressed is null* |
| CA-03.3 | Un botón con `isLoading: true` | El usuario lo pulsa | Muestra indicador de carga y bloquea la pulsación | *shows loading indicator and blocks taps when isLoading is true* |
| CA-03.4 | Las 5 variantes integradas | Se construyen | Cada una dibuja sin errores con su paleta | *renders all built-in named constructors cleanly*; `button_strategies_test.dart` |

### CU-04 Sobrescribir estilo local

| Id | Dado | Cuando | Entonces | Test |
| :--- | :--- | :--- | :--- | :--- |
| CA-04.1 | Un tema global y un `style` local con algunos campos | Se resuelve el estilo | Gana el local en sus campos; el resto viene del tema y la estrategia | *applies 3-tier style cascade: local style > StratumTheme > defaults* (botón, diálogo y campo) |
| CA-04.2 | Un `style` local con `TextStyle` parcial | Se mezcla con el base | Se combinan los campos del `TextStyle`, no se descartan | `stratum_button_style_test.dart` — *merge combines TextStyle fields instead of discarding base fields* |

### CU-05 Mostrar diálogo y obtener resultado

| Id | Dado | Cuando | Entonces | Test |
| :--- | :--- | :--- | :--- | :--- |
| CA-05.1 | `StratumDialog.show<bool>` con acciones integradas | El usuario pulsa la primaria / secundaria | El `Future` completa con `true` / `false` | `components/dialogs/stratum_dialog_test.dart` — *StratumDialog.show returns true/false for default primary/secondary actions* |
| CA-05.2 | Variante `center` / `cancelable` sin `barrierDismissible` | El usuario toca fuera | `center` no se cierra; `cancelable` sí | *StratumDialog.show defaults barrierDismissible by variant* |
| CA-05.3 | `status: StratumStatus.error` | Se construyen las acciones | La acción principal usa la variante `destructive` | *uses destructive StratumButton variant when status is StratumStatus.error* |
| CA-05.4 | `StratumDialog.cancelable` | El usuario pulsa la X | Se llama `onClose` o se cierra la ruta | *StratumDialog.cancelable shows close button and triggers onClose*; *close button pops modal route by default* |

### CU-06 Capturar texto con validación

| Id | Dado | Cuando | Entonces | Test |
| :--- | :--- | :--- | :--- | :--- |
| CA-06.1 | Un `StratumTextField.outlined` con `label`, `isRequired` y `onChanged` | El usuario escribe | Se ve la etiqueta con marca de obligatorio y se llama `onChanged` | `components/text_fields/stratum_text_field_test.dart` — *outlined renders label, required marker, hint, helper, prefixIcon and triggers onChanged* |
| CA-06.2 | Un campo con `validator` dentro de un `Form` | Se llama `validate()` con valor inválido | Se muestra el mensaje de error | *integrates cleanly with Form validation* |
| CA-06.3 | `enabled: false` | Se construye | Usa el color de relleno de deshabilitado | *renders disabled fill color when enabled is false* |
| CA-06.4 | Se pasan `controller` e `initialValue` juntos | Se construye en modo debug | Falla un `assert` con mensaje explicativo | Error documentado (no hay test dedicado) |

### CU-07 Ingresar contraseña con mostrar/ocultar

| Id | Dado | Cuando | Entonces | Test |
| :--- | :--- | :--- | :--- | :--- |
| CA-07.1 | Un `StratumTextField.password` | Se construye | El texto está oculto | *password constructor starts obscured and toggles visibility when tapping suffix icon* |
| CA-07.2 | Igual | El usuario pulsa el ícono de visibilidad | El texto se muestra; otro toque lo oculta | Igual |

### CU-08 Buscar y limpiar

| Id | Dado | Cuando | Entonces | Test |
| :--- | :--- | :--- | :--- | :--- |
| CA-08.1 | Un `StratumTextField.search` vacío | Se construye | No se ve el botón limpiar | *search constructor shows clear button only when non-empty and clears text on tap* |
| CA-08.2 | El campo tiene texto | El usuario pulsa limpiar | El texto se borra, se llaman `onChanged('')` y `onClear` | Igual |

### CU-09 Extender con estrategia propia

| Id | Dado | Cuando | Entonces | Test |
| :--- | :--- | :--- | :--- | :--- |
| CA-09.1 | Una clase del cliente que implementa `ButtonStyleStrategy` | Se pasa en `styleStrategy` | El botón usa sus valores sin modificar la librería | *supports injecting a custom ButtonStyleStrategy (OCP/DIP)* |
| CA-09.2 | Igual para `DialogStyleStrategy` y `TextFieldStyleStrategy` | Igual | Igual | *supports injecting a custom DialogStyleStrategy (OCP/DIP)*; *supports injecting a custom TextFieldStyleStrategy (OCP/DIP)* |
