import '../entities/champion.dart';
import '../repository/champions_repository.dart';

class GetChampions {
  final ChampionsRepository repository;

  GetChampions(this.repository);

  Future<List<Champion>> call() => repository.getChampions();
}
