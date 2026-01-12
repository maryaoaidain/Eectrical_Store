import 'package:electrical_store/widgets/home/product_cart.dart';
import 'package:flutter/material.dart';

import '../../constants.dart';
import '../../models/product.dart';
import '../../screens/details_screen.dart';

class HomeBody extends StatelessWidget {
  const HomeBody({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: products.length,
      itemBuilder: (context, index) => ProductCard(
        product: products[index],
        press: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => DetailsScreen(product: products[index]),
            ),
          );
        },
      ),
    );
  }
}
