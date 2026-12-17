import 'package:flutter/material.dart';
import 'package:l2m2/screens/about_tab.dart';
import 'package:l2m2/screens/products_tab.dart';
import 'package:l2m2/screens/promo_tab.dart';
import 'package:l2m2/theme/app_colors.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Базарчик'),

          bottom: const TabBar(
            labelColor: AppColors.accent,
            indicatorColor: AppColors.accent,
            tabs: [
              Tab(icon: Icon(Icons.shopping_basket), text: 'Товары'),
              Tab(icon: Icon(Icons.local_offer), text: 'Акции'),
              Tab(icon: Icon(Icons.info_outline), text: 'О нас'),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            ProductsTab(),
            PromoTab(),
            AboutTab(),
          ],
        ),
      ),
    );
  }
}
