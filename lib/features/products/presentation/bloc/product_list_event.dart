import 'package:equatable/equatable.dart';
import 'package:iran_shop_hub/features/products/domain/entities/product_filter.dart';
import 'package:iran_shop_hub/features/products/domain/entities/product_summary.dart';

part 'events/product_list_started.dart';
part 'events/product_list_refreshed.dart';
part 'events/product_list_next_page_requested.dart';
part 'events/product_list_search_changed.dart';
part 'events/product_list_filter_applied.dart';
part 'events/product_list_filters_cleared.dart';
part 'events/product_list_favorite_toggled.dart';
part 'events/product_list_favorites_synced.dart';

sealed class ProductListEvent extends Equatable {
  const ProductListEvent();

  @override
  List<Object?> get props => [];
}
