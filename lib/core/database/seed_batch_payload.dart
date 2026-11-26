import 'package:iran_shop_hub/core/database/app_database.dart';

class SeedBatchPayload {
  const SeedBatchPayload({
    required this.categories,
    required this.products,
    required this.notifications,
  });

  final List<CategoriesCompanion> categories;
  final List<ProductsCompanion> products;
  final List<NotificationsCompanion> notifications;
}
