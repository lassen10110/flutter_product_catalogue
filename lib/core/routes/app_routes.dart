import 'package:flutter/material.dart';

import '../../features/products/presentation/screens/product_catalogue_screen.dart';

abstract final class AppRoutes {
  static const catalogue = '/';
  static const productDetails = '/product-details';

  static Route<void> onGenerateRoute(RouteSettings settings) {
    return switch (settings.name) {
      catalogue => MaterialPageRoute<void>(
        builder: (_) => const ProductCatalogueScreen(),
        settings: settings,
      ),
      _ => MaterialPageRoute<void>(
        builder: (_) => const ProductCatalogueScreen(),
        settings: settings,
      ),
    };
  }
}
