---
name: routing-navigation
description: Mantiene rutas, navegación y shell indexado de Sufi usando la configuración actual de GoRouter.
---

# Routing and navigation

## Cuándo usarlo

Al agregar pantallas, rutas anidadas, deep links, regresar de una mutación o corregir tabs.

## Objetivo

Que URLs, rutas nombradas y destinos del shell concuerden y preserven estado por rama.

## Contexto técnico

`app_router.dart` tiene splash y `StatefulShellRoute.indexedStack`; `AppShell` define Inicio, Productos, Compras y Ajustes. Products tiene crear/editar anidados; el detalle usa `MaterialPageRoute` en el estado auditado.

## Procedimiento

1. Lee router, shell, callers `go/push/pop` y rutas relacionadas.
2. Coloca ruta en la rama adecuada y conserva orden de destinos del shell.
3. Determina si el flujo requiere `go` (ubicación/branch) o `push` (pantalla encima) según comportamiento existente.
4. Parsea parámetros con validación clara; maneja IDs inválidos/no encontrados.
5. Considera retorno, back button, deep link y estado al cambiar de tab.
6. Añade widget tests de navegación cuando cambie el flujo.

## Buenas prácticas

- Preferir rutas declarativas para flujos que deben admitir URL/deep link.
- Mantener cada branch en correspondencia 1:1 con NavigationBar.

## Evitar

- Hardcodear índices diferentes entre menú y ramas.
- Crear URI no registrada o parsear strings sin caso de error.
- Mezclar push de Navigator con GoRouter sin entender el stack implicado.

## Criterios de aceptación

- Cada destino de navegación va a la pantalla esperada; no hay índice fuera de rango.
- Back y retorno de mutaciones funcionan y pruebas ejercitan la ruta.

## Reglas relacionadas

`architecture_rules.md`, `dart_flutter_rules.md`, `testing_rules.md`.
