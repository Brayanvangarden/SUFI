# Workflow: corrección de bug

## Skills

`project-analysis`, `debugging`, más `drift-sqlite` o `riverpod-state-management`/`routing-navigation` según causa y `testing-quality`.

## Pasos

1. Captura esperado, actual y reproducción; sanea logs.
2. Sigue flujo de UI a fuente de datos y localiza causa en la capa responsable.
3. Reproduce con test/fake o datos sintéticos. Revisa migración sin resetear DB.
4. Implementa fix acotado y test de regresión.
5. Ejecuta analyzer/tests pertinentes; separa baseline y fallos de tooling.
6. Revisa diff y confirma que no cambió esquema/datos fuera del objetivo.

## Entrega

Causa raíz, fix, prueba de regresión, comandos/resultados y cualquier limitación de reproducibilidad.
