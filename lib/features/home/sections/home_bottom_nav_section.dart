import 'package:flutter/material.dart';
import 'package:cartly/features/home/widgets/home_bottom_nav.dart';

class HomeBottomNavSection extends StatefulWidget {
  const HomeBottomNavSection({super.key});

  @override
  State<HomeBottomNavSection> createState() => _HomeBottomNavSectionState();
}

class _HomeBottomNavSectionState extends State<HomeBottomNavSection> {
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    return HomeBottomNav(
      currentIndex: _index,
      cartCount: 2,
      onTap: (i) => setState(() => _index = i),
    );
  }
}
