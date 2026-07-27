import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../core/routes/app_routes.dart';
import '../core/theme/app_theme.dart';
import '../features/products/data/favourite_storage.dart';
import '../features/products/data/product_repository.dart';
import '../features/products/data/product_service.dart';
import '../features/products/state/product_controller.dart';

class ProductCatalogueApp extends StatelessWidget {
  const ProductCatalogueApp({
    this.repository,
    this.favouriteStorage,
    super.key,
  });

  final ProductRepository? repository;
  final FavouriteStorage? favouriteStorage;

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => ProductController(
        repository: repository ?? RemoteProductRepository(ProductService()),
        favouriteStorage:
            favouriteStorage ?? SharedPreferencesFavouriteStorage(),
      )..initialize(),
      child: MaterialApp(
        title: 'Product Catalogue',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light,
        darkTheme: AppTheme.dark,
        themeMode: ThemeMode.system,
        initialRoute: AppRoutes.catalogue,
        onGenerateRoute: AppRoutes.onGenerateRoute,
      ),
    );
  }
}
