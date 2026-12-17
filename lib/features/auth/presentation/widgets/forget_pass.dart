import 'package:cartly/features/auth/presentation/widgets/auth_text_field.dart';
import 'package:material_ui/material_ui.dart';

class ForgotPasswordd extends StatefulWidget {
  const ForgotPasswordd({
    super.key,
    this.initialEmail = '',
    required this.onSubmit,
  });

  final String initialEmail;
  final void Function(String targetEmail) onSubmit;

  @override
  State<ForgotPasswordd> createState() => _ForgotPassworddState();
}

class _ForgotPassworddState extends State<ForgotPasswordd> {
  late final TextEditingController _emailController;
  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    // بياخد الإيميل اللي اليوزر كتبه في شاشة اللوجن أوتوماتيك
    _emailController = TextEditingController(text: widget.initialEmail);
  }

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: SizedBox(
        width:
            double.maxFinite, // بيحل مشكلة اختفاء الـ Dialog مع الـ TextField
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: SingleChildScrollView(
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Text(
                    'Reset Password',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 16),
                  AuthTextField(
                    controller: _emailController,
                    hint: 'you@example.com',
                    label: 'Email Address',
                    prefixIcon: Icons.email_outlined,
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: () {
                      if (_formKey.currentState!.validate()) {
                        final email = _emailController.text.trim();
                        Navigator.of(
                          context,
                        ).pop(); // اقفل الـ Dialog الأول بأمان
                        widget.onSubmit(email); // ابعت الإيميل للـ Cubit
                      }
                    },
                    child: const Text('Send Reset Link'),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
