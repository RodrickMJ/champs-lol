import '../../domain/entities/champion.dart';

class ChampionModel extends Champion {
  ChampionModel({
    required super.id,
    required super.name,
    required super.title,
    required super.blurb,
  });

  factory ChampionModel.fromJson(Map<String, dynamic> json) {
    return ChampionModel(
      id: json['id'],
      name: json['name'],
      title: json['title'],
      blurb: json['blurb'],
    );
  }
}
