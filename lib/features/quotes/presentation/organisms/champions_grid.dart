// 🔹 presentation/organisms/champions_grid.dart
import 'package:flutter/material.dart';
import '../../domain/entities/champion.dart';
import 'champion_card.dart';

class ChampionsGrid extends StatelessWidget {
  final List<Champion> champions;
  final Function(Champion) onChampionTap;

  const ChampionsGrid({
    super.key,
    required this.champions,
    required this.onChampionTap,
  });

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final crossAxisCount = screenWidth > 600 ? 3 : 2; // 3 columnas en tablets
    
    return GridView.builder(
      padding: const EdgeInsets.all(16),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: crossAxisCount,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        childAspectRatio: 0.75,
      ),
      itemCount: champions.length,
      itemBuilder: (context, index) {
        final champion = champions[index];
        return ChampionCard(
          champion: champion,
          onTap: () => onChampionTap(champion),
        );
      },
    );
  }
}