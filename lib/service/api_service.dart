import 'dart:convert';

import 'package:http/http.dart' as http;

import '../model/product.dart';

class ApiService {
  Future<List<Product>> getProducts() async {
    final response = await http.get(
      Uri.parse("https://dummyjson.com/products"),
    );

    if (response.statusCode == 200) {
      final jsonData = jsonDecode(response.body);

      List products = jsonData["products"];

      return products.map((e) => Product.fromJson(e)).toList();
    } else {
      throw Exception("Gagal mengambil data");
    }
  }
}
