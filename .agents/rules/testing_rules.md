# Reglas de pruebas

- Suite actual: `flutter_test`; hay pruebas unitarias para `StockStatusCalculator`, pruebas SQLite in-memory de movimientos y `test/widget_test.dart` monta la app sin aserciones funcionales relevantes.
- Cubrir lógica de Domain con tests unitarios; interacciones de widgets con tests de widget; persistencia y rutas críticas con tests de integración cuando existan requisitos claros.
- En persistencia, usar base Drift de prueba/in-memory y verificar creación, lectura, actualización, borrado y migración sin tocar datos de usuario.
- Añadir casos límite: cero, límite mínimo, decimales, entrada inválida, lista vacía, fallo de consulta y navegación relevante.
- No hacer dependientes de red, dispositivo físico, reloj global ni orden externo. Inyectar/aislar dependencias cuando el patrón actual lo permita.
- Ejecutar `flutter analyze` y `flutter test` tras cambios de código cuando sea posible. Distinguir fallos preexistentes del delta; no modificar producción solo para silenciar el baseline fuera del alcance.
- No afirmar cobertura porcentual sin medirla. Una prueba ejecutada con error de infraestructura no cuenta como pasada.
