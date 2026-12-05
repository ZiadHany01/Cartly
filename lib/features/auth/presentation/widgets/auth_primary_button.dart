import 'package:cartly/features/auth/presentation/widgets/auth_palette.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AuthPrimaryButton extends StatelessWidget {
  const AuthPrimaryButton({
    super.key,
    required this.label,
    this.trailingIcon,
    this.onPressed,
  });

  final String label;
  final IconData? trailingIcon;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 56,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: AuthPalette.accent,
          padding: const EdgeInsets.symmetric(horizontal: 18),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),
        ),
        child: Stack(
          alignment: Alignment.center,
          children: [
            Text(
              label,
              style: GoogleFonts.inter(
                color: AuthPalette.buttonText,
                fontSize: 15,
                fontWeight: FontWeight.w800,
              ),
            ),
            if (trailingIcon != null)
              Align(
                alignment: Alignment.centerRight,
                child: Icon(
                  trailingIcon,
                  size: 25,
                  color: AuthPalette.buttonText,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
