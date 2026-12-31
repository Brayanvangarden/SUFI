import '../../domain/entities/product.dart';
import '../../domain/services/product_expiry_reminder.dart';

class ProductSaveResult {
  final Product product;
  final ProductExpiryReminderStatus reminderStatus;

  const ProductSaveResult({
    required this.product,
    required this.reminderStatus,
  });
}

String? expiryReminderFeedback(ProductExpiryReminderStatus status) {
  return switch (status) {
    ProductExpiryReminderStatus.scheduled =>
      'Aviso de vencimiento programado para 14 días antes.',
    ProductExpiryReminderStatus.noExpirationDate ||
    ProductExpiryReminderStatus.cancelled => null,
    ProductExpiryReminderStatus.outsideReminderWindow =>
      'No se programó aviso porque ya pasó el momento del recordatorio.',
    ProductExpiryReminderStatus.permissionDenied =>
      'Activa las notificaciones del teléfono para recibir el aviso.',
    ProductExpiryReminderStatus.unsupportedPlatform =>
      'Los avisos de vencimiento solo están disponibles en Android.',
    ProductExpiryReminderStatus.failed =>
      'No se pudo programar el aviso de vencimiento.',
  };
}
