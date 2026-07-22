import 'package:flutter/material.dart';

/// صليب قبطي بسيط مرسوم بالكود (بدون صور) — عنصر مميّز للتطبيق.
class CopticCross extends StatelessWidget {
  final double size;
  final Color color;

  const CopticCross({super.key, this.size = 40, required this.color});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(painter: _CopticCrossPainter(color)),
    );
  }
}

class _CopticCrossPainter extends CustomPainter {
  final Color color;
  _CopticCrossPainter(this.color);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = size.width * 0.10
      ..strokeCap = StrokeCap.round;

    final cx = size.width / 2;
    final cy = size.height / 2;
    final arm = size.width * 0.38;

    // الذراع الرأسي والأفقي (متساويان — طراز الصليب القبطي)
    canvas.drawLine(Offset(cx, cy - arm), Offset(cx, cy + arm), paint);
    canvas.drawLine(Offset(cx - arm, cy), Offset(cx + arm, cy), paint);

    // نقاط عند أطراف الأذرع (زخرفة قبطية)
    final dot = Paint()..color = color;
    final r = size.width * 0.055;
    canvas.drawCircle(Offset(cx, cy - arm), r, dot);
    canvas.drawCircle(Offset(cx, cy + arm), r, dot);
    canvas.drawCircle(Offset(cx - arm, cy), r, dot);
    canvas.drawCircle(Offset(cx + arm, cy), r, dot);
  }

  @override
  bool shouldRepaint(covariant _CopticCrossPainter oldDelegate) =>
      oldDelegate.color != color;
}
