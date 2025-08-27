import 'dart:ui';

import 'package:flutter/material.dart';

class GlassContainer extends StatelessWidget {
  const GlassContainer({
    super.key,
    required this.child,
    this.borderRadius = 24,
    this.padding = const EdgeInsets.all(16),
    this.margin = EdgeInsets.zero,
    this.blur = 18,
    this.borderWidth = 1.4,
    this.backgroundColor,
    this.borderGradient,
    this.boxShadows,
    this.width,
    this.height,
  });

  final Widget child;
  final double borderRadius;
  final EdgeInsets padding;
  final EdgeInsets margin;
  final double blur;
  final double borderWidth;
  final Color? backgroundColor;
  final Gradient? borderGradient;
  final List<BoxShadow>? boxShadows;
  final double? width;
  final double? height;

  @override
  Widget build(BuildContext context) {
    final Color resolvedBackgroundColor =
        backgroundColor ?? Colors.white.withOpacity(0.10);
    final Gradient resolvedBorderGradient = borderGradient ??
        const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0x66FFFFFF),
            Color(0x22FFFFFF),
          ],
        );
    final List<BoxShadow> resolvedShadows = boxShadows ?? [
      BoxShadow(
        color: Colors.white.withOpacity(0.06),
        blurRadius: 24,
        spreadRadius: 0,
        offset: const Offset(0, 8),
      ),
    ];

    final BorderRadius borderRadiusGeometry =
        BorderRadius.circular(borderRadius);
    final BorderRadius innerRadiusGeometry =
        BorderRadius.circular((borderRadius - borderWidth).clamp(0, 1000));

    return Container
        (
      margin: margin,
      decoration: BoxDecoration(
        gradient: resolvedBorderGradient,
        borderRadius: borderRadiusGeometry,
        boxShadow: resolvedShadows,
      ),
      padding: EdgeInsets.all(borderWidth),
      child: ClipRRect(
        borderRadius: innerRadiusGeometry,
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: blur, sigmaY: blur),
          child: Container(
            width: width,
            height: height,
            decoration: BoxDecoration(
              color: resolvedBackgroundColor,
              borderRadius: innerRadiusGeometry,
            ),
            padding: padding,
            child: child,
          ),
        ),
      ),
    );
  }
}

