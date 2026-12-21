import 'package:flutter/material.dart';
import 'package:l2m2/widgets/promo_slide.dart';
import 'package:l2m2/theme/app_colors.dart';
import 'package:l2m2/widgets/page_dots.dart';

const _slides = [
  PromoSlide(
    title: "Яблоки — скидка 20%!",
    description:
        "Свежесть каждый день! Сочные и сладкие яблоки для всей семьи.",
    text: "Попробуйте наши свежие яблоки!",
    gradientColors: [AppColors.appleDark, AppColors.red],
  ),
  PromoSlide(
    title: "Бананы — скидка 30%!",
    description: "Сладкое удовольствие! Спелые бананы для полезного перекуса.",
    text: "Покупайте любимые фрукты выгоднее!",
    gradientColors: [AppColors.bananaDark, AppColors.banana],
  ),
  PromoSlide(
    title: "Молоко — скидка 40%!",
    description: "Польза в каждом стакане! Натуральное коровье молоко.",
    text: "Не пропустите выгодное предложение!",
    gradientColors: [AppColors.milkDark, AppColors.milk],
  ),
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
