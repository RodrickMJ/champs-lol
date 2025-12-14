// 🎨 presentation/atoms/loading_indicator.dart
import 'package:flutter/material.dart';
import 'package:random_letters/core/theme/app_theme.dart';

class LoadingIndicator extends StatelessWidget {
  final Color? color;

  const LoadingIndicator({super.key, this.color});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: CircularProgressIndicator(
        color: color ?? AppTheme.primaryColor,
        strokeWidth: 3,
      ),
    );
  }
}