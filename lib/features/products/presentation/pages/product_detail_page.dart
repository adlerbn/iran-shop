import 'package:iran_shop_hub/features/products/presentation/widgets/product_detail_view.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iran_shop_hub/core/di/service_locator.dart';
import 'package:iran_shop_hub/features/products/presentation/bloc/product_detail_bloc.dart';
import 'package:material_ui/material_ui.dart';

class ProductDetailPage extends StatelessWidget {
  const ProductDetailPage({required this.productId, super.key});

  final int productId;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<ProductDetailBloc>()
        ..add(ProductDetailRequested(productId)),
      child: ProductDetailView(productId: productId),
    );
  }
}
