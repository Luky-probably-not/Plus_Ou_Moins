import 'package:plus_ou_moins/models/Product/Product.dart';

abstract class Productsource {
  Future<List<Product>> loadProducts();
}