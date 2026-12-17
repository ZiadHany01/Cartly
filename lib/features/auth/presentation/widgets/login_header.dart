import 'package:cartly/core/theme/app_theme.dart';
import 'package:material_ui/material_ui.dart';
import 'package:gap/gap.dart';

class LoginHeader extends StatelessWidget {
  const LoginHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('SOMETHING GOOD AWAITS', style: AppTextStyles.eyebrow),
        const Gap(8),
        Text('Welcome back.', style: AppTextStyles.headingLarge),
        const Gap(4),
        Text(
          'Log in for a little less scrolling, a lot more finding.',
          style: AppTextStyles.subtitle,
        ),
      ],
    );
  }
}
