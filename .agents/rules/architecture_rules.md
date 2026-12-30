# Reglas de arquitectura

- El layout actual organiza por `lib/app`, `lib/core`, `lib/features` y `lib/shared`. No crear capas o módulos solo porque aparezcan en documentos antiguos.
- En `features/products` y `features/inventory_movements`, Domain contiene entidades, contratos y casos de uso; Data contiene tablas/modelos/datasources/implementaciones; Presentation contiene controllers, páginas y widgets.
- Las dependencias deben apuntar hacia Domain. Domain no importa Flutter, Drift, Riverpod ni GoRouter.
- Widgets construyen interfaz y delegan operaciones; controllers coordinan estado mediante casos de uso/providers. Reglas reutilizables y puras van en servicios de Domain/shared apropiados, no en callbacks visuales.
- `core/providers/core_providers.dart` compone la base local, datasource, repositorio y casos de uso. Evitar instanciar dependencias dentro de páginas.
- Para una nueva feature, confirmar primero si su persistencia y contrato están dentro del alcance. No crear una feature `inventory` o `categories` sin requerimiento y modelo comprobable.
- Dashboard, Shopping List, Settings y Splash son páginas; no atribuirles una capa Domain/Data inexistente.
- No cambiar navegación fuera de `app/router` y shell salvo necesidad demostrada. Mantener el número y orden de ramas sincronizados con destinos de `AppShell`.
