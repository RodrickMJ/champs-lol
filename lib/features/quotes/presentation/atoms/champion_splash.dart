// 🔹 presentation/atoms/champion_splash.dart
import 'package:flutter/material.dart';

class ChampionSplash extends StatelessWidget {
  final String championId;

  const ChampionSplash({super.key, required this.championId});

  @override
  Widget build(BuildContext context) {
    return Image.network(
      'https://ddragon.leagueoflegends.com/cdn/img/champion/splash/${championId}_0.jpg',
      fit: BoxFit.cover,
      errorBuilder: (_, __, ___) => Container(
        color: Colors.grey.shade900,
        child: const Center(
          child: Icon(Icons.broken_image, color: Colors.white30, size: 48),
        ),
      ),
    );
  }
}
