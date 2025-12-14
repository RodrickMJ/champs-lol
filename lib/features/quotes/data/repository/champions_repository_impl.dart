import '../../domain/entities/champion.dart';
import '../../domain/repository/champions_repository.dart';
import '../datasource/champions_remote_datasource.dart';

class ChampionsRepositoryImpl implements ChampionsRepository {
  final ChampionsRemoteDatasource datasource;

  ChampionsRepositoryImpl(this.datasource);

  @override
  Future<List<Champion>> getChampions() {
    return datasource.getChampions();
  }
}
