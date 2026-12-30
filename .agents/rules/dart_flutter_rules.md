# Reglas Dart y Flutter

- Respetar Dart SDK constraint `^3.13.2` y paquetes fijados por `pubspec.lock`; la sesión observada reportó Dart 3.14.4/Flutter 3.50.4. No ajustar SDK/toolchain como parte de una feature.
- Usar `material_ui` según el código actual. No migrar imports ni APIs a otra librería por intuición.
- Mantener widgets pequeños y declarativos. Elegir `ConsumerWidget`/`ConsumerStatefulWidget` cuando se lea Riverpod; usar `const` donde proceda.
- No dejar controllers/listeners sin liberar. Proteger continuaciones async con `context.mounted` cuando se acceda a `BuildContext` después de `await`.
- Representar carga, error y vacío explícitamente mediante `AsyncValue` o el mecanismo ya usado.
- Validar y normalizar entradas en los bordes. No depender únicamente de `double.tryParse` para reglas de negocio.
- No añadir lógica de dominio a widgets; no hacer trabajo pesado síncrono durante `build`.
- Ejecutar `dart format` solo en archivos del cambio. Tratar warnings/deprecations existentes con alcance acotado y reportarlos si no pertenecen a la tarea.
- Usar textos en español y UTF-8. Verificar caracteres acentuados y símbolos monetarios; el repositorio contiene cadenas con mojibake.
