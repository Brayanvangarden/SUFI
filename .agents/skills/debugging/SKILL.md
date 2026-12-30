---
name: debugging
description: Diagnostica problemas Flutter/Dart/Drift de Sufi de forma reproducible, usando logs y la ruta de datos real.
---

# Debugging

## Cuándo usarlo

Cuando una pantalla no refleja datos, una operación falla, la app se comporta distinto tras upgrade o hay errores de tooling.

## Objetivo

Encontrar causa raíz, corregir en su capa y comprobar el resultado sin acciones destructivas.

## Contexto técnico

En Sufi las lecturas de producto pasan por AsyncNotifier → use case → repository → datasource Drift; SQLite usa schema version 2 y el dato demo local puede sembrarse si la tabla está vacía.

## Procedimiento

1. Reproduce y define esperado/actual; conserva log mínimo necesario y oculta secretos.
2. Revisa versión/entorno desde evidencia disponible, no por suposición.
3. Sigue datos desde UI/provider hasta caso de uso, repository, datasource y DB; inspecciona invalidaciones.
4. Para persistencia, verifica conexión, schemaVersion y callback de migración; no borres DB como primer intento.
5. Reduce a test o consulta determinista con datos sintéticos.
6. Corrige la causa en una capa, agrega regresión, ejecuta análisis/tests y compara comportamiento.
7. Reporta evidencia, fix, validación y limitaciones.

## Buenas prácticas

- Distinguir hot reload, hot restart y reinstalación cuando cambia estado persistido.
- Correlacionar URI/branch con shell al depurar navegación.
- Revisar encoding si textos se ven como mojibake.

## Evitar

- Cambios aleatorios, resets de base, suprimir errores o leer logs completos con secretos.
- Concluir “la DB está vacía” solo desde un contador hardcoded.
- Confundir problema de entorno con bug de app sin evidencia.

## Criterios de aceptación

- Hay causa verificable y una reproducción o test.
- No se perdió dato del usuario.
- Comandos ejecutados y resultado se describen exactamente.

## Reglas relacionadas

`global_rules.md`, `database_rules.md`, `testing_rules.md`, `security_rules.md`.
