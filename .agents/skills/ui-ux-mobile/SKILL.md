---
name: ui-ux-mobile
description: Construye pantallas Flutter móviles coherentes y accesibles para Sufi, con estados claros y adaptación a tamaños comunes.
---

# UI/UX mobile

## Cuándo usarlo

Al crear o corregir una pantalla, formulario, navegación inferior o interacción móvil.

## Objetivo

Presentar la operación del hogar con jerarquía, feedback, accesibilidad y consistencia visual.

## Contexto técnico

Sufi usa Flutter con `material_ui`, theme/tokens propios y una barra inferior GoRouter con cuatro destinos. El proyecto apunta inicialmente a Android y algunas vistas permanecen como placeholders.

## Contexto

La app usa `AppTheme`, `AppColors`, `AppTextStyles`, `AppDimensions` y `material_ui`. Productos usa cards/formulario; varias páginas están en estado inicial.

## Procedimiento

1. Aclara tarea principal del usuario y dato que necesita ver/editar.
2. Revisa componentes y tokens actuales antes de diseñar otro.
3. Diseña loading, error, vacío, contenido y confirmación de acciones destructivas.
4. Mantén controles tocables, labels claros, contraste y lectura semántica; no uses color como única señal de stock.
5. Comprueba overflow en pantalla estrecha, teclado, scroll y texto largo.
6. Mantén lógica de dominio fuera de widgets y navegación coherente con shell.
7. Valida con widget tests y ejecución visual si hay dispositivo disponible; documenta si no.

## Buenas prácticas

- Reutiliza estilos, espaciado, widgets compartidos y patrones de formulario.
- Usa formatos/localización coherentes con CRC solo si la configuración lo establece.
- Presenta el efecto antes de borrar y da feedback tras guardar.

## Evitar

- Microtexto ilegible, targets pequeños, overflow y estados vacíos ambiguos.
- Dependencias de color sin texto/ícono accesible.
- Añadir flows de producto no pedidos.

## Criterios de aceptación

- UI completa en estados async y usable en móvil.
- Acciones tienen feedback y semántica suficiente.
- Widget tests comprueban los principales estados.

## Reglas relacionadas

`dart_flutter_rules.md`, `architecture_rules.md`, `testing_rules.md`.
