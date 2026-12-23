import 'package:cartly/core/theme/app_theme.dart';
import 'package:cartly/core/utils/auth_validators.dart';
import 'package:cartly/features/auth/presentation/cubit/login_cubit.dart';
import 'package:cartly/features/auth/presentation/cubit/login_state.dart';
import 'package:cartly/features/auth/presentation/widgets/auth_primary_button.dart';
import 'package:cartly/features/auth/presentation/widgets/auth_text_field.dart';
import 'package:cartly/features/auth/presentation/widgets/forgot_password_dialog.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';

class LoginForm extends StatefulWidget {
  const LoginForm({super.key});

  @override
  State<LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends State<LoginForm> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _rememberMe = true;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _submitLogin() {
    final form = _formKey.currentState;
    if (form == null || !form.validate()) {
      return;
    }
    FocusScope.of(context).unfocus();
    context.read<LoginCubit>().login(
      email: _emailController.text.trim(),
      password: _passwordController.text,
    );
  }

  Future<void> _openForgotPasswordDialog() async {
    final loginCubit = context.read<LoginCubit>();

    await showDialog<void>(
      context: context,
      builder: (_) => ForgotPasswordDialog(
        initialEmail: _emailController.text.trim(),
        onSubmit: (email) => loginCubit.sendPasswordReset(email: email),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LoginCubit, LoginState>(
      buildWhen: (previous, current) =>
          (previous is LoginLoading) != (current is LoginLoading),
      builder: (context, state) {
        final isLoading = state is LoginLoading;
        return Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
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
              const Gap(18),
              AuthTextField(
                label: 'Password',
                hint: 'Enter your password',
                prefixIcon: Icons.lock_outline,
                controller: _passwordController,
                obscureText: true,
                textInputAction: TextInputAction.done,
                validator: AuthValidators.validateLoginPassword,
                enabled: !isLoading,
                onFieldSubmitted: (_) => _submitLogin(),
              ),
              const Gap(26),
              Row(
                children: [
                  SizedBox(
                    width: 20,
                    height: 20,
                    child: Checkbox(
                      value: _rememberMe,
                      onChanged: isLoading
                          ? null
                          : (value) =>
                                setState(() => _rememberMe = value ?? false),
                      activeColor: AppColors.accent,
                      checkColor: AppColors.buttonText,
                      side: const BorderSide(color: AppColors.surfaceBorder),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(4),
                      ),
                      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    ),
                  ),
                  const Gap(8),
                  GestureDetector(
                    onTap: isLoading
                        ? null
                        : () => setState(() => _rememberMe = !_rememberMe),
                    child: Text('Remember me', style: AppTextStyles.bodyMuted),
                  ),
                  const Spacer(),
                  TextButton(
                    onPressed: isLoading ? null : _openForgotPasswordDialog,
                    style: TextButton.styleFrom(
                      padding: EdgeInsets.zero,
                      minimumSize: Size.zero,
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    ),
                    child: Text(
                      'Forgot password?',
                      style: AppTextStyles.accentAction,
                    ),
                  ),
                ],
              ),
              const Gap(28),
              AuthPrimaryButton(
                label: 'Log in',
                trailingIcon: Icons.arrow_forward,
                isLoading: isLoading,
                onPressed: _submitLogin,
              ),
            ],
          ),
        );
      },
    );
  }
}
