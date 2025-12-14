import 'package:get_it/get_it.dart';
import 'package:random_letters/core/network/http_client.dart';

import 'package:random_letters/features/quotes/data/datasource/champions_remote_datasource.dart';
import 'package:random_letters/features/quotes/data/repository/champions_repository_impl.dart';
import 'package:random_letters/features/quotes/domain/repository/champions_repository.dart';
import 'package:random_letters/features/quotes/domain/usecase/get_champions.dart';
import 'package:random_letters/features/quotes/presentation/provider/champions_provider.dart';

final GetIt getIt = GetIt.instance;

Future<void> configureDependencies() async {
  // 🔹 Core
  getIt.registerLazySingleton<HttpClient>(() => HttpClient());

  // 🔹 Datasource (IMPLEMENTACIÓN)
  getIt.registerLazySingleton<ChampionsRemoteDatasource>(
    () => ChampionsRemoteDatasourceImpl(getIt<HttpClient>()),
  );

  // 🔹 Repository
  getIt.registerLazySingleton<ChampionsRepository>(
    () => ChampionsRepositoryImpl(getIt<ChampionsRemoteDatasource>()),
  );

  // 🔹 UseCase
  getIt.registerLazySingleton<GetChampions>(
    () => GetChampions(getIt<ChampionsRepository>()),
  );

  // 🔹 Provider
  getIt.registerFactory<ChampionsProvider>(
    () => ChampionsProvider(getIt<GetChampions>()),
  );
}
