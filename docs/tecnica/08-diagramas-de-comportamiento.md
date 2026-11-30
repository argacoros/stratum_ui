# Diagramas de actividad y de estados

Complementan los diagramas de secuencia con el flujo de decisión de la cascada de estilos y los
estados de los componentes interactivos.

---

## 1. Actividad — resolución del estilo efectivo (común a los 3 componentes)

```mermaid
flowchart TD
    Start([build del componente]) --> T{"¿Hay StratumThemeData<br/>en ThemeData.extensions?"}
    T -- Sí --> Th1["theme = extensión registrada"]
    T -- No --> B{"¿brightness == dark?"}
    B -- Sí --> Th2["theme = StratumThemeData.dark()"]
    B -- No --> Th3["theme = StratumThemeData.light()"]
    Th1 --> S
    Th2 --> S
    Th3 --> S

    S{"¿styleStrategy<br/>explícita?"}
    S -- Sí --> St1["strategy = styleStrategy"]
    S -- No --> St2["strategy = *StrategyRegistry.resolve(variant)<br/>(instancia const compartida)"]

    St1 --> R
    St2 --> R
    R["baseStyle = strategy.resolve(*StyleContext(theme, size, status))"]
    R --> TM["Template Method en Base*StyleStrategy:<br/>métricas por tamaño / colores por estado<br/>merge(estilo de la variante)"]
    TM --> M{"¿style local<br/>!= null?"}
    M -- Sí --> M1["effectiveStyle = baseStyle.merge(style)<br/>(solo campos no nulos de style)"]
    M -- No --> M2["effectiveStyle = baseStyle"]
    M1 --> D
    M2 --> D
    D["Valores finales: campo ?? token del tema ?? constante por defecto"]
    D --> End([Árbol de widgets con Semantics])
```

---

## 2. Estados — `StratumButton`

El botón es `StatelessWidget`: el estado lo determinan las propiedades que recibe (`onPressed`, `isLoading`).

```mermaid
stateDiagram-v2
    [*] --> Habilitado: onPressed != null y !isLoading
    [*] --> Deshabilitado: onPressed == null
    [*] --> Cargando: onPressed != null y isLoading

    Habilitado --> Cargando: el padre reconstruye con isLoading = true
    Cargando --> Habilitado: el padre reconstruye con isLoading = false
    Habilitado --> Deshabilitado: el padre pasa onPressed = null
    Deshabilitado --> Habilitado: el padre pasa un onPressed

    Habilitado --> Habilitado: tap / ejecuta onPressed()

    state Habilitado {
        direction LR
        h1: colores backgroundColor / foregroundColor
        h2: Semantics(enabled: true)
    }
    state Deshabilitado {
        direction LR
        d1: colores disabledBackgroundColor / disabledForegroundColor
        d2: elevation = 0, sin InkWell.onTap
    }
    state Cargando {
        direction LR
        c1: ButtonContent muestra indicador de progreso
        c2: tap ignorado (isInteractive = false)
    }
```

---

## 3. Estados — `StratumTextField`

Estado interno de `_StratumTextFieldState` (`_hasText`, `_isObscured`) y estado visual por `status` / `errorText`.

```mermaid
stateDiagram-v2
    [*] --> Vacio: initState()<br/>_hasText = text.isNotEmpty

    state "Contenido" as Contenido {
        Vacio --> ConTexto: listener detecta texto
        ConTexto --> Vacio: borrar todo / onClear (_handleClear)
        ConTexto --> ConTexto: onChanged(valor)
    }

    state "Visibilidad (solo .password)" as Visibilidad {
        Oculto --> Visible: _toggleObscure()
        Visible --> Oculto: _toggleObscure()
    }

    state "Estado semántico" as Semantico {
        Neutral --> Error: errorText != null<br/>o validator devuelve mensaje
        Error --> Neutral: errorText == null
        Neutral --> ExitoAdvertencia: status = success / warning
        ExitoAdvertencia --> Neutral: status = neutral
    }

    note right of Contenido
        En .search, ConTexto muestra
        el botón limpiar si enabled
        y !readOnly
    end note
```

---

## 4. Actividad — extender el componente (vista del consumidor)

```mermaid
flowchart TD
    A([Necesito otra apariencia]) --> Q1{"¿Solo ajustar algunas<br/>propiedades en un lugar?"}
    Q1 -- Sí --> L["Pasar style: Stratum*Style(...)<br/>(sobrescritura local)"]
    Q1 -- No --> Q2{"¿Cambiar colores, tipografía<br/>o radio en toda la app?"}
    Q2 -- Sí --> TH["Registrar StratumThemeData<br/>en ThemeData.extensions"]
    Q2 -- No --> Q3{"¿Nueva apariencia para<br/>un componente concreto?"}
    Q3 -- Sí --> ST["Extender Base*StyleStrategy<br/>o implementar *StyleStrategy<br/>y pasarla en styleStrategy"]
    Q3 -- No --> X([Abrir issue con el caso de uso])
    L --> OK([Sin modificar la librería])
    TH --> OK
    ST --> OK
```
