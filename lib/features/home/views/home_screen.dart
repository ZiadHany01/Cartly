import 'package:flutter/material.dart';
import 'package:cartly/core/theme/app_colors.dart';
import 'package:cartly/features/home/sections/home_bottom_nav_section.dart';
import 'package:cartly/features/home/sections/home_categories_section.dart';
import 'package:cartly/features/home/sections/home_header_section.dart';
import 'package:cartly/features/home/sections/home_hero_section.dart';
import 'package:cartly/features/home/sections/home_popular_section.dart';
import 'package:cartly/features/home/sections/home_search_section.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        bottom: false,
        child: Stack(
          children: [
            ListView(
              padding: const EdgeInsets.only(top: 8, bottom: 110),
              children: const [
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 24),
                  child: HomeHeaderSection(),
                ),
                SizedBox(height: 20),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 24),
                  child: HomeSearchSection(),
                ),
                SizedBox(height: 20),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 24),
                  child: HomeHeroSection(),
                ),
                SizedBox(height: 20),
                HomeCategoriesSection(),
                SizedBox(height: 22),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 24),
                  child: HomePopularSection(),
                ),
              ],
            ),
            const Positioned(
              left: 20,
              right: 20,
              bottom: 16,
              child: HomeBottomNavSection(),
            ),
          ],
        ),
      ),
    );
  }
}
