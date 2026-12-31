import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

/// Custom vector icon painters representing core Native App features.
///
/// Authored on a normalized 24×24 grid to match [WebFeatureIcon] visually
/// with consistent stroke weight, soft fills, and rounded geometry.
enum NativeFeatureIconType {
  biometrics,
  pushBell,
  camera,
  offlineVault,
  gpsCompass,
  haptics,
  homeWidget,
  nfcConnect,
}

class NativeFeatureIcon extends StatelessWidget {
  const NativeFeatureIcon({
    super.key,
    required this.type,
    this.size = 24,
    this.color,
    this.strokeWidth = 1.75,
  });

  final NativeFeatureIconType type;
  final double size;
  final Color? color;
  final double strokeWidth;

  @override
  Widget build(BuildContext context) {
    final effectiveColor = color ?? Theme.of(context).colorScheme.secondary;
    return SizedBox.square(
      dimension: size,
      child: CustomPaint(
        painter: _NativeIconPainter(
          type: type,
          color: effectiveColor,
          strokeWidth: strokeWidth,
        ),
      ),
    );
  }
}

class _NativeIconPainter extends CustomPainter {
  const _NativeIconPainter({
    required this.type,
    required this.color,
    required this.strokeWidth,
  });

  final NativeFeatureIconType type;
  final Color color;
  final double strokeWidth;

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.shortestSide / 24.0;
    canvas.save();
    canvas.scale(scale);

    final stroke = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final fillSoft = Paint()
      ..color = color.withValues(alpha: 0.16)
      ..style = PaintingStyle.fill;

    final fillSolid = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    switch (type) {
      case NativeFeatureIconType.biometrics:
        _drawBiometrics(canvas, stroke, fillSoft, fillSolid);
      case NativeFeatureIconType.pushBell:
        _drawPushBell(canvas, stroke, fillSoft, fillSolid);
      case NativeFeatureIconType.camera:
        _drawCamera(canvas, stroke, fillSoft);
      case NativeFeatureIconType.offlineVault:
        _drawOfflineVault(canvas, stroke, fillSoft);
      case NativeFeatureIconType.gpsCompass:
        _drawGpsCompass(canvas, stroke, fillSoft, fillSolid);
      case NativeFeatureIconType.haptics:
        _drawHaptics(canvas, stroke, fillSoft);
      case NativeFeatureIconType.homeWidget:
        _drawHomeWidget(canvas, stroke, fillSoft);
      case NativeFeatureIconType.nfcConnect:
        _drawNfcConnect(canvas, stroke, fillSoft, fillSolid);
    }

