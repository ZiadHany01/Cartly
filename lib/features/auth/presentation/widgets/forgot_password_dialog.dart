//import 'package:cartly/core/theme/app_theme.dart';
//import 'package:cartly/core/utils/auth_validators.dart';
//import 'package:cartly/features/auth/presentation/widgets/auth_primary_button.dart';
//import 'package:cartly/features/auth/presentation/widgets/auth_secondary_button.dart';
//import 'package:cartly/features/auth/presentation/widgets/auth_text_field.dart';
//import 'package:flutter/material.dart';

//class ForgotPasswordDialog extends StatelessWidget {
//  const ForgotPasswordDialog({
//    super.key,
//    required this.formKey,
//    required this.emailController,
//    required this.onSubmit,
//    required this.onCancel,
//  });

//  final GlobalKey<FormState> formKey;
//  final TextEditingController emailController;
//  final VoidCallback onSubmit;
//  final VoidCallback onCancel;

//  @override
//  Widget build(BuildContext context) {
//    return AlertDialog(
//      backgroundColor: AppColors.surface,
//      title: Text('Reset password', style: AppTextStyles.headingMedium),
//      content: ConstrainedBox(
//        constraints: const BoxConstraints(maxWidth: 400),
//        child: Form(
//          key: formKey,
//          child: Column(
//            mainAxisSize: MainAxisSize.min,
//            crossAxisAlignment: CrossAxisAlignment.start,
//            children: [
//              Text(
//                'Enter the email linked to your Cartly account and we will send you a password reset link.',
//                style: AppTextStyles.subtitle,
//              ),
//              const SizedBox(height: 18),
//              AuthTextField(
//                label: 'Email address',
//                hint: 'you@example.com',
//                prefixIcon: Icons.email_outlined,
//                controller: emailController,
//                keyboardType: TextInputType.emailAddress,
//                textInputAction: TextInputAction.done,
//                validator: AuthValidators.validateEmail,
//                onFieldSubmitted: (String _) => onSubmit(),
//              ),
//            ],
//          ),
//        ),
//      ),
//      actionsPadding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
//      actions: [
//        Row(
//          children: <Widget>[
//            Expanded(
//              child: AuthSecondaryButton(label: 'Cancel', onPressed: onCancel),
//            ),
//            const SizedBox(width: 12),
//            Expanded(
//              child: AuthPrimaryButton(label: 'Send link', onPressed: onSubmit),
//            ),
//          ],
//        ),
//      ],
//    );
//  }
//}
import 'package:cartly/core/theme/app_theme.dart';
import 'package:cartly/core/utils/auth_validators.dart';
import 'package:cartly/features/auth/presentation/widgets/auth_primary_button.dart';
import 'package:cartly/features/auth/presentation/widgets/auth_secondary_button.dart';
import 'package:cartly/features/auth/presentation/widgets/auth_text_field.dart';
import 'package:material_ui/material_ui.dart';

class ForgotPasswordDialog extends StatefulWidget {
  const ForgotPasswordDialog({
    super.key,
    this.initialEmail = '',
    required this.onSubmit,
  });

  final String initialEmail;
  final ValueChanged<String> onSubmit;

  @override
  State<ForgotPasswordDialog> createState() => _ForgotPasswordDialogState();
}

class _ForgotPasswordDialogState extends State<ForgotPasswordDialog> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _emailController;

  @override
  void initState() {
    super.initState();
    _emailController = TextEditingController(text: widget.initialEmail);
  }

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  void _handleSubmit() {
    if (_formKey.currentState?.validate() ?? false) {
      final email = _emailController.text.trim();
      Navigator.of(context).pop();
      widget.onSubmit(email);
    }
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: AppColors.surface,
      title: Text('Reset password', style: AppTextStyles.headingMedium),
      content: SizedBox(
        width: 400,
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Enter the email linked to your Cartly account and we will send you a password reset link.',
                style: AppTextStyles.subtitle,
              ),
              const SizedBox(height: 18),
              AuthTextField(
                label: 'Email address',
                hint: 'you@example.com',
                prefixIcon: Icons.email_outlined,
                controller: _emailController,
                keyboardType: TextInputType.emailAddress,
                textInputAction: TextInputAction.done,
                validator: AuthValidators.validateEmail,
                onFieldSubmitted: (_) => _handleSubmit(),
              ),
            ],
          ),
        ),
      ),
      actionsPadding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
      actions: [
        Row(
          children: <Widget>[
            Expanded(
              child: AuthSecondaryButton(
                label: 'Cancel',
                onPressed: () => Navigator.of(context).pop(),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: AuthPrimaryButton(
                label: 'Send link',
                onPressed: _handleSubmit,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
