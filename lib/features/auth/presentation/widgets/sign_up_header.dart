import 'package:cartly/core/theme/app_theme.dart';
import 'package:material_ui/material_ui.dart';
import 'package:gap/gap.dart';

class SignUpHeader extends StatelessWidget {
  const SignUpHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('SOMETHING GOOD AWAITS', style: AppTextStyles.eyebrow),
        const Gap(6),
        Text('Join the good finds.', style: AppTextStyles.headingLarge),
        const Gap(4),
        Text(
          'Create an account. Make every find yours.',
          style: AppTextStyles.subtitle,
        ),
      ],
    );
  }
}
