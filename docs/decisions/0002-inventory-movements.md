# ADR-0002: registrar movimientos de inventario en SQLite

- Estado: implementado.
- Contexto: cambiar stock directamente desde formularios de producto no conserva un historial ni evidencia el stock anterior/posterior.
- Decisión: agregar `inventory_movements` relacionada a Products con `ON DELETE RESTRICT`. Guardar tipo, cantidad positiva, stock previo/nuevo, descripción y fecha. Para ajuste, `quantity` guarda la magnitud absoluta de la diferencia y `new_stock` guarda el conteo físico. Un ajuste sin cambio se rechaza y no crea fila.
- Consistencia: la datasource lee y valida stock, aplica compare-and-set del producto e inserta el movimiento en una transacción Drift/SQLite. La falla en la segunda escritura revierte la primera. Operaciones concurrentes no pueden confirmar ambas contra el mismo stock previo.
- UI: acceso desde Productos y detalle; historial filtrable por producto, tipo y rango de fechas, ordenado más reciente primero. Detalles solo lectura. La operación invalida providers de productos e historial para refrescar las vistas.
- Migración: schema version 2 → 3 crea solo `inventory_movements`; conserva registros de Products. Instalaciones nuevas crean ambas tablas.
- Consecuencias: el historial permanece asociado y bloquea eliminación normal del producto. No se implementa edición/borrado de movimientos ni sincronización remota.
- Validación: `flutter test --no-pub` ejecutó 20 pruebas incluyendo migración, rollback, concurrencia, FK restrictiva, filtros y refresco Riverpod. `flutter analyze --no-pub` no encontró errores; reportó dos avisos preexistentes en `create_product_page.dart` y `test/widget_test.dart`. El APK debug Android compiló correctamente.
