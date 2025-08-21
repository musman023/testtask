import 'package:flutter/material.dart';

class ProductGalleryWidget extends StatelessWidget {
  final List<String> images;

  const ProductGalleryWidget({
    Key? key,
    required this.images,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Product Gallery:',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: 15),
        if (images.isNotEmpty)
          _buildGalleryGrid()
        else
          _buildNoImagesMessage(),
      ],
    );
  }

  Widget _buildGalleryGrid() {
    return GridView.builder(
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 1.2,
      ),
      itemCount: images.length > 6 ? 6 : images.length,
      itemBuilder: (context, index) => _buildGalleryItem(images[index]),
    );
  }

  Widget _buildGalleryItem(String imageUrl) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        color: Colors.grey.shade200,
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(8),
        child: Image.network(
          imageUrl,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) =>
              Icon(Icons.error, color: Colors.grey),
        ),
      ),
    );
  }

  Widget _buildNoImagesMessage() {
    return Text(
      'No images available',
      style: TextStyle(
        color: Colors.grey.shade500,
        fontSize: 16,
      ),
    );
  }
}
