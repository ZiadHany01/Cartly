import 'package:cartly/core/di/service_locator.dart';
import 'package:cartly/features/auth/presentation/cubit/sign_up_cubit.dart';
import 'package:cartly/features/auth/presentation/views/sign_up_view_implementation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SignUpView extends StatelessWidget {
  const SignUpView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<SignUpCubit>(),
      child: const SignUpViewImplementation(),
    );
  }
}
