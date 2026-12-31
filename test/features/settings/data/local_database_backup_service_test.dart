import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sqlite3/sqlite3.dart' as sqlite;
import 'package:sufi/core/database/app_database.dart';
import 'package:sufi/core/database/app_database_session.dart';
import 'package:sufi/features/settings/data/services/local_database_backup_service.dart';

void main() {
  setUpAll(() {
    // These cases intentionally open isolated databases to test file replacement.
    driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
  });

  test('respalda y restaura productos, historial y preferencias', () async {
    final directory = await Directory.systemTemp.createTemp(
      'sufi-backup-test-',
    );
    final temporaryDirectory = Directory(
      '${directory.path}${Platform.pathSeparator}temp',
    );
    await temporaryDirectory.create();
    final activeFile = File(
      '${directory.path}${Platform.pathSeparator}sufi_database.sqlite',
    );
    final sourceFile = File(
      '${directory.path}${Platform.pathSeparator}source.sqlite',
    );
    final activeDatabase = AppDatabase.forTesting(NativeDatabase(activeFile));
    final sourceDatabase = AppDatabase.forTesting(NativeDatabase(sourceFile));
    AppDatabaseSession? session;
    AppDatabase? restoredDatabase;
    addTearDown(() async {
      await restoredDatabase?.close();
      if (session != null) {
        await session.close();
      } else {
        await activeDatabase.close();
      }
      await sourceDatabase.close();
      await directory.delete(recursive: true);
    });
    await _seed(activeDatabase, 'Anterior');
    await _seed(sourceDatabase, 'Restaurado');
    await (sourceDatabase.update(sourceDatabase.appSettings)
          ..where((settings) => settings.id.equals(1)))
        .write(const AppSettingsCompanion(homeName: Value('Copia externa')));

    final sourceService = _service(
      sourceDatabase,
      directory,
      temporaryDirectory,
      sourceFile,
    );
    final backupBytes = await sourceService.createSnapshot();

    final activeService = _service(
      activeDatabase,
      directory,
      temporaryDirectory,
      activeFile,
    );
    session = AppDatabaseSession(activeDatabase);
    final transaction = await activeService.installBackup(
      backupBytes,
      session: session,
    );

    restoredDatabase = AppDatabase.forTesting(NativeDatabase(activeFile));
    final products = await restoredDatabase
        .select(restoredDatabase.products)
        .get();
    final movements = await restoredDatabase
        .select(restoredDatabase.inventoryMovements)
        .get();
    final settings = await restoredDatabase
        .select(restoredDatabase.appSettings)
        .getSingle();

    expect(products.map((product) => product.name), ['Restaurado']);
    expect(movements, hasLength(1));
    expect(settings.homeName, 'Copia externa');
    await transaction.commit();
  });

  test('puede revertir la restauración y recuperar la base anterior', () async {
    final directory = await Directory.systemTemp.createTemp(
      'sufi-rollback-test-',
    );
    final temporaryDirectory = Directory(
      '${directory.path}${Platform.pathSeparator}temp',
    );
    await temporaryDirectory.create();
    final activeFile = File(
      '${directory.path}${Platform.pathSeparator}sufi_database.sqlite',
    );
    final sourceFile = File(
      '${directory.path}${Platform.pathSeparator}source.sqlite',
    );
    final activeDatabase = AppDatabase.forTesting(NativeDatabase(activeFile));
    final sourceDatabase = AppDatabase.forTesting(NativeDatabase(sourceFile));
    AppDatabaseSession? session;
    AppDatabase? restoredDatabase;
    addTearDown(() async {
      await restoredDatabase?.close();
      if (session != null) {
        await session.close();
      } else {
        await activeDatabase.close();
      }
      await sourceDatabase.close();
      await directory.delete(recursive: true);
    });

    await _seed(activeDatabase, 'Anterior');
    await _seed(sourceDatabase, 'Copia');
    final backup = await _service(
      sourceDatabase,
      directory,
      temporaryDirectory,
      sourceFile,
    ).createSnapshot();
    final activeSession = AppDatabaseSession(activeDatabase);
    session = activeSession;
    final transaction = await _service(
      activeDatabase,
      directory,
      temporaryDirectory,
      activeFile,
    ).installBackup(backup, session: activeSession);

    restoredDatabase = AppDatabase.forTesting(NativeDatabase(activeFile));
    expect(
      (await restoredDatabase.select(restoredDatabase.products).get())
          .single
          .name,
      'Copia',
    );
    await transaction.rollback(AppDatabaseSession(restoredDatabase));

    restoredDatabase = AppDatabase.forTesting(NativeDatabase(activeFile));
    expect(
      (await restoredDatabase.select(restoredDatabase.products).get())
          .single
          .name,
      'Anterior',
    );
  });

  test('migra y restaura una copia SUFI v8', () async {
    final directory = await Directory.systemTemp.createTemp(
      'sufi-v8-backup-test-',
    );
    final temporaryDirectory = Directory(
      '${directory.path}${Platform.pathSeparator}temp',
    );
    await temporaryDirectory.create();
    final activeFile = File(
      '${directory.path}${Platform.pathSeparator}sufi_database.sqlite',
    );
    final backupFile = File(
      '${directory.path}${Platform.pathSeparator}legacy.sqlite',
    );
    final activeDatabase = AppDatabase.forTesting(NativeDatabase(activeFile));
    AppDatabaseSession? session;
    AppDatabase? restoredDatabase;
    addTearDown(() async {
      await restoredDatabase?.close();
      if (session != null) {
        await session.close();
      } else {
        await activeDatabase.close();
      }
      await directory.delete(recursive: true);
    });

    await _seed(activeDatabase, 'Anterior');
    _createV8Backup(backupFile);
    final activeSession = AppDatabaseSession(activeDatabase);
    session = activeSession;
    final transaction = await _service(
      activeDatabase,
      directory,
      temporaryDirectory,
      activeFile,
    ).installBackup(await backupFile.readAsBytes(), session: activeSession);

    restoredDatabase = AppDatabase.forTesting(NativeDatabase(activeFile));
    final products = await restoredDatabase
        .select(restoredDatabase.products)
        .get();
    final movements = await restoredDatabase
        .select(restoredDatabase.inventoryMovements)
        .get();
    final settings = await restoredDatabase
        .select(restoredDatabase.appSettings)
        .getSingle();
    final version = await restoredDatabase
        .customSelect('PRAGMA user_version')
        .getSingle();

    expect(products.single.name, 'Respaldo v8');
    expect(movements, hasLength(1));
    expect(settings.homeName, 'Mi hogar');
    expect(version.data['user_version'], 9);
    await transaction.commit();
  });

  test(
    'rechaza archivos inválidos sin cerrar ni reemplazar la base actual',
    () async {
      final directory = await Directory.systemTemp.createTemp(
        'sufi-invalid-backup-test-',
      );
      final temporaryDirectory = Directory(
        '${directory.path}${Platform.pathSeparator}temp',
      );
      await temporaryDirectory.create();
      final activeFile = File(
        '${directory.path}${Platform.pathSeparator}sufi_database.sqlite',
      );
      final database = AppDatabase.forTesting(NativeDatabase(activeFile));
      final session = AppDatabaseSession(database);
      addTearDown(() async {
        await session.close();
        await directory.delete(recursive: true);
      });
      await _seed(database, 'Conservar');
      final service = _service(
        database,
        directory,
        temporaryDirectory,
        activeFile,
      );

      await expectLater(
        service.installBackup(Uint8List.fromList([1, 2, 3]), session: session),
        throwsFormatException,
      );

      expect(
        (await database.select(database.products).get()).single.name,
        'Conservar',
      );
    },
  );
}

