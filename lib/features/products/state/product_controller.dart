import 'package:flutter/foundation.dart';

import '../data/favourite_storage.dart';
import '../data/product_repository.dart';
import '../models/product.dart';

enum ProductStatus { initial, loading, success, failure }

class ProductController extends ChangeNotifier {
  ProductController({required this.repository, required this.favouriteStorage});

  final ProductRepository repository;
  final FavouriteStorage favouriteStorage;
  final Set<int> _favouriteIds = <int>{};

  ProductStatus _status = ProductStatus.initial;
  List<Product> _products = const [];
  String _searchQuery = '';
  String? _errorMessage;

  ProductStatus get status => _status;
  String get searchQuery => _searchQuery;
  String? get errorMessage => _errorMessage;

  List<Product> get favouriteProducts => _products
      .where((product) => _favouriteIds.contains(product.id))
      .toList(growable: false);

  List<Product> get visibleProducts {
    final query = _searchQuery.trim().toLowerCase();
    if (query.isEmpty) return _products;

    return _products
        .where((product) => product.name.toLowerCase().contains(query))
        .toList(growable: false);
  }

  bool isFavourite(int productId) => _favouriteIds.contains(productId);

  Future<void> initialize() async {
    await _restoreFavourites();
    await loadProducts();
  }

  Future<void> loadProducts() async {
    _status = ProductStatus.loading;
    _errorMessage = null;
    notifyListeners();

    try {
      _products = await repository.getProducts();
      _status = ProductStatus.success;
    } on Exception {
      _status = ProductStatus.failure;
      _errorMessage =
          'We could not load the catalogue. Check your connection and try again.';
    }

    notifyListeners();
  }

  void setSearchQuery(String value) {
    if (_searchQuery == value) return;
    _searchQuery = value;
    notifyListeners();
  }

  Future<void> toggleFavourite(int productId) async {
    if (!_favouriteIds.add(productId)) {
      _favouriteIds.remove(productId);
    }
    notifyListeners();

    try {
      await favouriteStorage.writeFavouriteIds(_favouriteIds);
    } on Exception {
      // Favourites remain available for this session if persistence fails.
    }
  }

  Future<void> _restoreFavourites() async {
    try {
      _favouriteIds
        ..clear()
        ..addAll(await favouriteStorage.readFavouriteIds());
      notifyListeners();
    } on Exception {
      // A storage failure must not prevent the catalogue from loading.
    }
  }
}
