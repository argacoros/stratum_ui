# Arquitectura — Modelo C4

Arquitectura de `stratum_ui` en los niveles de **contexto**, **contenedor** y **componente** del
modelo C4, escrita con la sintaxis C4 de Mermaid. Debajo de cada diagrama están las decisiones de
diseño y su justificación, con enlace al ADR correspondiente cuando existe.

> **Adaptación de C4 a una librería.** C4 se pensó para sistemas desplegables. Un paquete no tiene
> procesos ni bases de datos, así que aquí un **contenedor** es una unidad que se compila o ejecuta por
> separado: el paquete, la aplicación de ejemplo y la suite de pruebas. Los **componentes** son los
> módulos de `lib/src/`.

---

## Nivel 1 — Contexto del sistema

Quién usa `stratum_ui` y con qué sistemas externos se relaciona.

```mermaid
C4Context
    title Contexto del sistema — stratum_ui

    Person(dev, "Desarrollador consumidor", "Construye una aplicación Flutter y necesita componentes de UI consistentes y personalizables.")
    Person(maint, "Mantenedor", "Evoluciona el paquete: agrega variantes, estrategias y pruebas.")

    System(stratum, "stratum_ui", "Paquete Dart/Flutter. Provee botones, diálogos y campos de texto cuyo estilo se resuelve con estrategias intercambiables.")

    System_Ext(app, "Aplicación Flutter cliente", "Aplicación del desarrollador que importa package:stratum_ui/stratum_ui.dart.")
    System_Ext(flutter, "Flutter SDK", "Framework de UI: Material, ThemeData, ThemeExtension, Navigator.")
    System_Ext(github, "GitHub", "Aloja el código fuente, los tags de versión y los issues.")

    Rel(dev, app, "Desarrolla")
    Rel(app, stratum, "Usa la API pública", "import Dart")
    Rel(dev, stratum, "Extiende con estrategias propias")
    Rel(maint, stratum, "Mantiene y prueba")
    Rel(stratum, flutter, "Se construye sobre")
    Rel(app, github, "Descarga la dependencia", "pubspec.yaml git ref")
    Rel(maint, github, "Publica versiones", "git tag")

    UpdateLayoutConfig($c4ShapeInRow="3", $c4BoundaryInRow="1")
```

**Decisiones en este nivel**

| Decisión | Justificación |
| :--- | :--- |
| Única dependencia externa: Flutter SDK | Un paquete sin dependencias de terceros no impone versiones a la app cliente y reduce el riesgo de conflictos (reusabilidad, ISO 25010). |
| Distribución por GitHub (dependencia `git` en `pubspec.yaml`) | El MVP no requiere publicarse en pub.dev. El tag `v1.0.0` fija una versión inmutable que la app cliente referencia con `ref`. |
| Dos actores: consumidor y mantenedor | La documentación se separa en funcional (consumidor) y técnica (mantenedor), como pide la rúbrica. |

---

## Nivel 2 — Contenedores

Unidades que se compilan o ejecutan por separado dentro del repositorio.

```mermaid
C4Container
    title Contenedores — repositorio stratum_ui

    Person(dev, "Desarrollador consumidor")
    Person(maint, "Mantenedor")

    System_Boundary(repo, "Repositorio stratum_ui") {
        Container(pkg, "Paquete stratum_ui", "Dart 3 / Flutter", "Librería. Expone solo lib/stratum_ui.dart; la implementación vive en lib/src/.")
        Container(example, "Aplicación de ejemplo", "Flutter app (example/)", "Showcase de botones, diálogos y campos con modo claro/oscuro. Usa solo la API pública.")
        Container(tests, "Suite de pruebas", "flutter_test (test/)", "Pruebas unitarias y de widgets, con estrategias propias inyectadas como dobles de prueba.")
        ContainerDb(docs, "Documentación", "Markdown + Mermaid (docs/, README.md, CHANGELOG.md)", "Documentación funcional y técnica versionada con el código.")
    }

    System_Ext(flutter, "Flutter SDK", "Material, widgets, flutter_test")
    System_Ext(app, "Aplicación Flutter cliente")

    Rel(example, pkg, "Importa", "path: ../")
    Rel(tests, pkg, "Importa y verifica", "package:stratum_ui")
    Rel(app, pkg, "Importa", "git ref v1.0.0")
    Rel(pkg, flutter, "Depende de")
    Rel(tests, flutter, "Usa flutter_test")
    Rel(dev, docs, "Lee guía de uso y de extensión")
    Rel(maint, docs, "Lee arquitectura, ADR y matriz")
    Rel(maint, tests, "Ejecuta", "flutter test --coverage")
    Rel(dev, example, "Ejecuta", "flutter run")

    UpdateLayoutConfig($c4ShapeInRow="3", $c4BoundaryInRow="1")
```

**Decisiones en este nivel**

