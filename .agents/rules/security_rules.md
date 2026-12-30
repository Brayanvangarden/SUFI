# Reglas de seguridad

- Sufi persiste información local de productos. Mantenerla en almacenamiento de la app y no registrar nombres, precios o cantidades reales en logs innecesarios.
- Validar datos antes de persistirlos; aplicar límites y tipos que coincidan con la tabla. Evitar interpolar valores de usuario en SQL crudo.
- No guardar tokens/credenciales en Dart, assets, repositorio, preferencias sin protección o documentación. No hay backend/auth comprobable actualmente.
- Conservar aislamiento de sandbox de SQLite y APIs parametrizadas de Drift. Cualquier exportación/importación futura requiere diseño explícito de privacidad y validación.
- No pedir ni exponer archivos de bases reales para debugging si un test reproducible con datos sintéticos basta.
- No afirmar cifrado, respaldo seguro o control de acceso: no están implementados/verificados en el repositorio observado.
