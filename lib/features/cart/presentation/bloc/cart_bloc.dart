import 'package:iran_shop_hub/features/cart/domain/usecases/clear_cart_use_case.dart';
import 'package:iran_shop_hub/features/cart/domain/usecases/remove_from_cart_use_case.dart';
import 'package:iran_shop_hub/features/cart/domain/usecases/update_cart_quantity_use_case.dart';
import 'package:iran_shop_hub/features/cart/domain/usecases/add_to_cart_use_case.dart';
import 'package:iran_shop_hub/features/cart/domain/usecases/watch_cart_use_case.dart';
import 'package:iran_shop_hub/l10n/app_language.dart';
import 'dart:async';

import 'package:injectable/injectable.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:iran_shop_hub/core/analytics/analytics_service.dart';
import 'package:iran_shop_hub/core/analytics/crash_reporting_service.dart';
import 'package:iran_shop_hub/features/cart/domain/entities/cart_item.dart';
import 'package:iran_shop_hub/features/cart/domain/entities/cart_mutation_status.dart';
import 'package:iran_shop_hub/features/products/domain/entities/product_summary.dart';

part 'cart_event.dart';
part 'cart_state.dart';
part 'events/cart_started.dart';
part 'events/cart_items_updated.dart';
part 'events/cart_item_added.dart';
part 'events/cart_item_quantity_updated.dart';
part 'events/cart_item_removed.dart';
part 'events/cart_cleared.dart';


@injectable
class CartBloc extends Bloc<CartEvent, CartState> {
  CartBloc({
    required this._watchCart,
    required this._addToCart,
    required this._updateCartQuantity,
    required this._removeFromCart,
    required this._clearCart,
    required this._analytics,
    required this._crashReporting,
  })  : super(const CartState()) {
    on<CartStarted>(_onStarted);
    on<_CartItemsUpdated>(_onItemsUpdated);
    on<CartItemAdded>(_onItemAdded);
    on<CartItemQuantityUpdated>(_onQuantityUpdated);
    on<CartItemRemoved>(_onItemRemoved);
    on<CartCleared>(_onCleared);
  }

  final WatchCartUseCase _watchCart;
  final AddToCartUseCase _addToCart;
  final UpdateCartQuantityUseCase _updateCartQuantity;
  final RemoveFromCartUseCase _removeFromCart;
  final ClearCartUseCase _clearCart;
  final AnalyticsService _analytics;
  final CrashReportingService _crashReporting;
  StreamSubscription<List<CartItem>>? _sub;

  void _onStarted(CartStarted event, Emitter<CartState> emit) {
    _sub?.cancel();
    _sub = _watchCart().listen(
          (items) => add(_CartItemsUpdated(items)),
        );
  }

  void _onItemsUpdated(_CartItemsUpdated event, Emitter<CartState> emit) {
    emit(state.copyWith(items: event.items, isLoading: false));
  }

  Future<void> _onItemAdded(
    CartItemAdded event,
    Emitter<CartState> emit,
  ) async {
    try {
      final result = await _addToCart(
        event.product.id,
        delta: event.delta,
      );
      switch (result.status) {
        case CartMutationStatus.success:
          if (event.delta > 0) {
            await _analytics.logAddToCart(
              productId: event.product.id,
              productName: event.product.name,
              quantity: result.newQuantity,
              price: event.product.price,
            );
          }
          emit(
            state.copyWith(
              feedbackMessage: () => event.delta > 0
                  ? appLanguage.strings.addedToCartItems(result.newQuantity)
                  : appLanguage.strings.cartQuantityUpdated,
              feedbackIsError: false,
              feedbackId: state.feedbackId + 1,
            ),
          );
        case CartMutationStatus.outOfStock:
          emit(
            state.copyWith(
              feedbackMessage: () => appLanguage.strings.thisProductIsOutOfStock,
              feedbackIsError: true,
              feedbackId: state.feedbackId + 1,
            ),
          );
        case CartMutationStatus.maxStockReached:
          emit(
            state.copyWith(
              feedbackMessage: () =>
                  appLanguage.strings.youHaveSelectedAllAvailableUnits(result.availableStock),
              feedbackIsError: true,
              feedbackId: state.feedbackId + 1,
            ),
          );
        case CartMutationStatus.productNotFound:
          emit(
            state.copyWith(
              feedbackMessage: () => appLanguage.strings.productNotFound,
              feedbackIsError: true,
              feedbackId: state.feedbackId + 1,
            ),
          );
      }
    } catch (e, st) {
      await _crashReporting.recordError(e, st, reason: 'CartItemAdded');
    }
  }

  Future<void> _onQuantityUpdated(
    CartItemQuantityUpdated event,
    Emitter<CartState> emit,
  ) async {
    try {
      final result =
          await _updateCartQuantity(event.productId, event.quantity);
      if (result.status == CartMutationStatus.maxStockReached) {
        emit(
          state.copyWith(
            feedbackMessage: () =>
                appLanguage.strings.orderQuantityCannotExceedTheUnitsAvailable(result.availableStock),
            feedbackIsError: true,
            feedbackId: state.feedbackId + 1,
          ),
        );
      }
    } catch (e, st) {
      await _crashReporting.recordError(e, st, reason: 'CartQuantityUpdated');
    }
  }

  Future<void> _onItemRemoved(
    CartItemRemoved event,
    Emitter<CartState> emit,
  ) async {
    await _removeFromCart(event.productId);
  }

  Future<void> _onCleared(CartCleared event, Emitter<CartState> emit) async {
    await _clearCart();
  }

  @override
  Future<void> close() async {
    await _sub?.cancel();
    await super.close();
  }
}
