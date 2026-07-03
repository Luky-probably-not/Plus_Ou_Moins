import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:plus_ou_moins/models/Product/Product.dart';
import 'package:plus_ou_moins/services/productSource.dart';

class LocalProductService implements Productsource {
  
  @override
  Future<List<Product>> loadProducts() async {
    var fileContent = await rootBundle.loadString("lib/assets/products.json");
    try {
      List<dynamic> products = jsonDecode(fileContent);

      return products.map((json) => Product.fromJson(json)).toList();
    } catch (e){
      throw Exception("Erreur lors du parse : $e");
    }
  }
}
