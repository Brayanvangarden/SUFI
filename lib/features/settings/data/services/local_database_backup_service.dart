import 'dart:io';
import 'dart:typed_data';

import 'package:drift/native.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sqlite3/sqlite3.dart';

import '../../../../core/database/app_database.dart';
import '../../../../core/database/app_database_file.dart';
import '../../../../core/database/app_database_session.dart';

const _maximumBackupSizeBytes = 64 * 1024 * 1024;

class LocalDatabaseBackupService {
  final AppDatabase database;
  final DateTime Function() _now;
  final Future<Directory> Function() _temporaryDirectory;
  final Future<Directory> Function() _documentsDirectory;
  final Future<File> Function() _databaseFile;

  LocalDatabaseBackupService(
    this.database, {
    DateTime Function()? now,
    Future<Directory> Function()? temporaryDirectory,
    Future<Directory> Function()? documentsDirectory,
    Future<File> Function()? databaseFile,
  }) : _now = now ?? DateTime.now,
       _temporaryDirectory = temporaryDirectory ?? getTemporaryDirectory,
       _documentsDirectory =
           documentsDirectory ?? getApplicationDocumentsDirectory,
       _databaseFile = databaseFile ?? getAppDatabaseFile;

  Future<Uint8List> createSnapshot() async {
    final temporaryDirectory = await _temporaryDirectory();
    final snapshot = File(
      '${temporaryDirectory.path}${Platform.pathSeparator}'
      'sufi-snapshot-${_now().microsecondsSinceEpoch}.sqlite',
    );

    try {
      await database.customSelect('PRAGMA wal_checkpoint(FULL)').get();
      await database.customStatement('VACUUM INTO ?', [snapshot.path]);
      _validateDatabase(snapshot.path, acceptedVersions: {9});
      final size = await snapshot.length();
      if (size > _maximumBackupSizeBytes) {
        throw const FormatException(
          'La copia supera el límite de 64 MB permitido.',
        );
      }
      return await snapshot.readAsBytes();
    } finally {
      if (await snapshot.exists()) {
        await snapshot.delete();
      }
    }
  }

  Future<DatabaseRestoreTransaction> installBackup(
    Uint8List backupBytes, {
    required AppDatabaseSession session,
  }) async {
    if (backupBytes.isEmpty || backupBytes.length > _maximumBackupSizeBytes) {
      throw const FormatException('El tamaño de la copia no es válido.');
    }

    final directory = await _documentsDirectory();
    final token = _now().microsecondsSinceEpoch;
    final separator = Platform.pathSeparator;
    final staged = File(
      '${directory.path}$separator.sufi-restore-$token.sqlite',
    );
    final safetySnapshot = File(
      '${directory.path}$separator.sufi-safety-$token.sqlite',
    );
    final displacedDatabase = File(
      '${directory.path}$separator.sufi-previous-$token.sqlite',
    );
    final activeDatabase = await _databaseFile();

    try {
      await staged.writeAsBytes(backupBytes, flush: true);
      final sourceVersion = _validateDatabase(
        staged.path,
        acceptedVersions: {8, 9},
      );
      if (sourceVersion == 8) {
        await _migrateCandidate(staged);
      }
      _validateDatabase(staged.path, acceptedVersions: {9});

      final safetyBytes = await createSnapshot();
      await safetySnapshot.writeAsBytes(safetyBytes, flush: true);
      _validateDatabase(safetySnapshot.path, acceptedVersions: {9});

      await session.close();
      if (await activeDatabase.exists()) {
        await activeDatabase.rename(displacedDatabase.path);
      }

      try {
        await staged.rename(activeDatabase.path);
        _validateDatabase(activeDatabase.path, acceptedVersions: {9});
      } catch (_) {
        if (await activeDatabase.exists()) {
          await activeDatabase.delete();
        }
        if (await displacedDatabase.exists()) {
          await displacedDatabase.rename(activeDatabase.path);
        } else if (await safetySnapshot.exists()) {
          await safetySnapshot.copy(activeDatabase.path);
        }
        rethrow;
      }

      return DatabaseRestoreTransaction(
        activeDatabase: activeDatabase,
        displacedDatabase: displacedDatabase,
        safetySnapshot: safetySnapshot,
      );
    } finally {
      if (await staged.exists()) {
        await staged.delete();
      }
    }
  }

