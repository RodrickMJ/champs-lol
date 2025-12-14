//  presentation/molecules/hero_image.dart
import 'package:flutter/material.dart';
import '../atoms/champion_image.dart';

class HeroChampionImage extends StatelessWidget {
  final String championId;
  final BorderRadius? borderRadius;

  const HeroChampionImage({
    super.key,
    required this.championId,
    this.borderRadius,
  });

  @override
  Widget build(BuildContext context) {
    return Hero(
      tag: championId,
      child: ChampionImage(
        championId: championId,
        borderRadius: borderRadius,
      ),
    );
  }
}