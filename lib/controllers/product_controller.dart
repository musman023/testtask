import 'package:get/get.dart';
import 'package:flutter/material.dart';
import '../models/product_model.dart';
import '../services/api_service.dart';

class ProductController extends GetxController {
  final ApiService _apiService = ApiService();

  final RxList<Product> products = <Product>[].obs;
  final RxList<Product> filteredProducts = <Product>[].obs;
  final RxList<Product> favorites = <Product>[].obs;
  final RxBool isLoading = false.obs;
  final RxString searchQuery = ''.obs;
  final RxString selectedCategory = ''.obs;
  final RxString errorMessage = ''.obs;

  @override
  void onInit() {
    super.onInit();
    loadProducts();
  }

  Future<void> loadProducts() async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      final response = await _apiService.getProducts();

      products.value = response.products;
      filteredProducts.value = response.products;
    } catch (e) {
      errorMessage.value = 'Failed to load products: $e';
      Get.snackbar(
        'Error',
        'Failed to load products: $e',
        duration: Duration(seconds: 5),
        snackPosition: SnackPosition.TOP,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> loadProductsByCategory(String category) async {
    try {
      isLoading.value = true;
      errorMessage.value = '';
      selectedCategory.value = category;

      final response = await _apiService.getProductsByCategory(category);
      filteredProducts.value = response.products;
    } catch (e) {
      errorMessage.value = 'Failed to load products by category: $e';
      Get.snackbar(
        'Error',
        'Failed to load products by category: $e',
        duration: Duration(seconds: 5),
        snackPosition: SnackPosition.TOP,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } finally {
      isLoading.value = false;
    }
  }

  void searchProducts(String query) {
    searchQuery.value = query;
    if (query.isEmpty) {
      if (selectedCategory.value.isEmpty) {
        filteredProducts.value = products;
      } else {
        loadProductsByCategory(selectedCategory.value);
      }
    } else {
      final filtered = products.where((product) {
        return product.title.toLowerCase().contains(query.toLowerCase()) ||
            product.brand.toLowerCase().contains(query.toLowerCase()) ||
            product.category.toLowerCase().contains(query.toLowerCase());
      }).toList();
      filteredProducts.value = filtered;
    }
  }

  void toggleFavorite(Product product) {
    if (favorites.any((p) => p.id == product.id)) {
      favorites.removeWhere((p) => p.id == product.id);
    } else {
      favorites.add(product);
    }
  }

  bool isFavorite(Product product) {
    return favorites.any((p) => p.id == product.id);
  }

  void clearSearch() {
    searchQuery.value = '';
    if (selectedCategory.value.isEmpty) {
      filteredProducts.value = products;
    } else {
      loadProductsByCategory(selectedCategory.value);
    }
  }

  void clearCategory() {
    selectedCategory.value = '';
    filteredProducts.value = products;
  }

  void retryLoadProducts() {
    loadProducts();
  }

  void resetToAllProducts() {
    selectedCategory.value = '';
    searchQuery.value = '';
    filteredProducts.value = products;
  }

  void returnToMainProducts() {
    selectedCategory.value = '';
    searchQuery.value = '';
    filteredProducts.value = products;

    if (products.isEmpty) {
      loadProducts();
    }
  }
}
