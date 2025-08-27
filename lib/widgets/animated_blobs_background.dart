import 'dart:math' as math;
import 'dart:ui';

import 'package:flutter/material.dart';

class AnimatedBlobsBackground extends StatefulWidget {
  const AnimatedBlobsBackground({super.key});

  @override
  State<AnimatedBlobsBackground> createState() => _AnimatedBlobsBackgroundState();
}

class _AnimatedBlobsBackgroundState extends State<AnimatedBlobsBackground>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 18),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: SizedBox.expand(
        child: Stack(
          children: [
            // Subtle deep background gradient
            Positioned.fill(
              child: DecoratedBox(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      Color(0xFF0B0B0F),
                      Color(0xFF10131A),
                    ],
                  ),
                ),
              ),
            ),
            // Blurred animated blobs
            Positioned.fill(
              child: ImageFiltered(
                imageFilter: ImageFilter.blur(sigmaX: 60, sigmaY: 60),
                child: AnimatedBuilder(
                  animation: _controller,
                  builder: (context, _) {
                    return LayoutBuilder(
                      builder: (context, constraints) {
                        final double width = constraints.maxWidth;
                        final double height = constraints.maxHeight;
                        final double s = math.min(width, height);
                        final double t = _controller.value * 2 * math.pi;

                        final _Blob b1 = _Blob(
                          size: s * 0.62,
                          left: width * (0.18 + 0.14 * math.sin(t)),
                          top: height * (0.22 + 0.10 * math.cos(t * 0.9)),
                          startColor: const Color(0xFF8A2BE2),
                          endColor: const Color(0xFFDE4DFF),
                        );
                        final _Blob b2 = _Blob(
                          size: s * 0.72,
                          left: width * (0.70 + 0.16 * math.sin(t * 0.8 + 2.0)),
                          top: height * (0.62 + 0.12 * math.cos(t * 1.1 + 1.4)),
                          startColor: const Color(0xFF00C2A8),
                          endColor: const Color(0xFF00FFC6),
                        );
                        final _Blob b3 = _Blob(
                          size: s * 0.50,
                          left: width * (0.50 + 0.18 * math.sin(t * 1.3 - 1.0)),
                          top: height * (0.45 + 0.15 * math.cos(t * 0.7 - 0.8)),
                          startColor: const Color(0xFF2D7FFF),
                          endColor: const Color(0xFF6AA8FF),
                        );

                        return Stack(
                          children: [
                            b1,
                            b2,
                            b3,
                          ],
                        );
                      },
                    );
                  },
                ),
              ),
            ),
            // Darken overlay for better glass contrast
            Positioned.fill(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.black.withOpacity(0.28),
                      Colors.black.withOpacity(0.08),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Blob extends StatelessWidget {
  const _Blob({
    required this.size,
    required this.left,
    required this.top,
    required this.startColor,
    required this.endColor,
  });

  final double size;
  final double left;
  final double top;
  final Color startColor;
  final Color endColor;

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: left - size / 2,
      top: top - size / 2,
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: RadialGradient(
            colors: [
              startColor.withOpacity(0.75),
              endColor.withOpacity(0.30),
              endColor.withOpacity(0.0),
            ],
            stops: const [0.0, 0.55, 1.0],
          ),
        ),
      ),
    );
  }
}

