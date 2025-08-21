import 'package:flutter/material.dart';

class ProductDetailRowWidget extends StatelessWidget {
  final String label;
  final String value;
  final double labelWidth;
  final EdgeInsets padding;

  const ProductDetailRowWidget({
    Key? key,
    required this.label,
    required this.value,
    this.labelWidth = 100,
    this.padding = const EdgeInsets.only(bottom: 12),
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: padding,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: labelWidth,
            child: Text(
              label,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w800,
                color: Colors.black,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: TextStyle(
                fontSize: 16,
                color: Colors.black,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
