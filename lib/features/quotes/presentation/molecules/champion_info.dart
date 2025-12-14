//  presentation/molecules/champion_info.dart
import 'package:flutter/material.dart';

class ChampionInfo extends StatelessWidget {
  final String name;
  final String title;
  final TextStyle? nameStyle;
  final TextStyle? titleStyle;

  const ChampionInfo({
    super.key,
    required this.name,
    required this.title,
    this.nameStyle,
    this.titleStyle,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          name,
          style: nameStyle ?? const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
          textAlign: TextAlign.center,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        const SizedBox(height: 4),
        Text(
          title,
          textAlign: TextAlign.center,
          style: titleStyle ?? const TextStyle(
            fontSize: 13,
            color: Colors.white70,
          ),
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
      ],
    );
  }
}