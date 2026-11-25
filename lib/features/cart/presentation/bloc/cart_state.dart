part of 'cart_bloc.dart';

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
