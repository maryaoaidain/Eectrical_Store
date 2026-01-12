import 'package:flutter/material.dart';

import '../../constants.dart';
import '../../models/product.dart';

class ProductCard extends StatelessWidget {
  final Product product;
  final VoidCallback press;

  const ProductCard({
    super.key,
    required this.product,
    required this.press,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: press,
      child: Card(
        margin: const EdgeInsets.all(kDefaultPadding),
        child: Row(
          children: [
            Image.asset(product.image, width: 120),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(kDefaultPadding),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(product.title,
                        style: Theme.of(context).textTheme.titleMedium),
                    Text(product.subTitle),
                    Text('السعر: \$${product.price}',
                        style: const TextStyle(color: kSecondaryColor)),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
