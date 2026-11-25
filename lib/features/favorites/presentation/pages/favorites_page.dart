import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:iran_shop_hub/core/design_system/app_tokens.dart';
import 'package:iran_shop_hub/core/design_system/widgets/app_common_widgets.dart';
import 'package:iran_shop_hub/features/favorites/presentation/bloc/favorites_cubit.dart';
import 'package:iran_shop_hub/features/products/presentation/widgets/product_card.dart';
import 'package:material_ui/material_ui.dart';

class FavoritesPage extends StatelessWidget {
  const FavoritesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final crossAxisCount = width >= 900 ? 4 : (width >= 600 ? 3 : 2);

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'علاقه‌مندی‌ها',
          style: TextStyle(fontWeight: FontWeight.w800),
        ),
      ),
      body: BlocBuilder<FavoritesCubit, FavoritesState>(
        builder: (context, state) {
          if (state.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (state.items.isEmpty) {
            return AppEmptyState(
              icon: Icons.favorite_border_rounded,
              title: 'لیست علاقه‌مندی‌ها خالی است',
              subtitle:
                  'محصولات موردعلاقه خود را با لمس آیکون قلب ذخیره کنید تا همیشه در دسترس باشند.',
              actionLabel: 'مشاهده محصولات',
              onAction: () => context.go('/products'),
            );
          }

          return GridView.builder(
            padding: const EdgeInsets.all(AppSpacing.md),
            itemCount: state.items.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: crossAxisCount,
              mainAxisSpacing: AppSpacing.sm,
              crossAxisSpacing: AppSpacing.sm,
              mainAxisExtent: 278,
            ),
            itemBuilder: (context, index) {
              final product = state.items[index];
              return ProductCard(
                product: product,
                onTap: () => context.push('/products/${product.id}'),
                onToggleFavorite: () =>
                    context.read<FavoritesCubit>().removeFavorite(product),
              );
            },
          );
        },
      ),
    );
  }
}
