import 'dart:async';

import 'package:injectable/injectable.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:iran_shop_hub/core/analytics/analytics_service.dart';
import 'package:iran_shop_hub/features/favorites/domain/repositories/favorites_repository.dart';
import 'package:iran_shop_hub/features/products/domain/entities/product_summary.dart';

part 'favorites_state.dart';

@injectable
class FavoritesCubit extends Cubit<FavoritesState> {
  FavoritesCubit({
    required this._repository,
    required this._analytics,
  })  : super(const FavoritesState()) {
    _sub = _repository.watchFavorites().listen((items) {
      emit(state.copyWith(items: items, isLoading: false));
    });
  }

  final FavoritesRepository _repository;
  final AnalyticsService _analytics;
  StreamSubscription<List<ProductSummary>>? _sub;

  Future<void> toggleFavorite(ProductSummary product) async {
    final added = await _repository.toggleFavorite(product.id);
    await _analytics.logAddToFavorites(
      productId: product.id,
      productName: product.name,
      added: added,
    );
  }

  Future<void> removeFavorite(ProductSummary product) async {
    await _repository.removeFavorite(product.id);
    await _analytics.logAddToFavorites(
      productId: product.id,
      productName: product.name,
      added: false,
    );
  }

  @override
  Future<void> close() async {
    await _sub?.cancel();
    await super.close();
  }
}
