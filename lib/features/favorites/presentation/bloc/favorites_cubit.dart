import 'package:iran_shop_hub/features/favorites/domain/usecases/watch_favorites_use_case.dart';
import 'dart:async';

import 'package:injectable/injectable.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:iran_shop_hub/features/favorites/domain/usecases/change_product_favorite_use_case.dart';
import 'package:iran_shop_hub/features/products/domain/entities/product_summary.dart';

part 'favorites_state.dart';

@injectable
class FavoritesCubit extends Cubit<FavoritesState> {
  FavoritesCubit({
    required this._watchFavorites,
    required this._changeFavorite,
  })  : super(const FavoritesState()) {
    _sub = _watchFavorites().listen((items) {
      emit(state.copyWith(items: items, isLoading: false));
    });
  }

  final WatchFavoritesUseCase _watchFavorites;
  final ChangeProductFavoriteUseCase _changeFavorite;
  StreamSubscription<List<ProductSummary>>? _sub;

  Future<void> toggleFavorite(ProductSummary product) => _changeFavorite.toggle(product);

  Future<void> removeFavorite(ProductSummary product) => _changeFavorite.remove(product);

  @override
  Future<void> close() async {
    await _sub?.cancel();
    await super.close();
  }
}
