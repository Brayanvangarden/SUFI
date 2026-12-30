---
name: clean-architecture
description: Mantiene límites de Domain, Data y Presentation de Sufi y adapta cambios a la estructura real de cada feature.
---

# Clean architecture

## Cuándo usarlo

Al añadir/modificar casos de uso, repositorios, entidades, controllers o al decidir en qué capa va lógica.

## Objetivo

Proteger reglas de negocio de Flutter y Drift sin imponer carpetas que no existan.

## Contexto técnico

Products e Inventory Movements usan `domain/entities`, `domain/repositories`, `domain/usecases`, `data/datasources`, `data/models`, `data/repositories`, `data/tables` y `presentation`. Las páginas Dashboard, Shopping List, Settings y Splash no tienen capas completas.

## Procedimiento

1. Sigue el flujo actual desde caller hasta almacenamiento.
2. Coloca tipos/reglas puras en Domain; Domain define contratos sin importar plugins.
3. Data traduce Drift a modelos/entidades y cumple contratos; oculta detalles SQL.
4. Presentation recoge input, observa estado y presenta resultados; controllers coordinan casos de uso.
5. Compón objetos en providers sin introducir dependencias cíclicas.
6. Testea Domain sin Flutter; adapta Data con tests de repositorio/datasource cuando corresponda.

## Buenas prácticas

- Usa nombres y estructura actuales si encajan.
- Mantén modelos de persistencia separados cuando sean realmente distintos a entidad.
- Asegura que errores de Data se traduzcan de manera deliberada, no tragados.

## Evitar

- Acceso DB desde Presentation.
- Use cases que solo dupliquen llamadas sin aportar semántica si el estilo existente no lo requiere.
- Repositorios con lógica visual o controllers de Riverpod dentro de Domain.

## Criterios de aceptación

- Imports apuntan hacia adentro y cada capa tiene responsabilidad única.
- La operación sigue testeable sin iniciar la app completa.
- No se presenta una página como módulo completo si carece de dominio/persistencia.

## Reglas relacionadas

`architecture_rules.md`, `global_rules.md`, `testing_rules.md`.
