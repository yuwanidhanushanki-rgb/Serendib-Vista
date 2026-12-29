import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

class SerendibLogo extends StatelessWidget {
  final double size;
  final bool showWordmark;

  const SerendibLogo({super.key, this.size = 56, this.showWordmark = false});

  @override
  Widget build(BuildContext context) {
    final badge = SizedBox(
      width: size,
      height: size,
      child: CustomPaint(painter: _SerendibCrestPainter()),
    );

    if (!showWordmark) return badge;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        badge,
        const SizedBox(width: 12),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Serendib Vista',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w800,
                letterSpacing: -0.4,
              ),
            ),
            Text(
              'සෙරෙන්ඩිබ් • செரண்டிப்',
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                color: AppColors.saffron,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _SerendibCrestPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final center = Offset(w / 2, h / 2);

    final bgRect = RRect.fromRectAndRadius(
      Rect.fromLTWH(0, 0, w, h),
      Radius.circular(w * 0.28),
    );
    final bgPaint =
        Paint()
          ..shader = const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [AppColors.emeraldLight, AppColors.emeraldDark],
          ).createShader(Rect.fromLTWH(0, 0, w, h));
    canvas.drawRRect(bgRect, bgPaint);

    final sunPaint =
        Paint()
          ..shader = const RadialGradient(
            colors: [AppColors.saffronLight, AppColors.saffron],
          ).createShader(
            Rect.fromCircle(center: Offset(w / 2, h * 0.42), radius: w * 0.28),
          );
    canvas.drawCircle(Offset(w / 2, h * 0.44), w * 0.22, sunPaint);

    final petalPaint =
        Paint()
          ..color = Colors.white.withValues(alpha: 0.94)
          ..style = PaintingStyle.fill;

    for (final angle in [-0.75, -0.35, 0.0, 0.35, 0.75]) {
      canvas.save();
      canvas.translate(center.dx, h * 0.76);
      canvas.rotate(angle);
      final petal =
          Path()
            ..moveTo(0, 0)
            ..quadraticBezierTo(
              -w * 0.11,
              -h * 0.22,
              0,
              -h * (angle == 0 ? 0.38 : 0.31),
            )
            ..quadraticBezierTo(w * 0.11, -h * 0.22, 0, 0);
      canvas.drawPath(petal, petalPaint);
      canvas.restore();
    }

    final wavePaint =
        Paint()
          ..color = AppColors.saffronLight
          ..style = PaintingStyle.stroke
          ..strokeWidth = math.max(1.5, w * 0.04)
          ..strokeCap = StrokeCap.round;
    final wave =
        Path()
          ..moveTo(w * 0.22, h * 0.80)
          ..quadraticBezierTo(w * 0.36, h * 0.75, w * 0.50, h * 0.80)
          ..quadraticBezierTo(w * 0.64, h * 0.85, w * 0.78, h * 0.80);
    canvas.drawPath(wave, wavePaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
