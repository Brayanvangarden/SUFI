enum MovementType {
  entry,
  exit,
  adjustment;

  String get label => switch (this) {
    MovementType.entry => 'Entrada',
    MovementType.exit => 'Salida',
    MovementType.adjustment => 'Ajuste',
  };
}
