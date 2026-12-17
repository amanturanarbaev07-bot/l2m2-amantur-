import 'package:flutter/material.dart';
import 'package:l2m2/widgets/promo_slide.dart';
import 'package:l2m2/theme/app_colors.dart';
import 'package:l2m2/widgets/page_dots.dart';

const _slides = [
  PromoSlide(
    title: "Timur 20%",
    description: "Description for Timur 20%",
    text: "Text for Timur 20%",
    color: AppColors.green,
  ),
  PromoSlide(
    title: "Timur 30%",
    description: "Description for Timur 30%",
    text: "Text for Timur 30%",
    color: AppColors.mint,
  ),
  PromoSlide(
      title: "Timur 40%",
      description: "Description for Timur 40%",
      text: "Text for Timur 40%",
      color: AppColors.red)
];

class PromoTab extends StatefulWidget {
  const PromoTab({super.key});

  @override
  State<PromoTab> createState() => _PromoTabState();
}

class _PromoTabState extends State<PromoTab> {
  int _page = 0;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: PageView(
            onPageChanged: (index) {
              setState(() {
                _page = index;
              });
            },
            children: _slides,
          ),
        ),
        PageDots(count: _slides.length, current: _page),
        const SizedBox(height: 24),
      ],
    );
  }
}
