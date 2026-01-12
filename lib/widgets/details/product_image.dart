import 'package:flutter/material.dart';

class ProductImage extends StatelessWidget {
  final Size size;
  final String image;

  const ProductImage({
    super.key,
    required this.size,
    required this.image,
  });

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      image,
      height: size.width * 0.6,
    );
  }
}
