import 'package:flutter/material.dart';
import '../models/dinosaur.dart';
import '../theme/app_theme.dart';

/// Draws charming stylized dinosaur illustrations or bone fossils
/// without needing external image assets.
class DinoIllustration extends StatelessWidget {
  final DinoSpecies species;
  final Color color;
  final bool isFossil;
  final bool isLocked;
  final double size;

  const DinoIllustration({
    super.key,
    required this.species,
    required this.color,
    this.isFossil = false,
    this.isLocked = false,
    this.size = 120,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(
        painter: _DinoPainter(
          species: species,
          color: isLocked
              ? AppColors.ink.withValues(alpha: 0.18)
              : isFossil
                  ? AppColors.boneCream
                  : color,
          outlineColor: isLocked
              ? Colors.transparent
              : isFossil
                  ? AppColors.dirtDark
                  : AppColors.ink.withValues(alpha: 0.15),
          isFossil: isFossil,
          isLocked: isLocked,
        ),
      ),
    );
  }
}

class _DinoPainter extends CustomPainter {
  final DinoSpecies species;
  final Color color;
  final Color outlineColor;
  final bool isFossil;
  final bool isLocked;

  _DinoPainter({
    required this.species,
    required this.color,
    required this.outlineColor,
    required this.isFossil,
    required this.isLocked,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    final fill = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    final stroke = Paint()
      ..color = outlineColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = w * 0.032
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final boneLine = Paint()
      ..color = isFossil ? AppColors.dirtDark : Colors.white.withValues(alpha: 0.55)
      ..style = PaintingStyle.stroke
      ..strokeWidth = w * 0.028
      ..strokeCap = StrokeCap.round;

    switch (species) {
      case DinoSpecies.tRex:
        _drawTRex(canvas, w, h, fill, stroke, boneLine);
        break;
      case DinoSpecies.triceratops:
        _drawTriceratops(canvas, w, h, fill, stroke, boneLine);
        break;
      case DinoSpecies.stegosaurus:
        _drawStegosaurus(canvas, w, h, fill, stroke, boneLine);
        break;
      case DinoSpecies.velociraptor:
        _drawVelociraptor(canvas, w, h, fill, stroke, boneLine);
        break;
      case DinoSpecies.brachiosaurus:
        _drawBrachiosaurus(canvas, w, h, fill, stroke, boneLine);
        break;
      case DinoSpecies.pteranodon:
        _drawPteranodon(canvas, w, h, fill, stroke, boneLine);
        break;
    }

    if (!isLocked && !isFossil) {
      final eyePaint = Paint()..color = AppColors.ink;
      final eyeCenter = _eyePosition(w, h);
      canvas.drawCircle(eyeCenter, w * 0.032, eyePaint);
      canvas.drawCircle(
        eyeCenter + Offset(-w * 0.01, -w * 0.01),
        w * 0.012,
        Paint()..color = Colors.white,
      );
    }
  }

  Offset _eyePosition(double w, double h) {
    switch (species) {
      case DinoSpecies.tRex:
        return Offset(w * 0.72, h * 0.28);
      case DinoSpecies.triceratops:
        return Offset(w * 0.72, h * 0.44);
      case DinoSpecies.stegosaurus:
        return Offset(w * 0.78, h * 0.52);
      case DinoSpecies.velociraptor:
        return Offset(w * 0.76, h * 0.30);
      case DinoSpecies.brachiosaurus:
        return Offset(w * 0.76, h * 0.19);
      case DinoSpecies.pteranodon:
        return Offset(w * 0.58, h * 0.36);
    }
  }

  void _drawTRex(Canvas c, double w, double h, Paint f, Paint s, Paint b) {
    final body = Path()
      ..moveTo(w * 0.12, h * 0.62)
      ..quadraticBezierTo(w * 0.32, h * 0.52, w * 0.45, h * 0.40)
      ..lineTo(w * 0.60, h * 0.20)
      ..quadraticBezierTo(w * 0.85, h * 0.15, w * 0.88, h * 0.33)
      ..lineTo(w * 0.70, h * 0.38)
      ..lineTo(w * 0.66, h * 0.55)
      ..lineTo(w * 0.72, h * 0.60)
      ..lineTo(w * 0.60, h * 0.62)
      ..lineTo(w * 0.58, h * 0.84)
      ..lineTo(w * 0.48, h * 0.84)
      ..lineTo(w * 0.48, h * 0.66)
      ..lineTo(w * 0.38, h * 0.66)
      ..lineTo(w * 0.36, h * 0.84)
      ..lineTo(w * 0.27, h * 0.84)
      ..lineTo(w * 0.28, h * 0.66)
      ..quadraticBezierTo(w * 0.16, h * 0.68, w * 0.12, h * 0.62)
      ..close();
    c.drawPath(body, f);
    c.drawPath(body, s);
    if (isFossil) {
      c.drawLine(Offset(w * 0.22, h * 0.60), Offset(w * 0.60, h * 0.38), b);
      c.drawLine(Offset(w * 0.44, h * 0.48), Offset(w * 0.50, h * 0.60), b);
      c.drawLine(Offset(w * 0.50, h * 0.42), Offset(w * 0.56, h * 0.54), b);
      c.drawLine(Offset(w * 0.38, h * 0.52), Offset(w * 0.42, h * 0.62), b);
    }
  }

  void _drawTriceratops(Canvas c, double w, double h, Paint f, Paint s, Paint b) {
    final frill = Path()
      ..moveTo(w * 0.56, h * 0.36)
      ..quadraticBezierTo(w * 0.60, h * 0.16, w * 0.72, h * 0.34)
      ..close();
    c.drawPath(frill, f);
    c.drawPath(frill, s);

    final body = Path()
      ..moveTo(w * 0.12, h * 0.64)
      ..quadraticBezierTo(w * 0.34, h * 0.36, w * 0.64, h * 0.42)
      ..lineTo(w * 0.86, h * 0.52)
      ..lineTo(w * 0.76, h * 0.60)
      ..lineTo(w * 0.64, h * 0.64)
      ..lineTo(w * 0.62, h * 0.84)
      ..lineTo(w * 0.52, h * 0.84)
      ..lineTo(w * 0.52, h * 0.68)
      ..lineTo(w * 0.36, h * 0.68)
      ..lineTo(w * 0.34, h * 0.84)
      ..lineTo(w * 0.24, h * 0.84)
      ..lineTo(w * 0.26, h * 0.66)
      ..close();
    c.drawPath(body, f);
    c.drawPath(body, s);

    // Horns
    c.drawLine(Offset(w * 0.68, h * 0.38), Offset(w * 0.84, h * 0.26), s..strokeWidth = w * 0.04);
    c.drawLine(Offset(w * 0.82, h * 0.50), Offset(w * 0.89, h * 0.42), s);
    if (isFossil) {
      c.drawLine(Offset(w * 0.24, h * 0.56), Offset(w * 0.58, h * 0.50), b);
      for (int i = 0; i < 4; i++) {
        final x = w * (0.34 + i * 0.07);
        c.drawLine(Offset(x, h * 0.50), Offset(x, h * 0.64), b);
      }
    }
  }

  void _drawStegosaurus(Canvas c, double w, double h, Paint f, Paint s, Paint b) {
    // Back plates
    final plateColor = isFossil ? AppColors.boneCream : AppColors.sandyAmber;
    final plateFill = Paint()..color = isLocked ? color : plateColor;
    for (int i = 0; i < 5; i++) {
      final cx = w * (0.28 + i * 0.09);
      final cy = h * (0.48 - (i == 2 ? 0.12 : (i == 1 || i == 3 ? 0.08 : 0.02)));
      final plate = Path()
        ..moveTo(cx - w * 0.04, cy + h * 0.08)
        ..lineTo(cx, cy - h * 0.09)
        ..lineTo(cx + w * 0.04, cy + h * 0.08)
        ..close();
      c.drawPath(plate, plateFill);
      c.drawPath(plate, s);
    }

    final body = Path()
      ..moveTo(w * 0.10, h * 0.66)
      ..quadraticBezierTo(w * 0.44, h * 0.34, w * 0.72, h * 0.52)
      ..lineTo(w * 0.86, h * 0.54)
      ..lineTo(w * 0.82, h * 0.62)
      ..lineTo(w * 0.66, h * 0.64)
      ..lineTo(w * 0.64, h * 0.84)
      ..lineTo(w * 0.54, h * 0.84)
      ..lineTo(w * 0.54, h * 0.68)
      ..lineTo(w * 0.36, h * 0.68)
      ..lineTo(w * 0.34, h * 0.84)
      ..lineTo(w * 0.24, h * 0.84)
      ..lineTo(w * 0.26, h * 0.68)
      ..close();
    c.drawPath(body, f);
    c.drawPath(body, s);
    if (isFossil) {
      c.drawLine(Offset(w * 0.24, h * 0.58), Offset(w * 0.64, h * 0.58), b);
      for (int i = 0; i < 4; i++) {
        final x = w * (0.34 + i * 0.08);
        c.drawLine(Offset(x, h * 0.52), Offset(x, h * 0.65), b);
      }
    }
  }

  void _drawVelociraptor(Canvas c, double w, double h, Paint f, Paint s, Paint b) {
    final body = Path()
      ..moveTo(w * 0.08, h * 0.48)
      ..quadraticBezierTo(w * 0.30, h * 0.52, w * 0.54, h * 0.44)
      ..lineTo(w * 0.68, h * 0.24)
      ..lineTo(w * 0.88, h * 0.30)
      ..lineTo(w * 0.72, h * 0.38)
      ..lineTo(w * 0.62, h * 0.54)
      ..lineTo(w * 0.54, h * 0.84)
      ..lineTo(w * 0.46, h * 0.84)
      ..lineTo(w * 0.48, h * 0.60)
      ..lineTo(w * 0.36, h * 0.60)
      ..lineTo(w * 0.30, h * 0.84)
      ..lineTo(w * 0.22, h * 0.84)
      ..lineTo(w * 0.28, h * 0.58)
      ..close();
    c.drawPath(body, f);
    c.drawPath(body, s);
    if (isFossil) {
      c.drawLine(Offset(w * 0.14, h * 0.50), Offset(w * 0.58, h * 0.48), b);
      c.drawLine(Offset(w * 0.40, h * 0.46), Offset(w * 0.42, h * 0.58), b);
      c.drawLine(Offset(w * 0.48, h * 0.44), Offset(w * 0.50, h * 0.56), b);
    }
  }

  void _drawBrachiosaurus(Canvas c, double w, double h, Paint f, Paint s, Paint b) {
    final body = Path()
      ..moveTo(w * 0.12, h * 0.72)
      ..quadraticBezierTo(w * 0.32, h * 0.52, w * 0.54, h * 0.48)
      ..lineTo(w * 0.68, h * 0.16)
      ..quadraticBezierTo(w * 0.82, h * 0.12, w * 0.84, h * 0.22)
      ..lineTo(w * 0.72, h * 0.26)
      ..lineTo(w * 0.64, h * 0.56)
      ..lineTo(w * 0.62, h * 0.86)
      ..lineTo(w * 0.52, h * 0.86)
      ..lineTo(w * 0.52, h * 0.64)
      ..lineTo(w * 0.36, h * 0.66)
      ..lineTo(w * 0.34, h * 0.86)
      ..lineTo(w * 0.25, h * 0.86)
      ..lineTo(w * 0.26, h * 0.70)
      ..close();
    c.drawPath(body, f);
    c.drawPath(body, s);
    if (isFossil) {
      c.drawLine(Offset(w * 0.26, h * 0.66), Offset(w * 0.70, h * 0.22), b);
      for (int i = 0; i < 4; i++) {
        final x = w * (0.34 + i * 0.06);
        c.drawLine(Offset(x, h * 0.54), Offset(x, h * 0.64), b);
      }
    }
  }

  void _drawPteranodon(Canvas c, double w, double h, Paint f, Paint s, Paint b) {
    final body = Path()
      ..moveTo(w * 0.08, h * 0.50)
      ..quadraticBezierTo(w * 0.32, h * 0.24, w * 0.46, h * 0.42)
      ..lineTo(w * 0.34, h * 0.26)
      ..lineTo(w * 0.58, h * 0.30)
      ..lineTo(w * 0.90, h * 0.42)
      ..lineTo(w * 0.58, h * 0.46)
      ..quadraticBezierTo(w * 0.70, h * 0.64, w * 0.88, h * 0.74)
      ..lineTo(w * 0.52, h * 0.60)
      ..lineTo(w * 0.42, h * 0.68)
      ..lineTo(w * 0.38, h * 0.56)
      ..close();
    c.drawPath(body, f);
    c.drawPath(body, s);
    if (isFossil) {
      c.drawLine(Offset(w * 0.16, h * 0.48), Offset(w * 0.80, h * 0.42), b);
      c.drawLine(Offset(w * 0.48, h * 0.46), Offset(w * 0.78, h * 0.68), b);
    }
  }

  @override
  bool shouldRepaint(covariant _DinoPainter oldDelegate) {
    return oldDelegate.species != species ||
        oldDelegate.color != color ||
        oldDelegate.isFossil != isFossil ||
        oldDelegate.isLocked != isLocked;
  }
}
