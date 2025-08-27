import 'package:flutter/material.dart';
import 'dart:math' as math;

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

class FloatingBubbles extends StatefulWidget {
  final int bubbleCount;
  final Color bubbleColor;
  final double maxBubbleSize;
  final Duration animationDuration;

  const FloatingBubbles({
    super.key,
    this.bubbleCount = 20,
    this.bubbleColor = Colors.white,
    this.maxBubbleSize = 30.0,
    this.animationDuration = const Duration(seconds: 15),
  });

  @override
  State<FloatingBubbles> createState() => _FloatingBubblesState();
}

class _FloatingBubblesState extends State<FloatingBubbles>
    with TickerProviderStateMixin {
  late List<AnimationController> _controllers;
  late List<Animation<double>> _animations;
  late List<Offset> _positions;
  late List<double> _sizes;

  @override
  void initState() {
    super.initState();
    _initializeBubbles();
  }

  void _initializeBubbles() {
    _controllers = List.generate(
      widget.bubbleCount,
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
        curve: Curves.easeInOut,
      ));
    }).toList();

    _positions = List.generate(
      widget.bubbleCount,
      (index) => Offset(
        math.Random().nextDouble(),
        math.Random().nextDouble(),
      ),
    );

    _sizes = List.generate(
      widget.bubbleCount,
      (index) => widget.maxBubbleSize * (0.3 + math.Random().nextDouble() * 0.7),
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
        widget.bubbleCount,
        (index) => AnimatedBuilder(
          animation: _animations[index],
          builder: (context, child) {
            final animationValue = _animations[index].value;
            final position = _positions[index];
            final size = _sizes[index];

            // حركة الفقاعة
            final x = position.dx + math.sin(animationValue * 2 * math.pi) * 0.05;
            final y = position.dy - animationValue * 0.5; // حركة صعودية

            // إعادة تعيين الفقاعة عند الوصول للقمة
            if (y < -0.1) {
              _positions[index] = Offset(
                math.Random().nextDouble(),
                1.1,
              );
            }

            return Positioned(
              left: x * MediaQuery.of(context).size.width,
              top: y * MediaQuery.of(context).size.height,
              child: Opacity(
                opacity: 0.1 + 0.2 * math.sin(animationValue * 3 * math.pi),
                child: Container(
                  width: size,
                  height: size,
                  decoration: BoxDecoration(
                    color: widget.bubbleColor.withOpacity(0.1),
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: widget.bubbleColor.withOpacity(0.3),
                      width: 1,
                    ),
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