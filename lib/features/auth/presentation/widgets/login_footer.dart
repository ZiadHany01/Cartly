import 'package:cartly/core/routing/app_router.dart';
import 'package:cartly/core/theme/app_theme.dart';
import 'package:material_ui/material_ui.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';

class LoginFooter extends StatelessWidget {
  const LoginFooter({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Center(
          child: Wrap(
            alignment: WrapAlignment.center,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Text('New to Cartly? ', style: AppTextStyles.bodyMuted),
              TextButton(
                onPressed: () => context.push(AppRoutes.signUp),
                style: TextButton.styleFrom(
                  padding: EdgeInsets.zero,
                  minimumSize: Size.zero,
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
                child: Text('Sign up', style: AppTextStyles.accentLink),
              ),
            ],
          ),
        ),
        const Gap(24),
        Center(
          child: Text(
            'By continuing, you agree to our Terms of Service\n'
            'and Privacy Policy.',
            textAlign: TextAlign.center,
            style: AppTextStyles.bodySmallMuted,
          ),
        ),
      ],
    );
  }
}
