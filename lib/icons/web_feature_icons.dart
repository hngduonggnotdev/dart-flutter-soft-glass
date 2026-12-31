import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

/// Custom vector icon painters representing core Web platform features.
///
/// Every glyph is authored on a normalized 24×24 coordinate space with
/// rounded caps and subtle dual-tone fills tailored for soft glass surfaces.
enum WebFeatureIconType {
  browser,
  responsiveGrid,
  cloudSync,
  seoGlobe,
  webhookApi,
  sslShield,
  extension,
  codeEmbed,
}

class WebFeatureIcon extends StatelessWidget {
  const WebFeatureIcon({
    super.key,
    required this.type,
    this.size = 24,
    this.color,
    this.strokeWidth = 1.75,
  });

  final WebFeatureIconType type;
  final double size;
  final Color? color;
  final double strokeWidth;

  @override
  Widget build(BuildContext context) {
    final effectiveColor = color ?? Theme.of(context).colorScheme.primary;
    return SizedBox.square(
      dimension: size,
      child: CustomPaint(
        painter: _WebIconPainter(
          type: type,
          color: effectiveColor,
          strokeWidth: strokeWidth,
        ),
      ),
    );
  }
}

class _WebIconPainter extends CustomPainter {
  const _WebIconPainter({
    required this.type,
    required this.color,
    required this.strokeWidth,
  });

