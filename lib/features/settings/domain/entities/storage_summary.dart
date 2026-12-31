class StorageSummary {
  final int productCount;
  final int movementCount;
  final int databaseSizeBytes;
  final DateTime? lastBackupAt;
  final String? lastBackupName;
  final int? lastBackupSizeBytes;

  const StorageSummary({
    required this.productCount,
    required this.movementCount,
    required this.databaseSizeBytes,
    required this.lastBackupAt,
    required this.lastBackupName,
    required this.lastBackupSizeBytes,
  });
}
