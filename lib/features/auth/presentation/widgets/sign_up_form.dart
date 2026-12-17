import 'package:cartly/core/theme/app_theme.dart';
import 'package:cartly/core/utils/auth_validators.dart';
import 'package:cartly/features/auth/presentation/cubit/sign_up_cubit.dart';
import 'package:cartly/features/auth/presentation/cubit/sign_up_state.dart';
import 'package:cartly/features/auth/presentation/widgets/auth_primary_button.dart';
import 'package:cartly/features/auth/presentation/widgets/auth_text_field.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';

class SignUpForm extends StatefulWidget {
  const SignUpForm({super.key});

  @override
  State<SignUpForm> createState() => _SignUpFormState();
}

class _SignUpFormState extends State<SignUpForm> {
  final _formKey = GlobalKey<FormState>();
  final _fullNameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _fullNameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _submitSignUp() {
    final form = _formKey.currentState;
    if (form == null || !form.validate()) {
      return;
    }
    FocusScope.of(context).unfocus();
    context.read<SignUpCubit>().signUp(
      fullName: _fullNameController.text,
      email: _emailController.text,
      password: _passwordController.text,
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SignUpCubit, SignUpState>(
      buildWhen: (previous, current) =>
          (previous is SignUpLoading) != (current is SignUpLoading),
      builder: (context, state) {
        final isLoading = state is SignUpLoading;

        return Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AuthTextField(
                label: 'Full name',
                hint: 'Your full name',
                prefixIcon: Icons.person_outline,
                controller: _fullNameController,
                keyboardType: TextInputType.name,
                textInputAction: TextInputAction.next,
                validator: AuthValidators.validateFullName,
                enabled: !isLoading,
              ),
              const Gap(16),
              AuthTextField(
                label: 'Email address',
                hint: 'you@example.com',
                prefixIcon: Icons.email_outlined,
                controller: _emailController,
                keyboardType: TextInputType.emailAddress,
                textInputAction: TextInputAction.next,
                validator: AuthValidators.validateEmail,
                enabled: !isLoading,
              ),
              const Gap(16),
              AuthTextField(
                label: 'Password',
                hint: 'Create a password',
                prefixIcon: Icons.lock_outline,
                controller: _passwordController,
                obscureText: true,
                textInputAction: TextInputAction.done,
                validator: AuthValidators.validateSignUpPassword,
                enabled: !isLoading,
                onFieldSubmitted: (_) => _submitSignUp(),
              ),
              const Gap(12),
              RichText(
                text: TextSpan(
                  style: AppTextStyles.bodyMuted,
                  children: [
                    const TextSpan(
                      text: 'Use at least 8 characters, including ',
                    ),
                    TextSpan(
                      text: 'a number',
                      style: AppTextStyles.bodyMutedStrong,
                    ),
                    const TextSpan(text: ', '),
                    TextSpan(
                      text: 'an uppercase letter',
                      style: AppTextStyles.bodyMutedStrong,
                    ),
                    const TextSpan(text: ', and '),
                    TextSpan(
                      text: 'a special character.',
                      style: AppTextStyles.bodyMutedStrong,
                    ),
                  ],
                ),
              ),
              const Gap(24),
              AuthPrimaryButton(
                label: 'Create account',
                trailingIcon: Icons.arrow_forward,
                isLoading: isLoading,
                onPressed: _submitSignUp,
              ),
            ],
          ),
        );
      },
    );
  }
}
