import 'package:cartly/widgets/custom_text.dart';
import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:material_ui/material_ui.dart';
import 'package:gap/gap.dart';

enum SnackBarType {
  error(color: Color(0xFFC62828), icon: CupertinoIcons.exclamationmark_circle),
  success(color: Color(0xFF43A047), icon: CupertinoIcons.check_mark_circled),
  info(color: Color(0xFF1E88E5), icon: CupertinoIcons.info_circle);

  const SnackBarType({required this.color, required this.icon});

  final Color color;
  final IconData icon;
}

abstract final class AppSnackBar {
  static void show(
    BuildContext context, {
    required String message,
    SnackBarType type = SnackBarType.info,
  }) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Row(
            children: [
              Icon(type.icon, color: Colors.white),
              const Gap(10),
              Expanded(
                child: CustomText(text: message, color: Colors.white, size: 13),
              ),
            ],
          ),
          backgroundColor: type.color,
          behavior: SnackBarBehavior.floating,
          margin: const EdgeInsets.all(10),
          duration: const Duration(seconds: 4),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          padding: const EdgeInsets.all(13),
        ),
      );
  }

  static void showError(BuildContext context, String message) =>
      show(context, message: message, type: SnackBarType.error);

  static void showSuccess(BuildContext context, String message) =>
      show(context, message: message, type: SnackBarType.success);
}
