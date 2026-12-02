import 'package:flutter/material.dart';
import 'package:cartly/core/theme/app_colors.dart';

/// Temporary stand-in for images until real assets are added.
class ImagePlaceholder extends StatelessWidget {
  const ImagePlaceholder({
    super.key,
    this.width,
    this.height,
    this.borderRadius = BorderRadius.zero,
    this.icon = Icons.image_outlined,
  });

  final double? width;
  final double? height;
  final BorderRadius borderRadius;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: const Color(0xFF232733),
        borderRadius: borderRadius,
      ),
      child: Icon(icon, color: AppColors.textSecondary),
    );
  }
}
