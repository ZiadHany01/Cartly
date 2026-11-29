//import 'package:flutter/material.dart';
//import 'package:google_fonts/google_fonts.dart';

//class CartlyLogo extends StatelessWidget {
//  final double size;
//  final bool showWordmark;
//  final Color? textColor;

//  const CartlyLogo.icon({super.key, this.size = 36})
//    : showWordmark = false,
//      textColor = null;

//  const CartlyLogo.lockup({super.key, this.size = 44, this.textColor})
//    : showWordmark = true;

//  @override
//  Widget build(BuildContext context) {
//    final isDark = Theme.of(context).brightness == Brightness.dark;
//    final resolvedTextColor =
//        textColor ??
//        (isDark ? const Color(0xFFF8FAFC) : const Color(0xFF0F1115));

//    final iconWidget = Container(
//      width: size,
//      height: size,
//      decoration: BoxDecoration(
//        color: const Color(0xFF0F1115),
//        borderRadius: BorderRadius.circular(size * 0.26),
//        border: isDark
//            ? Border.all(color: Colors.white.withValues(alpha: 0.14), width: 1)
//            : null,
//      ),
//      padding: EdgeInsets.all(size * 0.04),
//      child: Image.asset(
//        'assets/branding/app_icon_foreground.png',
//        fit: BoxFit.contain,
//      ),
//    );

//    if (!showWordmark) return iconWidget;

//    return Row(
//      mainAxisSize: MainAxisSize.min,
//      crossAxisAlignment: CrossAxisAlignment.center,
//      children: [
//        iconWidget,
//        SizedBox(width: size * 0.28),
//        Text(
//          'Cartly',
//          style: GoogleFonts.outfit(
//            fontSize: size * 0.68,
//            fontWeight: FontWeight.w700,
//            color: resolvedTextColor,
//            letterSpacing: -0.6,
//            height: 1.0,
//          ),
//        ),
//      ],
//    );
//  }
//}
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class CartlyLogo extends StatelessWidget {
  final double size;
  final bool showWordmark;
  final Color? textColor;

  const CartlyLogo.icon({super.key, this.size = 36})
    : showWordmark = false,
      textColor = null;

  const CartlyLogo.lockup({super.key, this.size = 44, this.textColor})
    : showWordmark = true;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final resolvedTextColor =
        textColor ??
        (isDark ? const Color(0xFFF8FAFC) : const Color(0xFF0F1115));

    final iconWidget = Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: const Color(0xFF0F1115),
        borderRadius: BorderRadius.circular(size * 0.26),
        border: isDark
            ? Border.all(color: Colors.white.withValues(alpha: 0.14), width: 1)
            : null,
      ),
      child: CustomPaint(
        size: Size.square(size),
        painter: _CartlyMarkPainter(),
      ),
    );

    if (!showWordmark) return iconWidget;

    return Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        iconWidget,
        SizedBox(width: size * 0.28),
        Text(
          'Cartly',
          style: GoogleFonts.outfit(
            fontSize: size * 0.68,
            fontWeight: FontWeight.w700,
            color: resolvedTextColor,
            letterSpacing: -0.6,
            height: 1.0,
          ),
        ),
      ],
    );
  }
}

class _CartlyMarkPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final s = size.width / 100.0;

    // 1. Folded Amber Top Wing
    final topWing = Path()
      ..moveTo(27 * s, 33 * s)
      ..lineTo(68 * s, 33 * s)
      ..lineTo(61 * s, 47 * s)
      ..lineTo(33 * s, 47 * s)
      ..close();

    canvas.drawPath(
      topWing,
      Paint()
        ..color = const Color(0xFFF59E0B)
        ..style = PaintingStyle.fill,
    );

    // 2. Sunburst Gold Ribbon Wedge
    final ribbon = Path()
      ..moveTo(27 * s, 33 * s)
      ..lineTo(42 * s, 33 * s)
      ..lineTo(49 * s, 54 * s)
      ..lineTo(69 * s, 54 * s)
      ..lineTo(63 * s, 66 * s)
      ..lineTo(40 * s, 66 * s)
      ..cubicTo(36.5 * s, 66 * s, 33.8 * s, 63.8 * s, 32.8 * s, 60.5 * s)
      ..lineTo(25 * s, 36.5 * s)
      ..cubicTo(24.4 * s, 34.8 * s, 25.5 * s, 33 * s, 27 * s, 33 * s)
      ..close();

    final ribbonPaint = Paint()
      ..shader = const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [Color(0xFFFACC15), Color(0xFFF59E0B)],
      ).createShader(Rect.fromLTWH(25 * s, 33 * s, 44 * s, 33 * s))
      ..style = PaintingStyle.fill;

    canvas.drawPath(ribbon, ribbonPaint);

    // 3. Precision Axle Dot
    canvas.drawCircle(
      Offset(55 * s, 75 * s),
      5.5 * s,
      Paint()
        ..color = const Color(0xFFFACC15)
        ..style = PaintingStyle.fill,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
