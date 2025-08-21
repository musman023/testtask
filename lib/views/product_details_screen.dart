import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/product_controller.dart';
import '../models/product_model.dart';
import '../widgets/product_image_widget.dart';
import '../widgets/product_detail_row_widget.dart';
import '../widgets/product_tags_widget.dart';
import '../widgets/product_reviews_widget.dart';
import '../widgets/product_gallery_widget.dart';

class ProductDetailsScreen extends StatefulWidget {
  final Product product;

  const ProductDetailsScreen({Key? key, required this.product})
    : super(key: key);

  @override
  _ProductDetailsScreenState createState() => _ProductDetailsScreenState();
}

class _ProductDetailsScreenState extends State<ProductDetailsScreen> {
  @override
  Widget build(BuildContext context) {
    final ProductController controller = Get.find();

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Get.back(),
        ),
        title: Text(
          'Product Details',
          style: TextStyle(
            color: Colors.black,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ProductImageWidget(
              imageUrl: widget.product.images.isNotEmpty
                  ? widget.product.images.first
                  : '',
            ),
            Padding(
              padding: EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildProductHeader(controller),
                  SizedBox(height: 20),
                  _buildProductInformation(),

                  SizedBox(height: 30),
                  _buildDescriptionSection(),
                  SizedBox(height: 30),
                  ProductTagsWidget(tags: widget.product.tags),
                  SizedBox(height: 30),
                  ProductReviewsWidget(reviews: widget.product.reviews),
                  SizedBox(height: 30),
                  ProductGalleryWidget(images: widget.product.images),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProductHeader(ProductController controller) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          'Product Details:',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        Obx(
          () => IconButton(
            icon: Icon(
              controller.isFavorite(widget.product)
                  ? Icons.favorite
                  : Icons.favorite_border,
              color: controller.isFavorite(widget.product)
                  ? Colors.red
                  : Colors.grey,
              size: 30,
            ),
            onPressed: () {
              controller.toggleFavorite(widget.product);
            },
          ),
        ),
      ],
    );
  }

  Widget _buildProductInformation() {
    return Column(
      children: [
        ProductDetailRowWidget(label: 'Name:', value: widget.product.title),
        ProductDetailRowWidget(
          label: 'Price:',
          value: '\$${widget.product.price.toStringAsFixed(2)}',
        ),
        ProductDetailRowWidget(
          label: 'Category:',
          value: widget.product.category,
        ),
        ProductDetailRowWidget(label: 'Brand:', value: widget.product.brand),
        ProductDetailRowWidget(
          label: 'Rating:',
          value: '${widget.product.rating}',
        ),
        ProductDetailRowWidget(
          label: 'Stock:',
          value: '${widget.product.stock}',
        ),
        ProductDetailRowWidget(label: 'SKU:', value: widget.product.sku),
        ProductDetailRowWidget(
          label: 'Weight:',
          value: '${widget.product.weight}g',
        ),
        if (widget.product.dimensions.isNotEmpty)
          ProductDetailRowWidget(
            label: 'Dimensions:',
            value:
                '${widget.product.dimensions['width']} x ${widget.product.dimensions['height']} x ${widget.product.dimensions['depth']} cm',
          ),
        ProductDetailRowWidget(
          label: 'Availability:',
          value: widget.product.availabilityStatus,
        ),
        ProductDetailRowWidget(
          label: 'Shipping:',
          value: widget.product.shippingInformation,
        ),
        ProductDetailRowWidget(
          label: 'Warranty:',
          value: widget.product.warrantyInformation,
        ),
        ProductDetailRowWidget(
          label: 'Return Policy:',
          value: widget.product.returnPolicy,
        ),
        ProductDetailRowWidget(
          label: 'Min Order:',
          value: '${widget.product.minimumOrderQuantity}',
        ),
      ],
    );
  }

  Widget _buildDescriptionSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Description:',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 15),
        Text(
          widget.product.description,
          style: TextStyle(
            fontSize: 16,
            color: Colors.grey.shade700,
            height: 1.5,
          ),
        ),
      ],
    );
  }
}
