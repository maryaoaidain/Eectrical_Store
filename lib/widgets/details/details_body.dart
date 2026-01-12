import 'package:flutter/material.dart';

import '../../constants.dart';
import '../../models/product.dart';
import 'product_image.dart';

class DetailsBody extends StatelessWidget {
  final Product product;

  const DetailsBody({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Column(
      children: [
        ProductImage(size: size, image: product.image),
        Text(product.title,
            style: Theme.of(context).textTheme.headlineSmall),
        Text('السعر: \$${product.price}',
            style: const TextStyle(
                fontSize: 24, color: kSecondaryColor)),
        Padding(
          padding: const EdgeInsets.all(kDefaultPadding),
          child: Text(product.description),
        ),
      ],
    );
  }
}
