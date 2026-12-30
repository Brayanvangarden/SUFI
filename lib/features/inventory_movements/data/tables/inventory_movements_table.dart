import 'package:drift/drift.dart';

import '../../../products/data/tables/products_table.dart';

class InventoryMovements extends Table {
  IntColumn get id => integer().autoIncrement()();

  IntColumn get productId =>
      integer().references(Products, #id, onDelete: KeyAction.restrict)();

  TextColumn get movementType => text()();

  RealColumn get quantity => real()();

  RealColumn get previousStock => real()();

  RealColumn get newStock => real()();

  TextColumn get description => text().nullable()();

  DateTimeColumn get createdAt => dateTime()();

  @override
  List<String> get customConstraints => [
    "CHECK (movement_type IN ('entry', 'exit', 'adjustment'))",
    'CHECK (quantity > 0)',
    'CHECK (previous_stock >= 0)',
    'CHECK (new_stock >= 0)',
  ];
}
