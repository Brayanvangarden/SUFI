---
name: testing-quality
description: Planea y ejecuta validación unitaria, de widgets e integración relevante para cambios en Sufi.
---

# Testing quality

## Cuándo usarlo

En cualquier cambio de código, regresión, auditoría de test suite o al diseñar una nueva feature.

## Objetivo

Probar comportamiento y regresiones con señales reproducibles y reportar resultados veraces.

## Contexto técnico

La suite usa `flutter_test`. Hay tests del calculador de stock y de movimientos en Drift in-memory; el test widget actual monta la aplicación sin assertions funcionales. Drift permite construir `AppDatabase.forTesting` para aislar persistencia.

## Procedimiento

1. Define el comportamiento observable, límites y errores esperados.
2. Ubica la capa: Domain unit test; controller/widget test; Drift test aislado; integración para recorrido crítico.
3. Prepara fixtures deterministas y mocks/fakes/overrides; evita datos del usuario.
4. Escribe assertions útiles sobre resultados y estados, no solo montaje.
5. Ejecuta test específico, luego `flutter analyze` y `flutter test` según alcance.
6. Investiga fallos; separa regresión de baseline o limitación de herramienta.
7. Informa comando, salida/resumen y pendientes sin afirmar cobertura no medida.

## Buenas prácticas

Mantener pruebas de cálculo de stock y movimientos; ampliar cobertura de widgets según flujos implementados. Usar DB in-memory para persistencia.

## Evitar

- Snapshots frágiles para lógica, esperas arbitrarias y pruebas que comparten base persistente.
- Alterar producción para que pase un test sin confirmar el requisito.
- Llamar “pasado” un proceso interrumpido o bloqueado por permisos.

## Criterios de aceptación

- Assertions prueban requisito y al menos límites relevantes.
- La suite es repetible y no altera datos locales.
- Resultado y restricciones de ejecución aparecen en el informe.

## Reglas relacionadas

`testing_rules.md`, `global_rules.md`, `database_rules.md`.