  final WebFeatureIconType type;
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
      case WebFeatureIconType.browser:
        _drawBrowser(canvas, stroke, fillSoft, fillSolid);
      case WebFeatureIconType.responsiveGrid:
        _drawResponsiveGrid(canvas, stroke, fillSoft);
      case WebFeatureIconType.cloudSync:
        _drawCloudSync(canvas, stroke, fillSoft);
      case WebFeatureIconType.seoGlobe:
        _drawSeoGlobe(canvas, stroke, fillSoft);
      case WebFeatureIconType.webhookApi:
        _drawWebhookApi(canvas, stroke, fillSoft, fillSolid);
      case WebFeatureIconType.sslShield:
        _drawSslShield(canvas, stroke, fillSoft);
      case WebFeatureIconType.extension:
        _drawExtension(canvas, stroke, fillSoft);
      case WebFeatureIconType.codeEmbed:
        _drawCodeEmbed(canvas, stroke, fillSoft);
    }

    canvas.restore();
  }

  void _drawBrowser(
    Canvas canvas,
    Paint stroke,
    Paint fillSoft,
    Paint fillSolid,
  ) {
    final frame = RRect.fromRectAndRadius(
      const Rect.fromLTWH(2.5, 4, 19, 16),
      const Radius.circular(3.5),
    );
    canvas.drawRRect(frame, fillSoft);
    canvas.drawRRect(frame, stroke);
    canvas.drawLine(const Offset(2.5, 8.8), const Offset(21.5, 8.8), stroke);
    canvas.drawCircle(const Offset(5.8, 6.4), 0.75, fillSolid);
    canvas.drawCircle(const Offset(8.5, 6.4), 0.75, fillSolid);
    canvas.drawLine(const Offset(11.4, 6.4), const Offset(18.6, 6.4), stroke);
    final inner = RRect.fromRectAndRadius(
      const Rect.fromLTWH(6, 12, 12, 4.5),
      const Radius.circular(1.6),
    );
    canvas.drawRRect(inner, stroke);
  }

  void _drawResponsiveGrid(Canvas canvas, Paint stroke, Paint fillSoft) {
    final topWide = RRect.fromRectAndRadius(
      const Rect.fromLTWH(3, 3.5, 18, 6.2),
      const Radius.circular(2.4),
    );
    final bottomLeft = RRect.fromRectAndRadius(
      const Rect.fromLTWH(3, 12.2, 8.5, 8.3),
      const Radius.circular(2.4),
    );
    final bottomRight = RRect.fromRectAndRadius(
      const Rect.fromLTWH(13.8, 12.2, 7.2, 8.3),
      const Radius.circular(2.4),
    );
    canvas.drawRRect(topWide, fillSoft);
    canvas.drawRRect(bottomRight, fillSoft);
    canvas.drawRRect(topWide, stroke);
    canvas.drawRRect(bottomLeft, stroke);
    canvas.drawRRect(bottomRight, stroke);
  }

  void _drawCloudSync(Canvas canvas, Paint stroke, Paint fillSoft) {
    final cloud = Path()
      ..moveTo(7.2, 16.5)
      ..lineTo(17.2, 16.5)
      ..arcToPoint(
        const Offset(18, 9.8),
        radius: const Radius.circular(3.5),
        clockwise: false,
      )
      ..arcToPoint(
        const Offset(8.2, 8.8),
        radius: const Radius.circular(5.1),
        clockwise: false,
      )
      ..arcToPoint(
        const Offset(7.2, 16.5),
        radius: const Radius.circular(3.9),
        clockwise: false,
      )
      ..close();
    canvas.drawPath(cloud, fillSoft);
    canvas.drawPath(cloud, stroke);

    // Sync arrows inside the cloud
    canvas.drawLine(const Offset(10.2, 12.6), const Offset(10.2, 19.6), stroke);
    canvas.drawLine(const Offset(8.5, 17.9), const Offset(10.2, 19.6), stroke);
    canvas.drawLine(const Offset(11.9, 17.9), const Offset(10.2, 19.6), stroke);

    canvas.drawLine(const Offset(14.2, 19.6), const Offset(14.2, 12.6), stroke);
    canvas.drawLine(const Offset(12.5, 14.3), const Offset(14.2, 12.6), stroke);
    canvas.drawLine(const Offset(15.9, 14.3), const Offset(14.2, 12.6), stroke);
  }

  void _drawSeoGlobe(Canvas canvas, Paint stroke, Paint fillSoft) {
    const center = Offset(12, 12);
    canvas.drawCircle(center, 8.8, fillSoft);
    canvas.drawCircle(center, 8.8, stroke);
    canvas.drawOval(
      Rect.fromCenter(center: center, width: 8.6, height: 17.6),
      stroke,
    );
    canvas.drawLine(const Offset(3.5, 9.2), const Offset(20.5, 9.2), stroke);
    canvas.drawLine(const Offset(3.5, 14.8), const Offset(20.5, 14.8), stroke);
  }

  void _drawWebhookApi(
    Canvas canvas,
    Paint stroke,
    Paint fillSoft,
    Paint fillSolid,
  ) {
    const top = Offset(12, 6);
    const left = Offset(6, 17.2);
    const right = Offset(18, 17.2);

    canvas.drawLine(const Offset(10.4, 8.8), const Offset(7.6, 14.4), stroke);
    canvas.drawLine(const Offset(13.6, 8.8), const Offset(16.4, 14.4), stroke);
    canvas.drawLine(const Offset(9.2, 17.2), const Offset(14.8, 17.2), stroke);

    for (final pt in [top, left, right]) {
      canvas.drawCircle(pt, 3.1, fillSoft);
      canvas.drawCircle(pt, 3.1, stroke);
      canvas.drawCircle(pt, 0.9, fillSolid);
    }
  }

  void _drawSslShield(Canvas canvas, Paint stroke, Paint fillSoft) {
    final shield = Path()
      ..moveTo(12, 2.8)
      ..lineTo(19.5, 6)
      ..lineTo(19.5, 11.4)
      ..cubicTo(19.5, 16.4, 16.3, 19.6, 12, 21.3)
      ..cubicTo(7.7, 19.6, 4.5, 16.4, 4.5, 11.4)
      ..lineTo(4.5, 6)
      ..close();
    canvas.drawPath(shield, fillSoft);
    canvas.drawPath(shield, stroke);

    final check = Path()
      ..moveTo(8.9, 12.1)
      ..lineTo(11.1, 14.3)
      ..lineTo(15.4, 9.8);
    canvas.drawPath(check, stroke);
  }

  void _drawExtension(Canvas canvas, Paint stroke, Paint fillSoft) {
    final piece = Path()
      ..moveTo(5.5, 8.5)
      ..lineTo(9.5, 8.5)
      ..arcToPoint(const Offset(13.5, 8.5), radius: const Radius.circular(2.1))
      ..lineTo(17.2, 8.5)
      ..quadraticBezierTo(18.5, 8.5, 18.5, 9.8)
      ..lineTo(18.5, 13.1)
      ..arcToPoint(
        const Offset(18.5, 17.1),
        radius: const Radius.circular(2.1),
        clockwise: false,
      )
      ..lineTo(18.5, 19.2)
      ..quadraticBezierTo(18.5, 20.5, 17.2, 20.5)
      ..lineTo(5.5, 20.5)
      ..quadraticBezierTo(4.2, 20.5, 4.2, 19.2)
      ..lineTo(4.2, 9.8)
      ..quadraticBezierTo(4.2, 8.5, 5.5, 8.5)
      ..close();
    canvas.drawPath(piece, fillSoft);
    canvas.drawPath(piece, stroke);
  }

  void _drawCodeEmbed(Canvas canvas, Paint stroke, Paint fillSoft) {
    final card = RRect.fromRectAndRadius(
      const Rect.fromLTWH(2.5, 4.2, 19, 15.6),
      const Radius.circular(4),
    );
    canvas.drawRRect(card, fillSoft);
    canvas.drawRRect(card, stroke);

    final leftBracket = Path()
      ..moveTo(9.2, 9.2)
      ..lineTo(6.3, 12)
      ..lineTo(9.2, 14.8);
    final rightBracket = Path()
      ..moveTo(14.8, 9.2)
      ..lineTo(17.7, 12)
      ..lineTo(14.8, 14.8);
    canvas.drawPath(leftBracket, stroke);
    canvas.drawPath(rightBracket, stroke);
    canvas.drawLine(
      Offset(12.9, 8.5),
      Offset(11.1, 8.5 + 7 * math.sin(math.pi / 2)),
      stroke,
    );
  }

  @override
  bool shouldRepaint(covariant _WebIconPainter oldDelegate) {
    return oldDelegate.type != type ||
        oldDelegate.color != color ||
        oldDelegate.strokeWidth != strokeWidth;
  }
}
