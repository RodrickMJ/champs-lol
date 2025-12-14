import 'package:flutter/material.dart';
import 'package:random_letters/features/quotes/domain/usecase/get_champions.dart';
import '../../domain/entities/champion.dart';

class ChampionsProvider extends ChangeNotifier {
  final GetChampions getChampions;

  ChampionsProvider(this.getChampions);

  List<Champion> champions = [];
  bool isLoading = false;
  String? error;

  Future<void> loadChampions() async {
    isLoading = true;
    error = null;
    notifyListeners();

    try {
      champions = await getChampions();
    } catch (e) {
      error = 'No se pudieron cargar los campeones';
    }

    isLoading = false;
    notifyListeners();
  }
}