| Decisión | Justificación |
| :--- | :--- |
| La app de ejemplo depende del paquete con `path: ../` y solo importa `package:stratum_ui/stratum_ui.dart` | Demuestra que el componente se reutiliza solo a través de su API pública (requisito de la rúbrica). Si la app necesitara algo de `lib/src/`, la API estaría incompleta. |
| Las pruebas importan el paquete por su API pública | Las pruebas ejercen el mismo contrato que usa un consumidor; un cambio interno que no altere la API no rompe las pruebas. |
| Documentación como contenedor versionado | Diagramas en Mermaid dentro del repositorio: se revisan en el mismo PR que el código y GitHub los dibuja sin herramientas externas. |

---

## Nivel 3 — Componentes del paquete `stratum_ui`

Módulos de `lib/src/` y sus dependencias.

```mermaid
C4Component
    title Componentes — paquete stratum_ui

    Container(app, "Aplicación cliente / ejemplo / pruebas", "Flutter", "Consumidores del paquete")

    Container_Boundary(pkg, "Paquete stratum_ui") {
        Component(api, "API pública", "lib/stratum_ui.dart", "Barrel que exporta con show solo los símbolos públicos.")


        Component(buttons, "buttons", "StratumButton + ButtonStyleStrategy", "Botón con 5 variantes, 3 tamaños, íconos, carga y estado deshabilitado.")
        Component(dialogs, "dialogs", "StratumDialog + DialogStyleStrategy", "Diálogo modal center/cancelable, estados semánticos y fachada show().")
        Component(textfields, "text_fields", "StratumTextField + TextFieldStyleStrategy", "Campo de texto outlined, password y search integrado con Form.")

        Component(core, "core", "StratumTheme, StratumThemeData, tokens, contratos", "Tokens de diseño, tema claro/oscuro como ThemeExtension y el contrato StratumStyleResolver.")
    }

    System_Ext(flutter, "Flutter SDK", "Material, ThemeExtension")

    Rel(app, api, "import")
    Rel(api, buttons, "export show")
    Rel(api, dialogs, "export show")
    Rel(api, textfields, "export show")
    Rel(api, core, "export show")

    Rel(dialogs, buttons, "Usa StratumButton para acciones")

    Rel(buttons, core, "Lee tema y tokens")
    Rel(dialogs, core, "Lee tema y tokens")
    Rel(textfields, core, "Lee tema y tokens")
    Rel(core, flutter, "Extiende ThemeExtension")

    UpdateLayoutConfig($c4ShapeInRow="3", $c4BoundaryInRow="1")
```

### Estructura interna de cada componente

Los tres componentes de UI siguen la misma estructura en capas. La dependencia va en una sola
dirección (de arriba hacia abajo):

```mermaid
flowchart TB
    P["presentation/<br/>Widget público + sub-widgets internos<br/><i>StratumButton, ButtonContent</i>"]
    S["strategies/<br/>Clase base Template Method + estrategias concretas + registry<br/><i>BaseButtonStyleStrategy, PrimaryButtonStrategy, ButtonStrategyRegistry</i>"]
    D["domain/<br/>Contrato de estrategia, contexto, estilo y variantes<br/><i>ButtonStyleStrategy, ButtonStyleContext, StratumButtonStyle, StratumButtonVariant</i>"]
    C["core/<br/>Tema, tokens y contratos compartidos"]

    P --> S
    P --> D
    S --> D
    D --> C
    S --> C
    P --> C
```

**Decisiones en este nivel**

| Decisión | Justificación | Principio / patrón | ADR |
| :--- | :--- | :--- | :--- |
| Un barrel público con `export ... show` | Solo se exporta lo que el consumidor necesita. Los registries y los sub-widgets quedan internos y pueden cambiar sin romper a nadie. | Bajo acoplamiento, Variaciones protegidas | ADR-0004 |
| Estilo resuelto por una estrategia inyectable en cada componente | Agregar una apariencia no modifica el widget. | OCP, DIP, Strategy | ADR-0002 |
| Clase base `Base*StyleStrategy` con método abstracto | Las variantes solo definen lo que cambia (superficie); las métricas por tamaño y estado se reutilizan. | Template Method, DRY | ADR-0002 |
| Registry interno por componente como *fallback*: `styleStrategy ?? *StrategyRegistry.resolve(variant)` | El widget funciona sin configuración y no nombra estrategias concretas; el registry no se exporta, así que puede cambiar sin romper a nadie. | Factory Method parametrizado, Flyweight | — |
| Tema como `ThemeExtension` (`StratumThemeData`) con *fallback* claro/oscuro | Se integra con `ThemeData` de Flutter, soporta animación (`lerp`) y funciona sin configuración. | DIP, Indirección | ADR-0005 |
| Cascada de estilos: local > tema > estrategia | El consumidor ajusta solo lo que necesita con `style`, sin escribir una estrategia. | Experto en información (`merge`) | ADR-0003 |
| `core` no depende de ningún componente | El núcleo es estable; los componentes dependen de él y no al revés. | Principio de dependencias estables, Alta cohesión | — |
| `dialogs` reutiliza `StratumButton` | Las acciones del diálogo heredan variantes, accesibilidad y tema del botón sin duplicar código. | Composite, Reutilización | — |
