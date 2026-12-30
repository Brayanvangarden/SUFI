# Reglas globales

## Antes de actuar

- Leer `AGENTS.md`, el workflow aplicable y skills/reglas del área.
- Confirmar el estado real en archivos y callers. `README.md`, `arquitectura.txt` y `tree.txt` contienen descripciones que pueden no coincidir con el código.
- Delimitar archivos y efectos: UI, estado, persistencia, navegación, datos existentes y pruebas.
- Preguntar solo por decisiones de producto que no se puedan inferir; avanzar con trabajo independiente.

## Calidad y alcance

- Resolver la causa en la capa responsable. Mantener separación de responsabilidades y cambios pequeños.
- Reutilizar componentes y patrones actuales cuando sean adecuados; no introducir una segunda arquitectura ni dependencias por preferencia.
- No agregar funcionalidades implícitas a pantallas placeholder. Registrar como pendiente lo no implementado.
- Preservar compatibilidad offline: la fuente de productos actualmente es local y Drift/SQLite.
- No incluir secretos, datos personales reales, trazas sensibles ni identificadores locales en documentación.
- No descartar cambios existentes del usuario. No hacer operaciones Git destructivas ni publicar o desplegar.

## Validación y comunicación

- Para cambios Dart, ejecutar `dart format` en archivos tocados, `flutter analyze` y pruebas pertinentes si el entorno lo permite. No esconder errores preexistentes.
- Para cambios documentales, comprobar archivos, enlaces relativos y consistencia entre reglas, skills y workflows.
- Diferenciar inspección, análisis estático, pruebas y ejecución visual. Reportar cada una solo si se hizo.
- En el cierre resumir cambio, archivos relevantes, comprobación y limitaciones observadas.
