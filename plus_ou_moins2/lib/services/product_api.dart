import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:plus_ou_moins/models/Product/Product.dart';
import 'package:plus_ou_moins/services/productSource.dart';

class ApiProductService implements Productsource {
  static String url = "https://dummyjson.com/products?limit=200";
  
  @override
  Future<List<Product>> loadProducts() async {
    http.Response response = await http.get(
      Uri.parse(url),
      headers: { 'Accept': 'application/json'},
    ).timeout(
      Duration(seconds: 10),
      onTimeout: () => http.Response('Error', 408));
    if (response.statusCode == 200)
    {
      try {
        List<dynamic> products = jsonDecode(response.body)["products"];

        return products.map((json) => Product.fromJson(json)).toList();
      } catch (e) {
        throw Exception("Erreur lors du parse : $e");
      }
      
    } else {
      throw Exception("Bad status when request api");
    }
  }
}