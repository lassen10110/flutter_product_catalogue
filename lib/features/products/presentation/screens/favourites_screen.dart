import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../core/routes/app_routes.dart';
import '../../state/product_controller.dart';
import '../widgets/catalogue_state_view.dart';
import '../widgets/product_card.dart';

class FavouritesScreen extends StatelessWidget {
  const FavouritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<ProductController>();
    final products = controller.favouriteProducts;

    return Scaffold(
      appBar: AppBar(title: const Text('Favourites')),
      body: SafeArea(
        child: products.isEmpty
            ? CatalogueMessageView(
                icon: Icons.favorite_border,
                title: 'No favourites yet',
                message: 'Tap the heart on a product to keep it close at hand.',
                actionLabel: 'Browse products',
                onAction: () => Navigator.of(context).pop(),
              )
            : GridView.builder(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
                gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                  maxCrossAxisExtent: 260,
                  mainAxisExtent: 330,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                ),
                itemCount: products.length,
                itemBuilder: (context, index) {
                  final product = products[index];
                  return ProductCard(
                    product: product,
                    isFavourite: true,
                    onPressed: () => Navigator.of(
                      context,
                    ).pushNamed(AppRoutes.productDetails, arguments: product),
                    onFavouritePressed: () =>
                        controller.toggleFavourite(product.id),
                  );
                },
              ),
      ),
    );
  }
}
