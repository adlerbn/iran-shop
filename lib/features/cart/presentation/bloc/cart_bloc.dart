import 'dart:async';

import 'package:injectable/injectable.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:iran_shop_hub/core/analytics/analytics_service.dart';
import 'package:iran_shop_hub/core/analytics/crash_reporting_service.dart';
import 'package:iran_shop_hub/features/cart/domain/entities/cart_item.dart';
import 'package:iran_shop_hub/features/cart/domain/repositories/cart_repository.dart';
import 'package:iran_shop_hub/features/products/domain/entities/product_summary.dart';

sealed class CartEvent extends Equatable {
  const CartEvent();

  @override
  List<Object?> get props => [];
}

final class CartStarted extends CartEvent {
  const CartStarted();
}

final class _CartItemsUpdated extends CartEvent {
  const _CartItemsUpdated(this.items);

  final List<CartItem> items;

  @override
  List<Object?> get props => [items];
}

final class CartItemAdded extends CartEvent {
  const CartItemAdded(this.product, {this.delta = 1});

  final ProductSummary product;
  final int delta;

  @override
  List<Object?> get props => [product, delta];
}

final class CartItemQuantityUpdated extends CartEvent {
  const CartItemQuantityUpdated(this.productId, this.quantity);

  final int productId;
  final int quantity;

  @override
  List<Object?> get props => [productId, quantity];
}

final class CartItemRemoved extends CartEvent {
  const CartItemRemoved(this.productId);

  final int productId;

  @override
  List<Object?> get props => [productId];
}

final class CartCleared extends CartEvent {
  const CartCleared();
}

class CartState extends Equatable {
  const CartState({
    this.items = const [],
    this.isLoading = true,
    this.feedbackMessage,
    this.feedbackIsError = false,
    this.feedbackId = 0,
  });

  final List<CartItem> items;
  final bool isLoading;
  final String? feedbackMessage;
  final bool feedbackIsError;
  final int feedbackId;

  int get totalItemsCount =>
      items.fold<int>(0, (sum, item) => sum + item.quantity);

  int get totalPrice =>
      items.fold<int>(0, (sum, item) => sum + item.lineTotal);

  int quantityFor(int productId) {
    for (final item in items) {
      if (item.product.id == productId) return item.quantity;
    }
    return 0;
  }

  CartState copyWith({
    List<CartItem>? items,
    bool? isLoading,
    String? Function()? feedbackMessage,
    bool? feedbackIsError,
    int? feedbackId,
  }) {
    return CartState(
      items: items ?? this.items,
      isLoading: isLoading ?? this.isLoading,
      feedbackMessage:
          feedbackMessage != null ? feedbackMessage() : this.feedbackMessage,
      feedbackIsError: feedbackIsError ?? this.feedbackIsError,
      feedbackId: feedbackId ?? this.feedbackId,
    );
  }

  @override
  List<Object?> get props => [
        items,
        isLoading,
        feedbackMessage,
        feedbackIsError,
        feedbackId,
      ];
}

@injectable
class CartBloc extends Bloc<CartEvent, CartState> {
  CartBloc({
    required this._repository,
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

  final CartRepository _repository;
  final AnalyticsService _analytics;
  final CrashReportingService _crashReporting;
  StreamSubscription<List<CartItem>>? _sub;

  void _onStarted(CartStarted event, Emitter<CartState> emit) {
    _sub?.cancel();
    _sub = _repository.watchCartItems().listen(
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
      final result = await _repository.addToCart(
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
                  ? 'به سبد خرید اضافه شد (${result.newQuantity} عدد)'
                  : 'تعداد در سبد خرید به‌روزرسانی شد',
              feedbackIsError: false,
              feedbackId: state.feedbackId + 1,
            ),
          );
        case CartMutationStatus.outOfStock:
          emit(
            state.copyWith(
              feedbackMessage: () => 'این محصول در حال حاضر ناموجود است.',
              feedbackIsError: true,
              feedbackId: state.feedbackId + 1,
            ),
          );
        case CartMutationStatus.maxStockReached:
          emit(
            state.copyWith(
              feedbackMessage: () =>
                  'حداکثر موجودی قابل سفارش (${result.availableStock} عدد) انتخاب شده است.',
              feedbackIsError: true,
              feedbackId: state.feedbackId + 1,
            ),
          );
        case CartMutationStatus.productNotFound:
          emit(
            state.copyWith(
              feedbackMessage: () => 'محصول یافت نشد.',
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
          await _repository.updateQuantity(event.productId, event.quantity);
      if (result.status == CartMutationStatus.maxStockReached) {
        emit(
          state.copyWith(
            feedbackMessage: () =>
                'تعداد سفارش نمی‌تواند بیشتر از موجودی (${result.availableStock} عدد) باشد.',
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
    await _repository.removeFromCart(event.productId);
  }

  Future<void> _onCleared(CartCleared event, Emitter<CartState> emit) async {
    await _repository.clearCart();
  }

  @override
  Future<void> close() async {
    await _sub?.cancel();
    await super.close();
  }
}
