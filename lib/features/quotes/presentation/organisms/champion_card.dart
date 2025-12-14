//  presentation/organisms/champion_card.dart
import 'package:flutter/material.dart';
import '../../domain/entities/champion.dart';
import '../atoms/champion_image.dart';
import '../molecules/champion_info.dart';
import '../molecules/animated_card_wrapper.dart';
import '../molecules/gradient_container.dart';

class ChampionCard extends StatelessWidget {
  final Champion champion;
  final VoidCallback onTap;

  const ChampionCard({
    super.key,
    required this.champion,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedCardWrapper(
      onTap: onTap,
      child: GradientContainer(
        child: Column(
          children: [
            Expanded(
              flex: 3,
              child: Hero(
                tag: champion.id,
                child: ChampionImage(
                  championId: champion.id,
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(24),
                  ),
                ),
              ),
            ),

            Expanded(
              flex: 2,
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 8,
                ),
                child: Center(
                  child: ChampionInfo(
                    name: champion.name,
                    title: champion.title,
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