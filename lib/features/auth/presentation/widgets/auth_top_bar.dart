import 'package:cartly/features/auth/presentation/widgets/auth_palette.dart';
import 'package:cartly/widgets/cartly_logo.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AuthTopBar extends StatelessWidget {
  const AuthTopBar({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 58,
      child: Row(
        children: [
          const CartlyLogo.lockup(size: 60),
          const Spacer(),
          Container(
            height: 23,
            padding: const EdgeInsets.symmetric(horizontal: 8),
            decoration: BoxDecoration(
              color: AuthPalette.surface,
              borderRadius: BorderRadius.circular(6),
              border: Border.all(color: AuthPalette.surfaceBorder),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  Icons.help_outline,
                  size: 10,
                  color: AuthPalette.muted,
                ),
                const SizedBox(width: 7),
                Text(
                  'Help',
                  style: GoogleFonts.inter(
                    color: AuthPalette.muted,
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
