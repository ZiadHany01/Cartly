import 'package:cartly/core/routing/app_router.dart';
import 'package:cartly/core/theme/app_theme.dart';
import 'package:cartly/core/utils/app_snack_bar.dart';
import 'package:cartly/features/auth/presentation/cubit/login_cubit.dart';
import 'package:cartly/features/auth/presentation/cubit/login_state.dart';
import 'package:cartly/features/auth/presentation/widgets/auth_top_bar.dart';
import 'package:cartly/features/auth/presentation/widgets/login_footer.dart';
import 'package:cartly/features/auth/presentation/widgets/login_form.dart';
import 'package:cartly/features/auth/presentation/widgets/login_header.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';

class LoginViewImplementation extends StatelessWidget {
  const LoginViewImplementation({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<LoginCubit, LoginState>(
      listener: (context, state) {
        switch (state) {
          case LoginSuccess():
            context.go(AppRoutes.home);
          case LoginError(:final message):
            AppSnackBar.showError(context, message);
          case LoginPasswordResetSent(:final email):
            AppSnackBar.showSuccess(
              context,
              'Password reset link sent to $email.',
            );
          case LoginInitial() || LoginLoading():
            break;
        }
      },
      child: Scaffold(
        backgroundColor: AppColors.background,
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(24, 0, 24, 20),
            child: Align(
              alignment: Alignment.topCenter,
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 560),
                child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AuthTopBar(),
                    Gap(32),
                    LoginHeader(),
                    Gap(28),
                    LoginForm(),
                    Gap(44),
                    LoginFooter(),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
