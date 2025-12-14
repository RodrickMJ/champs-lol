import 'dart:convert';
import 'package:random_letters/core/network/http_client.dart';
import '../models/champion_model.dart';

abstract class ChampionsRemoteDatasource {
  Future<List<ChampionModel>> getChampions();
}

class ChampionsRemoteDatasourceImpl implements ChampionsRemoteDatasource {
  final HttpClient httpClient;

  ChampionsRemoteDatasourceImpl(this.httpClient);

  @override
  Future<List<ChampionModel>> getChampions() async {
    final response = await httpClient.client.get(
      Uri.parse(
        'https://ddragon.leagueoflegends.com/cdn/14.20.1/data/es_MX/champion.json',
      ),
    );

    if (response.statusCode != 200) {
      throw Exception('Error cargando campeones');
    }

    final Map<String, dynamic> decoded = jsonDecode(response.body);
    final Map<String, dynamic> data = decoded['data'];

    return data.values
        .map((json) => ChampionModel.fromJson(json))
        .toList();
  }
}
