import 'package:iran_shop_hub/l10n/app_language.dart';
import 'dart:async';

import 'package:injectable/injectable.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:iran_shop_hub/core/analytics/analytics_service.dart';
import 'package:iran_shop_hub/core/analytics/crash_reporting_service.dart';
import 'package:iran_shop_hub/features/favorites/domain/usecases/change_product_favorite.dart';
import 'package:iran_shop_hub/features/products/domain/entities/product_detail.dart';
import 'package:iran_shop_hub/features/products/domain/repositories/product_repository.dart';

part 'product_detail_event.dart';
part 'product_detail_state.dart';
part 'events/product_detail_requested.dart';
part 'events/product_detail_image_selected.dart';
part 'events/product_detail_favorite_toggled.dart';
part 'events/product_detail_favorites_synced.dart';
part 'product_detail_status.dart';



@injectable
class ProductDetailBloc extends Bloc<ProductDetailEvent, ProductDetailState> {
  ProductDetailBloc({
    required this._productRepository,
    required this._changeFavorite,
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
  final ChangeProductFavorite _changeFavorite;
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
          errorMessage: () => appLanguage.strings.couldNotLoadProductDetails(e),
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
      await _changeFavorite.toggle(detail.summary);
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
