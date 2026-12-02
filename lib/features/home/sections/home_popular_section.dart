import 'package:flutter/material.dart';
import 'package:cartly/features/home/widgets/product_card.dart';
import 'package:cartly/features/home/widgets/section_header.dart';

class HomePopularSection extends StatelessWidget {
  const HomePopularSection({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      children: [
        SectionHeader(title: 'Popular right now', actionLabel: 'See all'),
        SizedBox(height: 15),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: ProductCard(
                name: 'Studio Pro Wireless',
                rating: '4.9',
                reviewCount: 128,
                price: '\$179.00',
                imageIcon: Icons.headphones_rounded,
              ),
            ),
            SizedBox(width: 16),
            Expanded(
              child: ProductCard(
                name: 'Pulse Smartwatch',
                rating: '4.9',
                reviewCount: 86,
                price: '\$249.00',
                imageIcon: Icons.watch_rounded,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
