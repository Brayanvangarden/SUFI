---
name: riverpod-state-management
description: Diseña providers y estados async de Sufi con Riverpod según los controllers y composición existentes.
---

# Riverpod state management

## Cuándo usarlo

Para cargar/actualizar datos, componer dependencias, sincronizar pantallas o corregir estados async.

## Objetivo

Una fuente de estado clara para UI, casos de uso y datos locales.

## Contexto técnico

El root usa `ProviderScope`; `core_providers.dart` compone dependencias. Products usa `AsyncNotifierProvider` para lectura y controllers de mutación. Views consumen `AsyncValue` y algunas invalidan el listado después de mutar.

## Procedimiento

1. Identifica ownership, ciclo de vida, invalidaciones y consumidores existentes.
2. Reusa provider para la misma entidad; evita consultas duplicadas desde cada vista.
3. Mantén dependencias inyectadas mediante `ref.watch/read` según composición o acción.
4. Representa loading/error/data; captura errores solo donde se puedan presentar o traducir.
5. Tras una mutación, sincroniza/reinvalida la fuente de lectura de forma consistente.
6. Protege operaciones concurrentes si la UX permite doble submit.
7. Testea controller con overrides/fakes y verifica transición de estados.

## Buenas prácticas

- Separar estado persistido de estado efímero de UI.
- Mantener controllers enfocados y errores observables.
- Elegir APIs compatibles con Riverpod 3.4.3 locked.

## Evitar

- Consultar Drift directamente desde `ConsumerWidget`.
- Múltiples providers que representan la misma lista sin invalidación común.
- Ignorar un error mediante retorno null sin dejar estado/error visible.

## Criterios de aceptación

- Cada vista muestra los estados relevantes y refleja mutaciones.
- Providers se pueden overridear en pruebas.
- No se agrega Riverpod generator/codegen sin justificación.

## Reglas relacionadas

`architecture_rules.md`, `dart_flutter_rules.md`, `testing_rules.md`.
