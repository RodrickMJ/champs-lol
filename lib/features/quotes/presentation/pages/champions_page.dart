//  presentation/pages/champions_page.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:random_letters/features/quotes/presentation/pages/champion_detail.dart';
import 'package:random_letters/features/quotes/presentation/provider/champions_provider.dart';
import 'package:random_letters/features/quotes/presentation/template/champions_template.dart';
import '../../domain/entities/champion.dart';


class ChampionsPage extends StatefulWidget {
  const ChampionsPage({super.key});

  @override
  State<ChampionsPage> createState() => _ChampionsPageState();
}

class _ChampionsPageState extends State<ChampionsPage> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      context.read<ChampionsProvider>().loadChampions();
    });
  }

  void _showChampionDetail(BuildContext context, Champion champion) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (_) => ChampionDetailPage(champion: champion),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Consumer<ChampionsProvider>(
          builder: (context, provider, _) {
            return ChampionsTemplate(
              isLoading: provider.isLoading,
              error: provider.error,
              champions: provider.champions,
              onChampionTap: (champion) => _showChampionDetail(context, champion),
            );
          },
        ),
      ),
    );
  }
}