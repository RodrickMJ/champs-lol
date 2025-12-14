// 🔹 presentation/atoms/gradient_text.dart
import 'package:flutter/material.dart';

class GradientText extends StatelessWidget {
  final String text;
  final TextStyle? style;
  final List<Color> gradientColors;
  final TextAlign? textAlign;

  const GradientText({
    super.key,
    required this.text,
    this.style,
    this.gradientColors = const [Color(0xFF6366F1), Color(0xFFEC4899)],
    this.textAlign,
  });

  @override
  Widget build(BuildContext context) {
    return ShaderMask(
      shaderCallback: (bounds) => LinearGradient(
        colors: gradientColors,
      ).createShader(bounds),
      child: Text(
        text,
        style: style?.copyWith(color: Colors.white) ?? 
               const TextStyle(color: Colors.white),
        textAlign: textAlign,
      ),
    );
  }
}