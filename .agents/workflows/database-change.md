# Workflow: cambio de base de datos

## Skills

`project-analysis`, `database-design`, `drift-sqlite`, `clean-architecture`, `testing-quality`, `technical-documentation`.

## Pasos

1. Confirma modelo/requisito, versión instalada y consultas/callers impactados.
2. Diseña schema, nullability, constraints, relaciones e índices con justificación.
3. Diseña migración no destructiva para toda versión soportada y prueba datos previos.
4. Cambia tablas, `schemaVersion`, estrategia y datasource/repositorio si es necesario.
5. Ejecuta build_runner y revisa código generado; nunca editar `.g.dart` a mano.
6. Prueba base nueva, CRUD y upgrades; corre analyzer y suite pertinente.
7. Actualiza documentación de schema y ADR cuando la decisión tenga impacto duradero.

## Gate de seguridad

No borrar tabla/base, resetear dispositivo ni descartar datos reales. Si no hay forma compatible de migrar, documenta opciones y solicita decisión antes del paso destructivo.

## Entrega

Schema final, versiones de migración soportadas, datos preservados, comandos y resultados.
