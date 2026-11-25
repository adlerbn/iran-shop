part of 'favorites_cubit.dart';

class FavoritesState extends Equatable {
  const FavoritesState({
    this.items = const [],
    this.isLoading = true,
  });

  final List<ProductSummary> items;
  final bool isLoading;

  FavoritesState copyWith({
    List<ProductSummary>? items,
    bool? isLoading,
  }) {
    return FavoritesState(
      items: items ?? this.items,
      isLoading: isLoading ?? this.isLoading,
    );
  }

  @override
  List<Object?> get props => [items, isLoading];
}
