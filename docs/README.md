# Documentación de Stratum UI

Toda la documentación está en Markdown y los diagramas en Mermaid, versionados junto al código.
GitHub dibuja los diagramas directamente.

## Funcional (para quien usa el componente)

| Documento | Contenido |
| :--- | :--- |
| [Casos de uso](funcional/02-casos-de-uso.md) | Diagrama de casos de uso de la API y criterios de aceptación enlazados a las pruebas. |

## Técnica (para quien mantiene el componente)

| Documento | Diagramas |
| :--- | :--- |
| [Arquitectura C4](tecnica/02-arquitectura-c4.md) | C4 contexto, C4 contenedores, C4 componentes, capas internas de un componente. |
| [Diagramas de clases](tecnica/03-diagrama-de-clases.md) | Dependencias entre paquetes, vista general, `core`, `buttons`, `dialogs`, `text_fields`. |
| [Diagramas de secuencia](tecnica/04-diagramas-de-secuencia.md) | Render de `StratumButton` (principal), `StratumDialog.show`, interacción con `StratumTextField`, extensión con estrategia propia. |
| [Patrones GoF](tecnica/06-patrones-gof.md) | Factory Method (parametrizado), Prototype, Facade, Flyweight, Composite, Strategy, Template Method. |
| [Actividad y estados](tecnica/08-diagramas-de-comportamiento.md) | Actividad de la cascada de estilos, estados de `StratumButton` y `StratumTextField`, decisión de extensión. |
