// 🔹 presentation/pages/champion_detail_page.dart
import 'package:flutter/material.dart';
import '../../domain/entities/champion.dart';
import '../organisms/champion_detail_content.dart';

class ChampionDetailPage extends StatelessWidget {
  final Champion champion;

  const ChampionDetailPage({super.key, required this.champion});

  @override
  Widget build(BuildContext context) {
    return ChampionDetailContent(champion: champion);
  }
}