import 'package:material_ui/material_ui.dart';

class CustomText extends StatelessWidget {
  const CustomText({
    super.key,
    required this.text,
    this.color,
    this.weight,
    this.size,
    this.textAlign,
    this.letterSpacing,
    this.textBaseline,
  });
  final String text;
  final Color? color;
  final FontWeight? weight;
  final double? size;
  final TextAlign? textAlign;
  final double? letterSpacing;
  final TextBaseline? textBaseline;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: textAlign,
      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
        fontSize: size ?? 10,
        color: color ?? Colors.white,
        fontWeight: weight ?? FontWeight.normal,
        letterSpacing: letterSpacing,
        textBaseline: textBaseline,
      ),
    );
  }
}
