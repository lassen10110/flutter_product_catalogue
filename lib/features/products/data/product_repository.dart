import '../models/product.dart';
import 'product_service.dart';

abstract interface class ProductRepository {
  Future<List<Product>> getProducts();
}

class RemoteProductRepository implements ProductRepository {
  const RemoteProductRepository(this._service);

  final ProductService _service;

  @override
  Future<List<Product>> getProducts() => _service.fetchProducts();
}
