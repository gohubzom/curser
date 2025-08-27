import 'package:flutter/material.dart';
import 'dart:math' as math;

class WaveEffect extends StatefulWidget {
  final Color waveColor;
  final double waveHeight;
  final Duration animationDuration;
  final int waveCount;

  const WaveEffect({
    super.key,
    this.waveColor = Colors.white,
    this.waveHeight = 20.0,
    this.animationDuration = const Duration(seconds: 3),
    this.waveCount = 3,
  });

  @override
  State<WaveEffect> createState() => _WaveEffectState();
}

class _WaveEffectState extends State<WaveEffect>
    with TickerProviderStateMixin {
  late List<AnimationController> _controllers;
  late List<Animation<double>> _animations;

  @override
  void initState() {
    super.initState();
    _initializeWaves();
  }

  void _initializeWaves() {
    _controllers = List.generate(
      widget.waveCount,
      (index) => AnimationController(
        duration: widget.animationDuration,
        vsync: this,
      ),
    );

    _animations = _controllers.map((controller) {
      return Tween<double>(
        begin: 0.0,
        end: 2 * math.pi,
      ).animate(controller);
    }).toList();

    // بدء الحركة مع تأخير مختلف لكل موجة
    for (int i = 0; i < _controllers.length; i++) {
      Future.delayed(Duration(milliseconds: i * 500), () {
        if (mounted) {
          _controllers[i].repeat();
        }
      });
    }
  }

  @override
  void dispose() {
    for (var controller in _controllers) {
      controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: List.generate(
        widget.waveCount,
        (index) => AnimatedBuilder(
          animation: _animations[index],
          builder: (context, child) {
            return CustomPaint(
              painter: WavePainter(
                animation: _animations[index].value,
                color: widget.waveColor.withOpacity(0.1 - index * 0.02),
                waveHeight: widget.waveHeight + index * 5,
                frequency: 1.0 + index * 0.5,
              ),
              size: Size.infinite,
            );
          },
        ),
      ),
    );
  }
}

class WavePainter extends CustomPainter {
  final double animation;
  final Color color;
  final double waveHeight;
  final double frequency;

  WavePainter({
    required this.animation,
    required this.color,
    required this.waveHeight,
    required this.frequency,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    final path = Path();
    path.moveTo(0, size.height);

    for (double x = 0; x <= size.width; x += 5) {
      final y = size.height * 0.8 +
                math.sin((x / size.width) * 2 * math.pi * frequency + animation) *
                    waveHeight;
      path.lineTo(x, y);
    }

    path.lineTo(size.width, size.height);
    path.close();
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}