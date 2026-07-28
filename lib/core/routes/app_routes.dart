import 'package:flutter/material.dart';

import '../../features/products/models/product.dart';
import '../../features/products/presentation/screens/favourites_screen.dart';
import '../../features/products/presentation/screens/product_catalogue_screen.dart';
import '../../features/products/presentation/screens/product_details_screen.dart';

abstract final class AppRoutes {
  static const catalogue = '/';
  static const favourites = '/favourites';
  static const productDetails = '/product-details';

  static Route<void> onGenerateRoute(RouteSettings settings) {
    return switch (settings.name) {
      catalogue => MaterialPageRoute<void>(
        builder: (_) => const ProductCatalogueScreen(),
        settings: settings,
      ),
      favourites => MaterialPageRoute<void>(
        builder: (_) => const FavouritesScreen(),
        settings: settings,
      ),
      productDetails when settings.arguments is Product =>
        MaterialPageRoute<void>(
          builder: (_) =>
              ProductDetailsScreen(product: settings.arguments! as Product),
          settings: settings,
        ),
      _ => MaterialPageRoute<void>(
        builder: (_) => const ProductCatalogueScreen(),
        settings: settings,
      ),
    };
  }
}
