import 'package:cartly/features/auth/presentation/views/login_view.dart';
import 'package:cartly/features/auth/presentation/widgets/auth_primary_button.dart';
import 'package:cartly/features/auth/presentation/widgets/auth_text_field.dart';
import 'package:cartly/features/auth/presentation/widgets/auth_top_bar.dart';
import 'package:cartly/features/auth/presentation/widgets/auth_palette.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SignUpView extends StatelessWidget {
  const SignUpView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AuthPalette.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(28, 0, 28, 18),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 600, minWidth: 450),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const AuthTopBar(),
                  const SizedBox(height: 12),
                  Text(
                    'WONDERING GOOD AWAITS',
                    style: GoogleFonts.inter(
                      color: AuthPalette.accent,
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 1.35,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    'Join the good finds.',
                    style: GoogleFonts.outfit(
                      color: AuthPalette.text,
                      fontSize: 30,
                      fontWeight: FontWeight.w700,
                      letterSpacing: -0.2,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    'Create an account. Make every find yours.',
                    style: GoogleFonts.inter(
                      color: AuthPalette.muted,
                      fontSize: 15,
                    ),
                  ),
                  const SizedBox(height: 20),
                  const AuthTextField(
                    label: 'Full name',
                    hint: 'Your full name',
                    prefixIcon: Icons.person_outline,
                  ),
                  const SizedBox(height: 13),
                  const AuthTextField(
                    label: 'Email address',
                    hint: 'you@example.com',
                    prefixIcon: Icons.email_outlined,
                    keyboardType: TextInputType.emailAddress,
                  ),
                  const SizedBox(height: 13),
                  const AuthTextField(
                    label: 'Password',
                    hint: 'Create a password',
                    prefixIcon: Icons.lock_outline,
                    obscureText: true,
                    suffixIcon: Icons.visibility_outlined,
                  ),
                  const SizedBox(height: 12),
                  RichText(
                    text: TextSpan(
                      style: GoogleFonts.inter(
                        color: AuthPalette.muted,
                        fontSize: 14,
                        height: 1.45,
                      ),
                      children: const [
                        TextSpan(text: 'Use at least 8 characters, including '),
                        TextSpan(
                          text: 'a number',
                          style: TextStyle(fontWeight: FontWeight.w600),
                        ),
                        TextSpan(text: ', '),
                        TextSpan(
                          text: 'an uppercase letter',
                          style: TextStyle(fontWeight: FontWeight.w600),
                        ),
                        TextSpan(text: ', and '),
                        TextSpan(
                          text: 'special character.',
                          style: TextStyle(fontWeight: FontWeight.w600),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 13),
                  AuthPrimaryButton(
                    label: 'Create account',
                    trailingIcon: Icons.arrow_forward,
                    onPressed: () {
                      // call your create account logic here
                    },
                  ),
                  const SizedBox(height: 17),
                  Center(
                    child: RichText(
                      textAlign: TextAlign.center,
                      text: TextSpan(
                        style: GoogleFonts.inter(
                          color: AuthPalette.muted,
                          fontSize: 12,
                          height: 1.45,
                        ),
                        children: [
                          const TextSpan(text: 'I agree to the '),
                          TextSpan(
                            text: 'Terms of Service',
                            recognizer: TapGestureRecognizer()..onTap = () {},
                            style: GoogleFonts.inter(
                              color: AuthPalette.accent,
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                              decoration: TextDecoration.underline,
                              decorationColor: AuthPalette.accent,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 17),
                  Center(
                    child: RichText(
                      textAlign: TextAlign.center,
                      text: TextSpan(
                        style: GoogleFonts.inter(
                          color: AuthPalette.muted,
                          fontSize: 14,
                        ),
                        children: [
                          const TextSpan(text: 'Already have an account? '),
                          TextSpan(
                            text: 'Log in',
                            recognizer: TapGestureRecognizer()
                              ..onTap = () {
                                Navigator.of(context).push(
                                  MaterialPageRoute(
                                    builder: (context) => const LoginView(),
                                  ),
                                );
                              },
                            style: GoogleFonts.inter(
                              color: AuthPalette.accent,
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
