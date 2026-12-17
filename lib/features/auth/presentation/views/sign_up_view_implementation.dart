import 'package:cartly/core/routing/app_router.dart';
import 'package:cartly/core/theme/app_theme.dart';
import 'package:cartly/core/utils/app_snack_bar.dart';
import 'package:cartly/features/auth/presentation/cubit/sign_up_cubit.dart';
import 'package:cartly/features/auth/presentation/cubit/sign_up_state.dart';
import 'package:cartly/features/auth/presentation/widgets/auth_top_bar.dart';
import 'package:cartly/features/auth/presentation/widgets/sign_up_footer.dart';
import 'package:cartly/features/auth/presentation/widgets/sign_up_form.dart';
import 'package:cartly/features/auth/presentation/widgets/sign_up_header.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';

class SignUpViewImplementation extends StatelessWidget {
  const SignUpViewImplementation({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<SignUpCubit, SignUpState>(
      listener: (context, state) {
        switch (state) {
          case SignUpSuccess():
            context.go(AppRoutes.home);
          case SignUpError(:final message):
            AppSnackBar.showError(context, message);
          case SignUpInitial() || SignUpLoading():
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
                    Gap(20),
                    SignUpHeader(),
                    Gap(24),
                    SignUpForm(),
                    Gap(18),
                    SignUpFooter(),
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
