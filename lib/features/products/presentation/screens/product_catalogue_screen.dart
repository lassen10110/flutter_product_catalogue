import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../core/routes/app_routes.dart';
import '../../../../core/theme/theme_controller.dart';
import '../../state/product_controller.dart';
import '../widgets/catalogue_state_view.dart';
import '../widgets/product_card.dart';

class ProductCatalogueScreen extends StatefulWidget {
  const ProductCatalogueScreen({super.key});

  @override
  State<ProductCatalogueScreen> createState() => _ProductCatalogueScreenState();
}

class _ProductCatalogueScreenState extends State<ProductCatalogueScreen> {
  final _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<ProductController>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Discover'),
        actions: [
          IconButton(
            tooltip: 'View favourites',
            onPressed: () =>
                Navigator.of(context).pushNamed(AppRoutes.favourites),
            icon: const Icon(Icons.favorite_outline),
          ),
          const _ThemeModeMenu(),
          const SizedBox(width: 8),
        ],
      ),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
              child: SearchBar(
                controller: _searchController,
                hintText: 'Search products',
                leading: const Icon(Icons.search),
                trailing: [
                  if (controller.searchQuery.isNotEmpty)
                    IconButton(
                      tooltip: 'Clear search',
                      onPressed: () {
                        _searchController.clear();
                        controller.setSearchQuery('');
                      },
                      icon: const Icon(Icons.close),
                    ),
                ],
                onChanged: controller.setSearchQuery,
              ),
            ),
            Expanded(child: _buildContent(controller)),
          ],
        ),
      ),
    );
  }

  Widget _buildContent(ProductController controller) {
    return switch (controller.status) {
      ProductStatus.initial ||
      ProductStatus.loading => const CatalogueLoadingView(),
      ProductStatus.failure => CatalogueMessageView(
        icon: Icons.cloud_off_outlined,
        title: 'Unable to load products',
        message: controller.errorMessage ?? 'Something went wrong.',
        actionLabel: 'Try again',
        onAction: controller.loadProducts,
      ),
      ProductStatus.success => _buildProducts(controller),
    };
  }

  Widget _buildProducts(ProductController controller) {
    final products = controller.visibleProducts;
    if (products.isEmpty) {
      final isSearching = controller.searchQuery.trim().isNotEmpty;
      return CatalogueMessageView(
        icon: isSearching ? Icons.search_off : Icons.inventory_2_outlined,
        title: isSearching ? 'No matches found' : 'No products available',
        message: isSearching
            ? 'Try another product name or clear your search.'
            : 'New products will appear here when they are available.',
        actionLabel: isSearching ? 'Clear search' : null,
        onAction: isSearching
            ? () {
                _searchController.clear();
                controller.setSearchQuery('');
              }
            : null,
      );
    }

    return RefreshIndicator(
      onRefresh: controller.loadProducts,
      child: GridView.builder(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
        physics: const AlwaysScrollableScrollPhysics(),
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
            isFavourite: controller.isFavourite(product.id),
            onPressed: () => Navigator.of(
              context,
            ).pushNamed(AppRoutes.productDetails, arguments: product),
            onFavouritePressed: () => controller.toggleFavourite(product.id),
          );
        },
      ),
    );
  }
}

class _ThemeModeMenu extends StatelessWidget {
  const _ThemeModeMenu();

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<ThemeController>();

    return PopupMenuButton<ThemeMode>(
      tooltip: 'Choose theme',
      initialValue: controller.themeMode,
      onSelected: controller.setThemeMode,
      icon: Icon(_themeIcon(controller.themeMode)),
      itemBuilder: (context) => const [
        PopupMenuItem(
          value: ThemeMode.system,
          child: ListTile(
            contentPadding: EdgeInsets.zero,
            leading: Icon(Icons.brightness_auto_outlined),
            title: Text('System theme'),
          ),
        ),
        PopupMenuItem(
          value: ThemeMode.light,
          child: ListTile(
            contentPadding: EdgeInsets.zero,
            leading: Icon(Icons.light_mode_outlined),
            title: Text('Light theme'),
          ),
        ),
        PopupMenuItem(
          value: ThemeMode.dark,
          child: ListTile(
            contentPadding: EdgeInsets.zero,
            leading: Icon(Icons.dark_mode_outlined),
            title: Text('Dark theme'),
          ),
        ),
      ],
    );
  }

  IconData _themeIcon(ThemeMode mode) {
    return switch (mode) {
      ThemeMode.system => Icons.brightness_auto_outlined,
      ThemeMode.light => Icons.light_mode_outlined,
      ThemeMode.dark => Icons.dark_mode_outlined,
    };
  }
}