LocalDatabaseBackupService _service(
  AppDatabase database,
  Directory documents,
  Directory temporary,
  File databaseFile,
) {
  return LocalDatabaseBackupService(
    database,
    temporaryDirectory: () async => temporary,
    documentsDirectory: () async => documents,
    databaseFile: () async => databaseFile,
  );
}

Future<void> _seed(AppDatabase database, String name) async {
  await database.delete(database.inventoryMovements).go();
  await database.delete(database.products).go();
  final now = DateTime(2026, 1, 1);
  final productId = await database
      .into(database.products)
      .insert(
        ProductsCompanion.insert(
          name: name,
          currentQuantity: 5,
          optimalQuantity: 10,
          minimumQuantity: 2,
          price: 100,
          unit: 'kg',
          createdAt: now,
          updatedAt: now,
        ),
      );
  await database
      .into(database.inventoryMovements)
      .insert(
        InventoryMovementsCompanion.insert(
          productId: productId,
          movementType: 'entry',
          quantity: 5,
          previousStock: 0,
          newStock: 5,
          createdAt: now,
        ),
      );
}

void _createV8Backup(File file) {
  final database = sqlite.sqlite3.open(file.path);
  try {
    database.execute('''
      CREATE TABLE products (
        id INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL,
        description TEXT,
        brand TEXT,
        expiration_date INTEGER,
        category_id INTEGER,
        current_quantity REAL NOT NULL,
        optimal_quantity REAL NOT NULL,
        minimum_quantity REAL NOT NULL,
        price INTEGER NOT NULL,
        unit TEXT NOT NULL,
        is_active INTEGER NOT NULL DEFAULT 1,
        created_at INTEGER NOT NULL,
        updated_at INTEGER NOT NULL
      )
    ''');
    database.execute('''
      CREATE TABLE inventory_movements (
        id INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
        product_id INTEGER NOT NULL REFERENCES products(id),
        movement_type TEXT NOT NULL,
        quantity REAL NOT NULL,
        previous_stock REAL NOT NULL,
        new_stock REAL NOT NULL,
        description TEXT,
        created_at INTEGER NOT NULL
      )
    ''');
    database.execute('''
      INSERT INTO products (
        id, name, current_quantity, optimal_quantity, minimum_quantity,
        price, unit, created_at, updated_at
      ) VALUES (42, 'Respaldo v8', 4, 8, 2, 1000, 'kg', 1, 1)
    ''');
    database.execute('''
      INSERT INTO inventory_movements (
        id, product_id, movement_type, quantity, previous_stock,
        new_stock, created_at
      ) VALUES (7, 42, 'entry', 4, 0, 4, 1)
    ''');
    database.execute('PRAGMA user_version = 8');
  } finally {
    database.close();
  }
}