    canvas.restore();
  }

  void _drawBiometrics(
    Canvas canvas,
    Paint stroke,
    Paint fillSoft,
    Paint fillSolid,
  ) {
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        const Rect.fromLTWH(5.5, 5.5, 13, 13),
        const Radius.circular(4),
      ),
      fillSoft,
    );

    // Corner brackets
    final corners = Path()
      ..moveTo(3.5, 7.6)
      ..lineTo(3.5, 5.2)
      ..quadraticBezierTo(3.5, 3.5, 5.2, 3.5)
      ..lineTo(7.6, 3.5)
      ..moveTo(16.4, 3.5)
      ..lineTo(18.8, 3.5)
      ..quadraticBezierTo(20.5, 3.5, 20.5, 5.2)
      ..lineTo(20.5, 7.6)
      ..moveTo(20.5, 16.4)
      ..lineTo(20.5, 18.8)
      ..quadraticBezierTo(20.5, 20.5, 18.8, 20.5)
      ..lineTo(16.4, 20.5)
      ..moveTo(7.6, 20.5)
      ..lineTo(5.2, 20.5)
      ..quadraticBezierTo(3.5, 20.5, 3.5, 18.8)
      ..lineTo(3.5, 16.4);
    canvas.drawPath(corners, stroke);

    // Eyes and smile
    canvas.drawCircle(const Offset(9.2, 10.2), 0.85, fillSolid);
    canvas.drawCircle(const Offset(14.8, 10.2), 0.85, fillSolid);
    final nose = Path()
      ..moveTo(12, 10.1)
      ..lineTo(12, 13.1)
      ..lineTo(11, 13.1);
    canvas.drawPath(nose, stroke);
    final smile = Path()
      ..moveTo(9.3, 15.2)
      ..quadraticBezierTo(12, 17.2, 14.7, 15.2);
    canvas.drawPath(smile, stroke);
  }

  void _drawPushBell(
    Canvas canvas,
    Paint stroke,
    Paint fillSoft,
    Paint fillSolid,
  ) {
    final bell = Path()
      ..moveTo(6.2, 16.5)
      ..lineTo(17.8, 16.5)
      ..lineTo(16.5, 14.6)
      ..lineTo(16.5, 10.3)
      ..arcToPoint(
        const Offset(7.5, 10.3),
        radius: const Radius.circular(4.5),
        clockwise: false,
      )
      ..lineTo(7.5, 14.6)
      ..close();
    canvas.drawPath(bell, fillSoft);
    canvas.drawPath(bell, stroke);

    canvas.drawArc(
      const Rect.fromLTWH(9.9, 17.4, 4.2, 2.8),
      0,
      math.pi,
      false,
      stroke,
    );
    // Notification badge dot
    canvas.drawCircle(const Offset(17.2, 6.4), 2.5, fillSolid);
  }

  void _drawCamera(Canvas canvas, Paint stroke, Paint fillSoft) {
    final body = Path()
      ..moveTo(4.2, 7.6)
      ..lineTo(7.2, 7.6)
      ..lineTo(8.8, 5.2)
      ..lineTo(15.2, 5.2)
      ..lineTo(16.8, 7.6)
      ..lineTo(19.8, 7.6)
      ..quadraticBezierTo(21.2, 7.6, 21.2, 9)
      ..lineTo(21.2, 17.5)
      ..quadraticBezierTo(21.2, 19, 19.8, 19)
      ..lineTo(4.2, 19)
      ..quadraticBezierTo(2.8, 19, 2.8, 17.5)
      ..lineTo(2.8, 9)
      ..quadraticBezierTo(2.8, 7.6, 4.2, 7.6)
      ..close();
    canvas.drawPath(body, fillSoft);
    canvas.drawPath(body, stroke);
    canvas.drawCircle(const Offset(12, 13.1), 3.6, stroke);
    canvas.drawCircle(const Offset(17.5, 10.3), 0.7, stroke);
  }

  void _drawOfflineVault(Canvas canvas, Paint stroke, Paint fillSoft) {
    const topOval = Rect.fromLTWH(4.5, 4.2, 15, 5.2);
    canvas.drawOval(topOval, fillSoft);
    canvas.drawOval(topOval, stroke);

    final sides = Path()
      ..moveTo(4.5, 6.8)
      ..lineTo(4.5, 17.2)
      ..arcTo(const Rect.fromLTWH(4.5, 14.6, 15, 5.2), math.pi, -math.pi, false)
      ..lineTo(19.5, 6.8);
    canvas.drawPath(sides, stroke);

    canvas.drawArc(
      const Rect.fromLTWH(4.5, 9.4, 15, 5.2),
      0,
      math.pi,
      false,
      stroke,
    );
  }

  void _drawGpsCompass(
    Canvas canvas,
    Paint stroke,
    Paint fillSoft,
    Paint fillSolid,
  ) {
    final pin = Path()
      ..moveTo(12, 21)
      ..cubicTo(6.5, 16.2, 4.8, 12.6, 4.8, 9.8)
      ..arcToPoint(const Offset(19.2, 9.8), radius: const Radius.circular(7.2))
      ..cubicTo(19.2, 12.6, 17.5, 16.2, 12, 21)
      ..close();
    canvas.drawPath(pin, fillSoft);
    canvas.drawPath(pin, stroke);
    canvas.drawCircle(const Offset(12, 9.8), 2.5, fillSolid);
  }

  void _drawHaptics(Canvas canvas, Paint stroke, Paint fillSoft) {
    final phone = RRect.fromRectAndRadius(
      const Rect.fromLTWH(7.8, 4, 8.4, 16),
      const Radius.circular(2.4),
    );
    canvas.drawRRect(phone, fillSoft);
    canvas.drawRRect(phone, stroke);
    canvas.drawLine(const Offset(10.8, 17.4), const Offset(13.2, 17.4), stroke);

    final leftWave = Path()
      ..moveTo(4.6, 8.4)
      ..quadraticBezierTo(3.2, 12, 4.6, 15.6);
    final rightWave = Path()
      ..moveTo(19.4, 8.4)
      ..quadraticBezierTo(20.8, 12, 19.4, 15.6);
    canvas.drawPath(leftWave, stroke);
    canvas.drawPath(rightWave, stroke);
  }

  void _drawHomeWidget(Canvas canvas, Paint stroke, Paint fillSoft) {
    final r1 = RRect.fromRectAndRadius(
      const Rect.fromLTWH(3.5, 3.5, 7.6, 7.6),
      const Radius.circular(2.6),
    );
    final r2 = RRect.fromRectAndRadius(
      const Rect.fromLTWH(13.2, 3.5, 7.3, 7.6),
      const Radius.circular(2.6),
    );
    final r3 = RRect.fromRectAndRadius(
      const Rect.fromLTWH(3.5, 13.4, 17, 7.1),
      const Radius.circular(2.6),
    );
    canvas.drawRRect(r1, fillSoft);
    canvas.drawRRect(r3, fillSoft);
    canvas.drawRRect(r1, stroke);
    canvas.drawRRect(r2, stroke);
    canvas.drawRRect(r3, stroke);
  }

  void _drawNfcConnect(
    Canvas canvas,
    Paint stroke,
    Paint fillSoft,
    Paint fillSolid,
  ) {
    canvas.drawCircle(const Offset(7.2, 12), 5.2, fillSoft);
    canvas.drawCircle(const Offset(7.2, 12), 1.6, fillSolid);

    canvas.drawArc(
      Rect.fromCircle(center: const Offset(7.2, 12), radius: 5.2),
      -math.pi / 3,
      (2 * math.pi) / 3,
      false,
      stroke,
    );
    canvas.drawArc(
      Rect.fromCircle(center: const Offset(7.2, 12), radius: 9.2),
      -math.pi / 3.1,
      (2 * math.pi) / 3.1,
      false,
      stroke,
    );
    canvas.drawArc(
      Rect.fromCircle(center: const Offset(7.2, 12), radius: 13.1),
      -math.pi / 3.4,
      (2 * math.pi) / 3.4,
      false,
      stroke,
    );
  }

  @override
  bool shouldRepaint(covariant _NativeIconPainter oldDelegate) {
    return oldDelegate.type != type ||
        oldDelegate.color != color ||
        oldDelegate.strokeWidth != strokeWidth;
  }
}
