import 'package:cartly/core/theme/app_theme.dart';
import 'package:material_ui/material_ui.dart';

class AuthPrimaryButton extends StatelessWidget {
  const AuthPrimaryButton({
    super.key,
    required this.label,
    this.trailingIcon,
    this.onPressed,
    this.isLoading = false,
  });

  final String label;
  final IconData? trailingIcon;
  final VoidCallback? onPressed;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 56,
      child: ElevatedButton(
        onPressed: isLoading ? null : onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.accent,
          disabledBackgroundColor: AppColors.accent.withValues(alpha: 0.7),
          padding: const EdgeInsets.symmetric(horizontal: 18),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),
        ),
        child: isLoading
            ? const SizedBox(
                width: 22,
                height: 22,
                child: CircularProgressIndicator(
                  strokeWidth: 2.4,
                  color: AppColors.buttonText,
                ),
              )
            : Stack(
                alignment: Alignment.center,
                children: [
                  Text(label, style: AppTextStyles.primaryButton),
                  if (trailingIcon != null)
                    Align(
                      alignment: Alignment.centerRight,
                      child: Icon(
                        trailingIcon,
                        size: 24,
                        color: AppColors.buttonText,
                      ),
                    ),
                ],
              ),
      ),
    );
  }
}
