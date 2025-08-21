import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/category_controller.dart';
import '../models/product_model.dart';
import 'products_by_category_screen.dart';

class CategoriesScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final CategoryController controller = Get.find();

    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          Container(
            padding: EdgeInsets.only(top: 50, left: 20, right: 20, bottom: 20),
            child: Column(
              children: [
                Text(
                  'Categories',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    fontFamily: 'serif',
                  ),
                ),
                SizedBox(height: 20),
                Container(
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey.shade300),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: TextField(
                    onChanged: controller.searchCategories,
                    decoration: InputDecoration(
                      hintText: 'Search categories...',
                      prefixIcon: Icon(Icons.search, color: Colors.grey),
                      border: InputBorder.none,
                      contentPadding: EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 12,
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 10),
                Obx(
                  () => Text(
                    '${controller.filteredCategories.length} results found',
                    style: TextStyle(color: Colors.grey.shade600, fontSize: 14),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: Obx(() {
              if (controller.isLoading.value) {
                return Center(child: CircularProgressIndicator());
              }

              if (controller.filteredCategories.isEmpty) {
                return Center(
                  child: Text(
                    'No categories found',
                    style: TextStyle(fontSize: 18, color: Colors.grey),
                  ),
                );
              }

              return GridView.builder(
                padding: EdgeInsets.symmetric(horizontal: 20),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                  childAspectRatio: 1.2,
                ),
                itemCount: controller.filteredCategories.length,
                itemBuilder: (context, index) {
                  final category = controller.filteredCategories[index];
                  return CategoryCard(category: category);
                },
              );
            }),
          ),
        ],
      ),
    );
  }
}

class CategoryCard extends StatelessWidget {
  final Category category;

  const CategoryCard({Key? key, required this.category}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Get.to(() => ProductsByCategoryScreen(category: category.slug));
      },
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 8,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: Stack(
            children: [
              Container(
                width: double.infinity,
                height: double.infinity,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: _getCategoryColors(category.slug),
                  ),
                ),
                child: _getCategoryIcon(category.slug),
              ),

              Positioned(
                bottom: 16,
                left: 16,
                child: Text(
                  category.name,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  List<Color> _getCategoryColors(String category) {
    switch (category.toLowerCase()) {
      case 'smartphones':
        return [Colors.blue.shade800, Colors.blue.shade600];
      case 'laptops':
        return [Colors.grey.shade800, Colors.grey.shade600];
      case 'fragrances':
        return [Colors.purple.shade800, Colors.purple.shade600];
      case 'skincare':
        return [Colors.pink.shade800, Colors.pink.shade600];
      case 'groceries':
        return [Colors.green.shade800, Colors.green.shade600];
      case 'home-decoration':
        return [Colors.orange.shade800, Colors.orange.shade600];
      case 'furniture':
        return [Colors.brown.shade800, Colors.brown.shade600];
      case 'tops':
        return [Colors.red.shade800, Colors.red.shade600];
      case 'womens-dresses':
        return [Colors.pink.shade600, Colors.pink.shade400];
      case 'womens-shoes':
        return [Colors.purple.shade600, Colors.purple.shade400];
      case 'mens-shirts':
        return [Colors.blue.shade600, Colors.blue.shade400];
      case 'mens-shoes':
        return [Colors.grey.shade600, Colors.grey.shade400];
      case 'mens-watches':
        return [Colors.black, Colors.grey.shade800];
      case 'womens-watches':
        return [Colors.pink.shade400, Colors.pink.shade200];
      case 'womens-bags':
        return [Colors.purple.shade400, Colors.purple.shade200];
      case 'womens-jewellery':
        return [Colors.amber.shade600, Colors.amber.shade400];
      case 'sunglasses':
        return [Colors.blue.shade400, Colors.blue.shade200];
      case 'automotive':
        return [Colors.red.shade600, Colors.red.shade400];
      case 'motorcycle':
        return [Colors.orange.shade600, Colors.orange.shade400];
      case 'lighting':
        return [Colors.yellow.shade600, Colors.yellow.shade400];
      case 'beauty':
        return [Colors.pink.shade700, Colors.pink.shade500];
      case 'kitchen-accessories':
        return [Colors.orange.shade700, Colors.orange.shade500];
      case 'mobile-accessories':
        return [Colors.blue.shade700, Colors.blue.shade500];
      case 'sports-accessories':
        return [Colors.green.shade700, Colors.green.shade500];
      case 'tablets':
        return [Colors.indigo.shade700, Colors.indigo.shade500];
      case 'vehicle':
        return [Colors.red.shade700, Colors.red.shade500];
      default:
        return [Colors.grey.shade600, Colors.grey.shade400];
    }
  }

  Widget _getCategoryIcon(String category) {
    switch (category.toLowerCase()) {
      case 'smartphones':
        return Icon(Icons.phone_iphone, color: Colors.white, size: 60);
      case 'laptops':
        return Icon(Icons.laptop, color: Colors.white, size: 60);
      case 'fragrances':
        return Icon(Icons.spa, color: Colors.white, size: 60);
      case 'skincare':
        return Icon(Icons.face, color: Colors.white, size: 60);
      case 'groceries':
        return Icon(Icons.shopping_cart, color: Colors.white, size: 60);
      case 'home-decoration':
        return Icon(Icons.home, color: Colors.white, size: 60);
      case 'furniture':
        return Icon(Icons.chair, color: Colors.white, size: 60);
      case 'tops':
        return Icon(Icons.checkroom, color: Colors.white, size: 60);
      case 'womens-dresses':
        return Icon(Icons.checkroom, color: Colors.white, size: 60);
      case 'womens-shoes':
        return Icon(Icons.sports_soccer, color: Colors.white, size: 60);
      case 'mens-shirts':
        return Icon(Icons.checkroom, color: Colors.white, size: 60);
      case 'mens-shoes':
        return Icon(Icons.sports_soccer, color: Colors.white, size: 60);
      case 'mens-watches':
        return Icon(Icons.watch, color: Colors.white, size: 60);
      case 'womens-watches':
        return Icon(Icons.watch, color: Colors.white, size: 60);
      case 'womens-bags':
        return Icon(Icons.work, color: Colors.white, size: 60);
      case 'womens-jewellery':
        return Icon(Icons.diamond, color: Colors.white, size: 60);
      case 'sunglasses':
        return Icon(Icons.remove_red_eye, color: Colors.white, size: 60);
      case 'automotive':
        return Icon(Icons.directions_car, color: Colors.white, size: 60);
      case 'motorcycle':
        return Icon(Icons.motorcycle, color: Colors.white, size: 60);
      case 'lighting':
        return Icon(Icons.lightbulb, color: Colors.white, size: 60);
      case 'beauty':
        return Icon(Icons.face, color: Colors.white, size: 60);
      case 'kitchen-accessories':
        return Icon(Icons.kitchen, color: Colors.white, size: 60);
      case 'mobile-accessories':
        return Icon(Icons.phone_android, color: Colors.white, size: 60);
      case 'sports-accessories':
        return Icon(Icons.sports_soccer, color: Colors.white, size: 60);
      case 'tablets':
        return Icon(Icons.tablet, color: Colors.white, size: 60);
      case 'vehicle':
        return Icon(Icons.directions_car, color: Colors.white, size: 60);
      default:
        return Icon(Icons.category, color: Colors.white, size: 60);
    }
  }
}
