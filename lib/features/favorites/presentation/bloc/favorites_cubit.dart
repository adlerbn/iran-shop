import 'dart:async';

import 'package:injectable/injectable.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:iran_shop_hub/features/favorites/domain/usecases/change_product_favorite.dart';
import 'package:iran_shop_hub/features/favorites/domain/repositories/favorites_repository.dart';
import 'package:iran_shop_hub/features/products/domain/entities/product_summary.dart';

part 'favorites_state.dart';

@injectable
class FavoritesCubit extends Cubit<FavoritesState> {
  FavoritesCubit({
    required this._repository,
    required this._changeFavorite,
  })  : super(const FavoritesState()) {
    _sub = _repository.watchFavorites().listen((items) {
      emit(state.copyWith(items: items, isLoading: false));
    });
  }

  final FavoritesRepository _repository;
  final ChangeProductFavorite _changeFavorite;
  StreamSubscription<List<ProductSummary>>? _sub;

  Future<void> toggleFavorite(ProductSummary product) => _changeFavorite.toggle(product);

  Future<void> removeFavorite(ProductSummary product) => _changeFavorite.remove(product);

  @override
  Future<void> close() async {
    await _sub?.cancel();
    await super.close();
  }
}
