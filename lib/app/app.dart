import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../core/routes/app_routes.dart';
import '../core/theme/app_theme.dart';
import '../core/theme/theme_controller.dart';
import '../core/theme/theme_storage.dart';
import '../features/products/data/favourite_storage.dart';
import '../features/products/data/product_repository.dart';
import '../features/products/data/product_service.dart';
import '../features/products/state/product_controller.dart';

class ProductCatalogueApp extends StatelessWidget {
  const ProductCatalogueApp({
    this.repository,
    this.favouriteStorage,
    this.themeStorage,
    super.key,
  });

  final ProductRepository? repository;
  final FavouriteStorage? favouriteStorage;
  final ThemeStorage? themeStorage;

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => ProductController(
            repository: repository ?? RemoteProductRepository(ProductService()),
            favouriteStorage:
                favouriteStorage ?? SharedPreferencesFavouriteStorage(),
          )..initialize(),
        ),
        ChangeNotifierProvider(
          create: (_) => ThemeController(
            storage: themeStorage ?? SharedPreferencesThemeStorage(),
          )..initialize(),
        ),
      ],
      child: Consumer<ThemeController>(
        builder: (context, themeController, _) {
          return MaterialApp(
            title: 'Product Catalogue',
            debugShowCheckedModeBanner: false,
            theme: AppTheme.light,
            darkTheme: AppTheme.dark,
            themeMode: themeController.themeMode,
            initialRoute: AppRoutes.catalogue,
            onGenerateRoute: AppRoutes.onGenerateRoute,
          );
        },
      ),
    );
  }
}
