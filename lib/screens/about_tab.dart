import 'package:flutter/material.dart';

class AboutTab extends StatelessWidget {
  const AboutTab({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _Section(
            title: "О нас",
            text:
                "«Базарчик» — это магазин свежих и качественных продуктов для всей семьи. У нас вы найдёте фрукты, овощи и молочные продукты по доступным ценам.",
          ),
          _Section(
            title: "Наша миссия",
            text:
                "Наша цель — сделать покупку свежих продуктов простой, удобной и доступной для каждого. Мы заботимся о качестве товаров и комфорте наших покупателей.",
          ),
          _Section(
            title: "Почему выбирают нас?",
            text:
                "Свежие продукты, доступные цены, широкий ассортимент и внимательное отношение к каждому покупателю. В «Базарчике» всегда есть что-то вкусное!",
          ),
          _Section(
            title: "Контакты",
            text:
                "Есть вопросы или предложения? Мы всегда рады обратной связи!\n\nТелефон: +996 700 000 000\nEmail: bazarchik@example.com",
          ),
        ],
      ),
    );
  }
}

class _Section extends StatelessWidget {
  const _Section({required this.title, required this.text});

  final String title;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 20),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          text,
          style: const TextStyle(
            fontSize: 16,
          ),
        ),
      ]),
    );
  }
}
