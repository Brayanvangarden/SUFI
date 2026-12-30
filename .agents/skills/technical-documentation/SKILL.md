---
name: technical-documentation
description: Documenta arquitectura, esquema y procedimientos de Sufi basándose en evidencia del repositorio y separando pendientes.
---

# Technical documentation

## Cuándo usarlo

Al cambiar arquitectura/schema, preparar onboarding, auditar el repositorio o aclarar deuda técnica.

## Objetivo

Producir documentación verificable, útil para Codex y mantenible junto al código.

## Contexto técnico

La documentación de Sufi debe seguir fuentes Dart, configuración pubspec/Gradle, el único schema Drift activo y pruebas bajo `test/`. README y diagramas existentes no son evidencia suficiente.

## Procedimiento

1. Inspecciona fuente/configuración/test; identifica evidencia para cada afirmación.
2. Clasifica hecho, decisión, supuesto de producto y pendiente.
3. Coloca overview en `docs/architecture`, schema en `docs/database`, setup, testing y ADR en sus carpetas.
4. Usa Mermaid solo si aclara relaciones reales; no dibujes tablas/módulos ausentes como implementados.
5. Linkea paths relativos existentes. Incluye comandos exactos y versiones verificadas.
6. Actualiza AGENTS solo para índice/regla estable y evita duplicar contenido.
7. Revisa enlaces, contradicciones, encoding y estado Git.

## Buenas prácticas

- Mantener ADRs inmutables después de aceptados; documentar reemplazos nuevos.
- Anotar fecha solo con fecha de entorno conocida.
- Explicar que los placeholders y diferencias del README son deuda, no capacidades.

## Evitar

- Copiar README viejo sin comparar código.
- Prometer soporte offline/seguridad que no se haya comprobado.
- Rutas locales del usuario, logs secretos o versiones inferidas.

## Criterios de aceptación

- Cada afirmación técnica se rastrea a archivos concretos.
- Pendientes no aparecen como ya implementados.
- Navegación de docs es consistente y enlaces existen.

## Reglas relacionadas

`documentation_rules.md`, `global_rules.md`, `architecture_rules.md`.
