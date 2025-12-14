// 🔹 presentation/templates/champions_template.dart
import 'package:flutter/material.dart';
import '../../domain/entities/champion.dart';
import '../atoms/loading_indicator.dart';
import '../atoms/error_text.dart';
import '../organisms/champions_grid.dart';

class ChampionsTemplate extends StatelessWidget {
  final bool isLoading;
  final String? error;
  final List<Champion> champions;
  final Function(Champion) onChampionTap;

  const ChampionsTemplate({
    super.key,
    required this.isLoading,
    required this.error,
    required this.champions,
    required this.onChampionTap,
  });

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const LoadingIndicator();
    }

    if (error != null) {
      return ErrorText(message: error!);
    }

    return ChampionsGrid(
      champions: champions,
      onChampionTap: onChampionTap,
    );
  }
}