import 'dart:async';

import 'package:injectable/injectable.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:iran_shop_hub/core/analytics/analytics_service.dart';
import 'package:iran_shop_hub/core/analytics/crash_reporting_service.dart';
import 'package:iran_shop_hub/features/favorites/domain/repositories/favorites_repository.dart';
import 'package:iran_shop_hub/features/products/domain/entities/product_detail.dart';
import 'package:iran_shop_hub/features/products/domain/repositories/product_repository.dart';

sealed class ProductDetailEvent extends Equatable {
  const ProductDetailEvent();

  @override
  List<Object?> get props => [];
}

final class ProductDetailRequested extends ProductDetailEvent {
  const ProductDetailRequested(this.productId);

  final int productId;

  @override
  List<Object?> get props => [productId];
}

final class ProductDetailImageSelected extends ProductDetailEvent {
  const ProductDetailImageSelected(this.index);

  final int index;

  @override
  List<Object?> get props => [index];
}

final class ProductDetailFavoriteToggled extends ProductDetailEvent {
  const ProductDetailFavoriteToggled();
}

final class ProductDetailFavoritesSynced extends ProductDetailEvent {
  const ProductDetailFavoritesSynced(this.favoriteIds);

  final Set<int> favoriteIds;

  @override
  List<Object?> get props => [favoriteIds];
}

enum ProductDetailStatus { initial, loading, loaded, notFound, failure }

class ProductDetailState extends Equatable {
  const ProductDetailState({
    this.status = ProductDetailStatus.initial,
    this.detail,
    this.selectedImageIndex = 0,
    this.errorMessage,
  });

  final ProductDetailStatus status;
  final ProductDetail? detail;
  final int selectedImageIndex;
  final String? errorMessage;

  ProductDetailState copyWith({
    ProductDetailStatus? status,
    ProductDetail? detail,
    int? selectedImageIndex,
    String? Function()? errorMessage,
  }) {
    return ProductDetailState(
      status: status ?? this.status,
      detail: detail ?? this.detail,
      selectedImageIndex: selectedImageIndex ?? this.selectedImageIndex,
      errorMessage: errorMessage != null ? errorMessage() : this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, detail, selectedImageIndex, errorMessage];
}

@injectable
class ProductDetailBloc extends Bloc<ProductDetailEvent, ProductDetailState> {
  ProductDetailBloc({
    required this._productRepository,
    required this._favoritesRepository,
    required this._analytics,
    required this._crashReporting,
  })  : super(const ProductDetailState()) {
    on<ProductDetailRequested>(_onRequested);
    on<ProductDetailImageSelected>(_onImageSelected);
    on<ProductDetailFavoriteToggled>(_onFavoriteToggled);
    on<ProductDetailFavoritesSynced>(_onFavoritesSynced);

    _favoriteIdsSub = _productRepository.watchFavoriteIds().listen(
          (ids) => add(ProductDetailFavoritesSynced(ids)),
        );
  }

  final ProductRepository _productRepository;
  final FavoritesRepository _favoritesRepository;
  final AnalyticsService _analytics;
  final CrashReportingService _crashReporting;
  StreamSubscription<Set<int>>? _favoriteIdsSub;

  Future<void> _onRequested(
    ProductDetailRequested event,
    Emitter<ProductDetailState> emit,
  ) async {
    emit(
      state.copyWith(
        status: ProductDetailStatus.loading,
        selectedImageIndex: 0,
        errorMessage: () => null,
      ),
    );
    try {
      final detail = await _productRepository.getProductById(event.productId);
      if (detail == null) {
        emit(state.copyWith(status: ProductDetailStatus.notFound));
        return;
      }

      emit(
        state.copyWith(
          status: ProductDetailStatus.loaded,
          detail: detail,
          selectedImageIndex: 0,
        ),
      );

      await _analytics.logViewProduct(
        productId: detail.summary.id,
        productName: detail.summary.name,
        category: detail.summary.categoryName,
        price: detail.summary.price,
      );
    } catch (e, st) {
      await _crashReporting.recordError(e, st, reason: 'ProductDetailRequested');
      emit(
        state.copyWith(
          status: ProductDetailStatus.failure,
          errorMessage: () => 'خطا در دریافت اطلاعات محصول: $e',
        ),
      );
    }
  }

  void _onImageSelected(
    ProductDetailImageSelected event,
    Emitter<ProductDetailState> emit,
  ) {
    final detail = state.detail;
    if (detail == null) return;
    if (event.index < 0 || event.index >= detail.images.length) return;
    emit(state.copyWith(selectedImageIndex: event.index));
  }

  Future<void> _onFavoriteToggled(
    ProductDetailFavoriteToggled event,
    Emitter<ProductDetailState> emit,
  ) async {
    final detail = state.detail;
    if (detail == null) return;
    try {
      final added = await _favoritesRepository.toggleFavorite(detail.summary.id);
      await _analytics.logAddToFavorites(
        productId: detail.summary.id,
        productName: detail.summary.name,
        added: added,
      );
    } catch (e, st) {
      await _crashReporting.recordError(e, st, reason: 'DetailFavoriteToggle');
    }
  }

  void _onFavoritesSynced(
    ProductDetailFavoritesSynced event,
    Emitter<ProductDetailState> emit,
  ) {
    final detail = state.detail;
    if (detail == null) return;
    final isFav = event.favoriteIds.contains(detail.summary.id);
    if (isFav != detail.summary.isFavorite) {
      emit(
        state.copyWith(
          detail: detail.copyWith(
            summary: detail.summary.copyWith(isFavorite: isFav),
          ),
        ),
      );
    }
  }

  @override
  Future<void> close() async {
    await _favoriteIdsSub?.cancel();
    await super.close();
  }
}