  Future<void> _migrateCandidate(File staged) async {
    final candidate = AppDatabase.forTesting(NativeDatabase(staged));
    try {
      await candidate.select(candidate.products).get();
      await candidate.select(candidate.inventoryMovements).get();
      await candidate.select(candidate.appSettings).getSingle();
    } finally {
      await candidate.close();
    }
  }

  int _validateDatabase(String path, {required Set<int> acceptedVersions}) {
    final file = File(path);
    if (!file.existsSync() || file.lengthSync() == 0) {
      throw const FormatException('El archivo de respaldo está vacío.');
    }
    if (file.lengthSync() > _maximumBackupSizeBytes) {
      throw const FormatException(
        'La copia supera el límite de 64 MB permitido.',
      );
    }

    Database? candidate;
    try {
      candidate = sqlite3.open(path, mode: OpenMode.readOnly);
      final version = candidate.userVersion;
      if (!acceptedVersions.contains(version)) {
        throw FormatException(
          'La versión del respaldo ($version) no es compatible con SUFI.',
        );
      }

      final integrity = candidate
          .select('PRAGMA integrity_check')
          .first
          .columnAt(0);
      if (integrity != 'ok') {
        throw const FormatException(
          'La base de datos del respaldo no pasó la verificación de integridad.',
        );
      }

      final tables = candidate
          .select("SELECT name FROM sqlite_master WHERE type = 'table'")
          .map((row) => row['name'] as String)
          .toSet();
      if (!tables.containsAll({'products', 'inventory_movements'})) {
        throw const FormatException(
          'El archivo seleccionado no corresponde a una copia de SUFI.',
        );
      }
      if (version == 9 && !tables.contains('app_settings')) {
        throw const FormatException(
          'El respaldo de SUFI no contiene la configuración requerida.',
        );
      }

      final productColumns = candidate
          .select('PRAGMA table_info(products)')
          .map((row) => row['name'] as String)
          .toSet();
      if (!productColumns.containsAll({
        'id',
        'name',
        'current_quantity',
        'optimal_quantity',
        'minimum_quantity',
        'price',
        'unit',
        'is_active',
        'created_at',
        'updated_at',
        'brand',
        'expiration_date',
      })) {
        throw const FormatException(
          'La tabla de productos del respaldo no es compatible con SUFI.',
        );
      }
      return version;
    } on SqliteException catch (error) {
      throw FormatException('No se pudo leer la base SQLite: $error');
    } finally {
      candidate?.close();
    }
  }
}

class DatabaseRestoreTransaction {
  final File activeDatabase;
  final File displacedDatabase;
  final File safetySnapshot;
  bool _completed = false;

  DatabaseRestoreTransaction({
    required this.activeDatabase,
    required this.displacedDatabase,
    required this.safetySnapshot,
  });

  Future<void> commit() async {
    if (_completed) return;
    if (await displacedDatabase.exists()) {
      await displacedDatabase.delete();
    }
    if (await safetySnapshot.exists()) {
      await safetySnapshot.delete();
    }
    _completed = true;
  }

  Future<void> rollback(AppDatabaseSession activeSession) async {
    if (_completed) return;
    await activeSession.close();
    if (await activeDatabase.exists()) {
      await activeDatabase.delete();
    }

    if (await displacedDatabase.exists()) {
      await displacedDatabase.rename(activeDatabase.path);
    } else if (await safetySnapshot.exists()) {
      await safetySnapshot.copy(activeDatabase.path);
    } else {
      throw StateError('No se encontró la copia preventiva para recuperar.');
    }
    if (await safetySnapshot.exists()) {
      await safetySnapshot.delete();
    }
    _completed = true;
  }
}
