# Marca del producto

La marca es un dato opcional de cada producto. Se captura y edita en el formulario, se guarda en la columna nullable `products.brand` y se muestra en el detalle del producto y en la lista sugerida. Los registros existentes conservan sus datos y quedan con marca vacía tras la migración.

La base pasa a la versión 7 mediante una migración que agrega la columna; la generación de `app_database.g.dart` y la validación automatizada están pendientes de ejecutarse en un entorno Dart disponible.
