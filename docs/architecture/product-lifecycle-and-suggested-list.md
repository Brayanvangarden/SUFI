# Ciclo de vida de productos y lista sugerida

## Productos activos y archivados

`ProductLocalDataSource.getProducts()` devuelve solo productos activos por defecto. Inicio, Productos, Compras y el selector al registrar movimientos consumen esa lista. El historial solicita todos los productos para conservar el filtro por nombre aunque el producto esté archivado; los movimientos consultan el producto relacionado para mostrar su nombre.

Archivar actualiza `isActive` a `false` y `updatedAt`, sin borrar la fila ni sus movimientos. La operación **Archivar** se aplica a cualquier producto. La fuente de datos de movimientos verifica que el producto exista y esté activo antes de registrar una entrada, salida o ajuste.

La lectura de productos no agrega muestras cuando encuentra la tabla vacía. Las muestras configuradas por `AppDatabase` al crear la base o migrar desde versiones anteriores siguen siendo parte de la inicialización.

## Formulario

Las cantidades actuales, mínimas y óptimas aceptan coma o punto decimal, son obligatorias y no pueden ser negativas. La cantidad mínima no puede superar la óptima. El precio es obligatorio, entero y no negativo. Al editar, la cantidad actual es de solo lectura; las existencias cambian mediante movimientos.

## Lista sugerida

La clasificación se centraliza en `StockStatusCalculator`:

| Estado | Regla | Sección |
|---|---|---|
| Agotado | existencia `<= 0` | Hace falta |
| Bajo mínimo | existencia `< mínima` | Hace falta |
| Queda poco | existencia `>= mínima`, `< óptima` y `<= (mínima + óptima) / 2` | Queda poco (opcional) |
| Suficiente | los demás valores | Sin sugerencia |

Las dos secciones incluyen solo productos activos. En la sección opcional las casillas comienzan desmarcadas y su selección vive solo mientras la pantalla permanece en memoria. Marcar una casilla no persiste una compra ni actualiza el stock.

Cada producto muestra existencia, cantidad sugerida, precio unitario y subtotal. Cada subtotal se redondea a colones enteros. El total de **Hace falta** incluye todos sus productos; el total seleccionado suma ese total y los subtotales opcionales marcados. Si una sección no tiene productos no se muestra. Si no hay ninguna sugerencia, se informa que no hay productos para incluir.

Compartir usa `share_plus` y genera texto local con todos los productos de **Hace falta**, los opcionales marcados y el total seleccionado. SUFI solo sugiere la lista; no registra ni ejecuta compras.

Inicio muestra por separado cuántos productos hacen falta y cuántos quedan poco. La pantalla y los cálculos usan datos locales y no requieren Internet.

## Productos de muestra

Se agregan Leche, Café y Huevos para **Hace falta**, además de Banano, Tomates y Pasta para **Queda poco**. La migración de versión 5 agrega Pañales agotados, Mantequilla bajo la mínima, Atún en la mínima y Gel de baño en **Queda poco**. Las bases existentes reciben solo los nombres que no tenían registrados. Una base nueva recibe todos los ejemplos junto con los productos base.

## Verificación

Las pruebas cubren los límites de cero, igualdad con la mínima, punto medio, valor superior al punto medio y mínima igual a óptima. También verifican exclusión de archivados de la lista, redondeo, selección opcional y contenido compartido.
