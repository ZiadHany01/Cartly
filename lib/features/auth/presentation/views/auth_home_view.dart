import 'package:cartly/core/routing/app_router.dart';
import 'package:cartly/core/theme/app_theme.dart';
import 'package:cartly/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:cartly/features/auth/presentation/cubit/auth_state.dart';
import 'package:cartly/features/auth/presentation/widgets/auth_secondary_button.dart';
import 'package:cartly/features/auth/presentation/widgets/auth_top_bar.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class AuthHomeView extends StatelessWidget {
  const AuthHomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthCubit, AuthState>(
      listenWhen: (previous, current) => current is AuthUnauthenticated,
      listener: (context, state) => context.go(AppRoutes.login),
      builder: (context, state) {
        final userState = state is AuthAuthenticated ? state : null;
        final user = userState?.user;
        final displayName = user?.displayName?.trim();
        final cachedName = userState?.cachedName?.trim();
        //final greetingName = (user?.displayName?.isNotEmpty ?? false)
        //    ? user!.displayName!
        //    : (user?.email ?? 'Cartly Shopper');
        final greetingName = (displayName != null && displayName.isNotEmpty)
            ? displayName
            : ((cachedName != null && cachedName.isNotEmpty)
                  ? cachedName
                  : (user?.email.isNotEmpty == true
                        ? user!.email
                        : 'Cartly Shopper'));
        return Scaffold(
          backgroundColor: AppColors.background,
          body: SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 520),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const AuthTopBar(),
                      const Spacer(),
                      Text(
                        'AUTHENTICATED SESSION',
                        style: AppTextStyles.eyebrow,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Hello, $greetingName!',
                        style: AppTextStyles.headingLarge,
                      ),
                      const SizedBox(height: 8),
                      if (user != null)
                        Text(
                          'Signed in as ${user.email}',
                          style: AppTextStyles.subtitle,
                        ),
                      const SizedBox(height: 32),
                      AuthSecondaryButton(
                        label: 'Sign out',
                        onPressed: () => context.read<AuthCubit>().signOut(),
                      ),
                      const Spacer(),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
