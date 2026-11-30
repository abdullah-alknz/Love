import 'dart:math';
import 'package:flutter/material.dart';

class HeartRainBackground extends StatefulWidget {
  final Widget child;

  const HeartRainBackground({
    super.key,
    required this.child,
  });

  @override
  State<HeartRainBackground> createState() =>
      _HeartRainBackgroundState();
}

class _HeartRainBackgroundState
    extends State<HeartRainBackground>
    with SingleTickerProviderStateMixin {

  late AnimationController controller;

  final Random random = Random();

  final List<Particle> particles = [];

  @override
  void initState() {
    super.initState();

    // إنشاء العناصر
    for (int i = 0; i < 40; i++) {
      particles.add(createParticle(randomY: true));
    }

    // تشغيل الأنيميشن
    controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 1),
    )..repeat();

    controller.addListener(updateParticles);
  }

  Particle createParticle({bool randomY = false}) {
    return Particle(
      x: random.nextDouble(),
      y: randomY ? random.nextDouble() : -0.1,
      size: 12 + random.nextDouble() * 22,
      speed: 0.001 + random.nextDouble() * 0.003,
      rotation: random.nextDouble() * 2 * pi,
      rotationSpeed: (random.nextDouble() - 0.5) * 0.025,
      type: random.nextBool() ? 0 : 1,
      sway: random.nextDouble() * 2 * pi,
    );
  }

  void updateParticles() {
    for (int i = 0; i < particles.length; i++) {
      final p = particles[i];

      // النزول لأسفل
      p.y += p.speed;

      // الحركة الجانبية
      p.x += sin(p.sway) * 0.0005;
      p.sway += 0.025;

      // الدوران
      p.rotation += p.rotationSpeed;

      // إعادة العنصر للأعلى
      if (p.y > 1.1) {
        particles[i] = createParticle();
      }
    }

    setState(() {});
  }

  @override
  void dispose() {
    controller.removeListener(updateParticles);
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return Stack(
          fit: StackFit.expand,
          children: [
            widget.child,

            IgnorePointer(
              child: CustomPaint(
                painter: RainPainter(particles),
                size: Size(
                  constraints.maxWidth,
                  constraints.maxHeight,
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}

class Particle {
  double x;
  double y;
  double size;
  double speed;
  double rotation;
  double rotationSpeed;
  double sway;
  int type;

  Particle({
    required this.x,
    required this.y,
    required this.size,
    required this.speed,
    required this.rotation,
    required this.rotationSpeed,
    required this.sway,
    required this.type,
  });
}

class RainPainter extends CustomPainter {
  final List<Particle> particles;

  RainPainter(this.particles);

  @override
  void paint(Canvas canvas, Size size) {
    for (final p in particles) {
      final dx = p.x * size.width;
      final dy = p.y * size.height;

      canvas.save();

      canvas.translate(dx, dy);
      canvas.rotate(p.rotation);

      final paint = Paint()
        ..color = p.type == 0
            ? Colors.pink.withOpacity(0.65)
            : Colors.redAccent.withOpacity(0.55)
        ..style = PaintingStyle.fill;

      if (p.type == 0) {
        // رسم قلب
        final path = Path();

        path.moveTo(0, p.size * 0.35);
        path.cubicTo(
          -p.size,
          -p.size * 0.4,
          -p.size * 0.8,
          p.size * 0.9,
          0,
          p.size,
        );
        path.cubicTo(
          p.size * 0.8,
          p.size * 0.9,
          p.size,
          -p.size * 0.4,
          0,
          p.size * 0.35,
        );

        canvas.drawPath(path, paint);
      } else {
        // رسم وردة بسيطة
        for (int i = 0; i < 5; i++) {
          canvas.save();
          canvas.rotate(i * 2 * pi / 5);

          canvas.drawOval(
            Rect.fromCenter(
              center: Offset(0, -p.size * 0.35),
              width: p.size * 0.5,
              height: p.size * 0.7,
            ),
            paint,
          );

          canvas.restore();
        }

        canvas.drawCircle(
          Offset.zero,
          p.size * 0.16,
          Paint()..color = Colors.yellow,
        );
      }

      canvas.restore();
    }
  }

  @override
  bool shouldRepaint(covariant RainPainter oldDelegate) => true;
}