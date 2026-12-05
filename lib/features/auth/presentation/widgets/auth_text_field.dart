import 'package:cartly/features/auth/presentation/widgets/auth_palette.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AuthTextField extends StatelessWidget {
  const AuthTextField({
    super.key,
    required this.label,
    required this.hint,
    required this.prefixIcon,
    this.suffixIcon,
    this.onSuffixPressed,
    this.obscureText = false,
    this.keyboardType,
  });

  final String label;
  final String hint;
  final IconData prefixIcon;
  final IconData? suffixIcon;
  final VoidCallback? onSuffixPressed;
  final bool obscureText;
  final TextInputType? keyboardType;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          label,
          style: GoogleFonts.inter(
            color: AuthPalette.text,
            fontSize: 15,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 5),
        SizedBox(
          height: 50,
          child: TextField(
            obscureText: obscureText,
            keyboardType: keyboardType,
            style: GoogleFonts.inter(color: AuthPalette.text, fontSize: 15),
            decoration: InputDecoration(
              isDense: true,
              filled: true,
              fillColor: AuthPalette.surface,
              hintText: hint,
              hintStyle: GoogleFonts.inter(
                color: AuthPalette.muted,
                fontSize: 15,
              ),
              prefixIcon: Icon(prefixIcon, size: 17, color: AuthPalette.muted),
              suffixIcon: suffixIcon == null
                  ? null
                  : onSuffixPressed == null
                  ? Icon(suffixIcon, size: 17, color: AuthPalette.muted)
                  : IconButton(
                      onPressed: onSuffixPressed,
                      icon: Icon(suffixIcon, size: 17),
                      color: AuthPalette.muted,
                      splashRadius: 18,
                    ),
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 10,
                vertical: 13,
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(20),
                borderSide: const BorderSide(color: AuthPalette.surfaceBorder),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(20),
                borderSide: const BorderSide(
                  color: AuthPalette.accent,
                  width: 2,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
