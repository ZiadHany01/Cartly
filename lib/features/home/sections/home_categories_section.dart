import 'package:flutter/material.dart';
import 'package:cartly/features/home/widgets/category_chip.dart';

class HomeCategoriesSection extends StatefulWidget {
  const HomeCategoriesSection({super.key});

  @override
  State<HomeCategoriesSection> createState() => _HomeCategoriesSectionState();
}

class _HomeCategoriesSectionState extends State<HomeCategoriesSection> {
  static const _categories = [
    'All',
    'Electronics',
    'Fashion',
    'Sneakers',
    'Watches',
  ];

  int _selected = 0;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 36,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 24),
        itemCount: _categories.length,
        separatorBuilder: (_, _) => const SizedBox(width: 8),
        itemBuilder: (_, i) => CategoryChip(
          label: _categories[i],
          isSelected: i == _selected,
          onTap: () => setState(() => _selected = i),
        ),
      ),
    );
  }
}
