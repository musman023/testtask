import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/product_model.dart';

class ApiService {
  static const String baseUrl = 'https://dummyjson.com';

  Future<ProductsResponse> getProducts({int limit = 100}) async {
    try {
      final url = '$baseUrl/products?limit=$limit';

      final response = await http.get(
        Uri.parse(url),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      );

      if (response.statusCode == 200) {
        final jsonData = json.decode(response.body);

        final productsResponse = ProductsResponse.fromJson(jsonData);

        return productsResponse;
      } else {
        throw Exception('Failed to load products: HTTP ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error fetching products: $e');
    }
  }

  Future<Product> getProduct(int id) async {
    try {
      final url = '$baseUrl/products/$id';

      final response = await http.get(
        Uri.parse(url),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      );

      if (response.statusCode == 200) {
        final jsonData = json.decode(response.body);
        return Product.fromJson(jsonData);
      } else {
        throw Exception('Failed to load product: HTTP ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error fetching product: $e');
    }
  }

  Future<List<Category>> getCategories() async {
    try {
      final url = '$baseUrl/products/categories';

      final response = await http.get(
        Uri.parse(url),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      );

      if (response.statusCode == 200) {
        List<dynamic> categoriesJson = json.decode(response.body);
        List<Category> categories = categoriesJson
            .map((json) => Category.fromJson(json))
            .toList();
        return categories;
      } else {
        throw Exception(
          'Failed to load categories: HTTP ${response.statusCode}',
        );
      }
    } catch (e) {
      throw Exception('Error fetching categories: $e');
    }
  }

  Future<ProductsResponse> getProductsByCategory(String category) async {
    try {
      final url = '$baseUrl/products/category/$category';

      final response = await http.get(
        Uri.parse(url),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      );

      if (response.statusCode == 200) {
        final jsonData = json.decode(response.body);
        return ProductsResponse.fromJson(jsonData);
      } else {
        throw Exception(
          'Failed to load products by category: HTTP ${response.statusCode}',
        );
      }
    } catch (e) {
      throw Exception('Error fetching products by category: $e');
    }
  }
}
