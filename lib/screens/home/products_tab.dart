import 'package:flutter/material.dart';
import 'package:l2m2/data/products.dart';
import 'package:l2m2/widgets/product_card.dart';

class ProductsTab extends StatelessWidget {
  const ProductsTab({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: const EdgeInsets.all(15),
      itemCount: products.length,
      separatorBuilder: (context, index) => const SizedBox(height: 12),
      itemBuilder: (context, index) {
        return ProductCard(product: products[index]);
      },
    );
  }
}
