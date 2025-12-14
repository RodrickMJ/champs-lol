import '../entities/champion.dart';

abstract class ChampionsRepository {
  Future<List<Champion>> getChampions();
}
