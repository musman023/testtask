import 'package:get/get.dart';
import '../services/api_service.dart';
import '../models/product_model.dart';

class CategoryController extends GetxController {
  final ApiService _apiService = ApiService();

  final RxList<Category> categories = <Category>[].obs;
  final RxBool isLoading = false.obs;
  final RxString searchQuery = ''.obs;
  final RxList<Category> filteredCategories = <Category>[].obs;

  @override
  void onInit() {
    super.onInit();
    loadCategories();
  }

  Future<void> loadCategories() async {
    try {
      isLoading.value = true;
      final response = await _apiService.getCategories();
      categories.value = response;
      filteredCategories.value = response;
    } catch (e) {
      Get.snackbar('Error', 'Failed to load categories');
    } finally {
      isLoading.value = false;
    }
  }

  void searchCategories(String query) {
    searchQuery.value = query;
    if (query.isEmpty) {
      filteredCategories.value = categories;
    } else {
      final filtered = categories.where((category) {
        return category.name.toLowerCase().contains(query.toLowerCase()) ||
            category.slug.toLowerCase().contains(query.toLowerCase());
      }).toList();
      filteredCategories.value = filtered;
    }
  }

  void clearSearch() {
    searchQuery.value = '';
    filteredCategories.value = categories;
  }
}
