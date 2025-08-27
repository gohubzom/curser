import 'package:flutter/material.dart';
import 'dart:math' as math;
import '../utils/constants.dart';

class AnimatedBackground extends StatefulWidget {
  const AnimatedBackground({super.key});

  @override
  State<AnimatedBackground> createState() => _AnimatedBackgroundState();
}

class _AnimatedBackgroundState extends State<AnimatedBackground>
    with TickerProviderStateMixin {
  late AnimationController _controller1;
  late AnimationController _controller2;
  late AnimationController _controller3;

  @override
  void initState() {
    super.initState();
    _controller1 = AnimationController(
      duration: AppAnimations.backgroundDuration1,
      vsync: this,
    )..repeat();

    _controller2 = AnimationController(
      duration: AppAnimations.backgroundDuration2,
      vsync: this,
    )..repeat(reverse: true);

    _controller3 = AnimationController(
      duration: AppAnimations.backgroundDuration3,
      vsync: this,
    )..repeat();
  }

  @override
  void dispose() {
    _controller1.dispose();
    _controller2.dispose();
    _controller3.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: AppColors.backgroundGradient,
        ),
      ),
      child: Stack(
        children: [
          // دوائر متحركة في الخلفية
          AnimatedBuilder(
            animation: _controller1,
            builder: (context, child) {
              return Transform.translate(
                offset: Offset(
                  math.sin(_controller1.value * 2 * math.pi) * 50,
                  math.cos(_controller1.value * 2 * math.pi) * 30,
                ),
                child: Container(
                  width: 200,
                  height: 200,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: RadialGradient(
                      colors: [
                        Colors.white.withOpacity(0.1),
                        Colors.transparent,
                      ],
                    ),
                  ),
                ),
              );
            },
          ),

          AnimatedBuilder(
            animation: _controller2,
            builder: (context, child) {
              return Transform.translate(
                offset: Offset(
                  math.cos(_controller2.value * 2 * math.pi) * 80,
                  math.sin(_controller2.value * 2 * math.pi) * 40,
                ),
                child: Container(
                  width: 150,
                  height: 150,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: RadialGradient(
                      colors: [
                        Colors.white.withOpacity(0.08),
                        Colors.transparent,
                      ],
                    ),
                  ),
                ),
              );
            },
          ),

          AnimatedBuilder(
            animation: _controller3,
            builder: (context, child) {
              return Transform.translate(
                offset: Offset(
                  math.sin(_controller3.value * 2 * math.pi) * 100,
                  math.cos(_controller3.value * 2 * math.pi) * 60,
                ),
                child: Container(
                  width: 120,
                  height: 120,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: RadialGradient(
                      colors: [
                        Colors.white.withOpacity(0.06),
                        Colors.transparent,
                      ],
                    ),
                  ),
                ),
              );
            },
          ),

          // تأثير الجزيئات المتحركة
          const ParticleEffect(
            particleCount: 30,
            particleColor: Colors.white,
            particleSize: 3.0,
            animationDuration: Duration(seconds: 8),
          ),

          // تأثير الموجات المتحركة
          const WaveEffect(
            waveColor: Colors.white,
            waveHeight: 25.0,
            animationDuration: Duration(seconds: 4),
            waveCount: 2,
          ),

          // تأثير الضباب
          Positioned.fill(
            child: CustomPaint(
              painter: LiquidGlassPainter(),
            ),
          ),
        ],
      ),
    );
  }
}

class LiquidGlassPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withOpacity(0.05)
      ..style = PaintingStyle.fill;

    // رسم أشكال عضوية متحركة
    final path = Path();

    // شكل عضوي في الأعلى
    path.moveTo(0, size.height * 0.2);
    path.quadraticBezierTo(
      size.width * 0.3,
      size.height * 0.1,
      size.width * 0.6,
      size.height * 0.2,
    );
    path.quadraticBezierTo(
      size.width * 0.8,
      size.height * 0.3,
      size.width,
      size.height * 0.2,
    );
    path.lineTo(size.width, size.height * 0.4);
    path.quadraticBezierTo(
      size.width * 0.7,
      size.height * 0.5,
      size.width * 0.4,
      size.height * 0.4,
    );
    path.quadraticBezierTo(
      size.width * 0.2,
      size.height * 0.3,
      0,
      size.height * 0.4,
    );
    path.close();

    canvas.drawPath(path, paint);

    // شكل عضوي في الأسفل
    final path2 = Path();
    path2.moveTo(0, size.height * 0.7);
    path2.quadraticBezierTo(
      size.width * 0.2,
      size.height * 0.8,
      size.width * 0.5,
      size.height * 0.7,
    );
    path2.quadraticBezierTo(
      size.width * 0.8,
      size.height * 0.6,
      size.width,
      size.height * 0.7,
    );
    path2.lineTo(size.width, size.height);
    path2.lineTo(0, size.height);
    path2.close();

    canvas.drawPath(path2, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class ParticleEffect extends StatefulWidget {
  final int particleCount;
  final Color particleColor;
  final double particleSize;
  final Duration animationDuration;

  const ParticleEffect({
    super.key,
    this.particleCount = 50,
    this.particleColor = Colors.white,
    this.particleSize = 2.0,
    this.animationDuration = const Duration(seconds: 10),
  });

  @override
  State<ParticleEffect> createState() => _ParticleEffectState();
}

class _ParticleEffectState extends State<ParticleEffect>
    with TickerProviderStateMixin {
  late List<AnimationController> _controllers;
  late List<Animation<double>> _animations;
  late List<Offset> _positions;
  late List<double> _sizes;

  @override
  void initState() {
    super.initState();
    _initializeParticles();
  }

  void _initializeParticles() {
    _controllers = List.generate(
      widget.particleCount,
      (index) => AnimationController(
        duration: widget.animationDuration,
        vsync: this,
      ),
    );

    _animations = _controllers.map((controller) {
      return Tween<double>(
        begin: 0.0,
        end: 1.0,
      ).animate(CurvedAnimation(
        parent: controller,
        curve: Curves.linear,
      ));
    }).toList();

    _positions = List.generate(
      widget.particleCount,
      (index) => Offset(
        math.Random().nextDouble(),
        math.Random().nextDouble(),
      ),
    );

    _sizes = List.generate(
      widget.particleCount,
      (index) => widget.particleSize * (0.5 + math.Random().nextDouble()),
    );

    // بدء الحركة
    for (var controller in _controllers) {
      controller.repeat();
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
        widget.particleCount,
        (index) => AnimatedBuilder(
          animation: _animations[index],
          builder: (context, child) {
            final animationValue = _animations[index].value;
            final position = _positions[index];
            final size = _sizes[index];

            // حساب الموقع المتحرك
            final x = position.dx + math.sin(animationValue * 2 * math.pi) * 0.1;
            final y = position.dy + math.cos(animationValue * 2 * math.pi) * 0.1;

            return Positioned(
              left: x * MediaQuery.of(context).size.width,
              top: y * MediaQuery.of(context).size.height,
              child: Opacity(
                opacity: 0.3 + 0.4 * math.sin(animationValue * 4 * math.pi),
                child: Container(
                  width: size,
                  height: size,
                  decoration: BoxDecoration(
                    color: widget.particleColor,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: widget.particleColor.withOpacity(0.5),
                        blurRadius: size * 2,
                        spreadRadius: size * 0.5,
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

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
