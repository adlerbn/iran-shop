part of 'product_detail_bloc.dart';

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
