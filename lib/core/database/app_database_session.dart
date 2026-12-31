import 'app_database.dart';

class AppDatabaseSession {
  AppDatabaseSession(this.database);

  final AppDatabase database;
  Future<void>? _closeFuture;

  Future<void> close() => _closeFuture ??= database.close();
}
