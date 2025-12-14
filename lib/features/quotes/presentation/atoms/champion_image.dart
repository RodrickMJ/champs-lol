// 🔹 presentation/atoms/champion_image.dart
import 'package:flutter/material.dart';

class ChampionImage extends StatelessWidget {
  final String championId;
  final BorderRadius? borderRadius;
  final BoxFit fit;

  const ChampionImage({
    super.key,
    required this.championId,
    this.borderRadius,
    this.fit = BoxFit.cover,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: borderRadius ?? BorderRadius.zero,
      child: Image.network(
        'https://ddragon.leagueoflegends.com/cdn/14.20.1/img/champion/$championId.png',
        fit: fit,
        errorBuilder: (_, __, ___) => Container(
          color: Colors.grey.shade800,
          child: const Icon(Icons.broken_image, color: Colors.white54),
        ),
      ),
    );
  }
}