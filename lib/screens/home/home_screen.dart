import 'package:flutter/material.dart';
import 'package:l2m2/data/auth.dart';
import 'package:l2m2/screens/home/about_tab.dart';
import 'package:l2m2/screens/home/products_tab.dart';
import 'package:l2m2/screens/home/promo_tab.dart';
import 'package:l2m2/screens/login/login_screen.dart';
import 'package:l2m2/screens/profile/profile_screen.dart';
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
          actions: [
            IconButton(
              onPressed: () {
                if (Auth.current == null) {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const LoginScreen(),
                    ),
                  );
                } else {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ProfileScreen(
                        user: Auth.current!,
                      ),
                    ),
                  );
                }
              },
              icon: const Icon(Icons.person),
            ),
          ],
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