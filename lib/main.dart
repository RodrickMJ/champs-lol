import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:random_letters/features/quotes/presentation/provider/champions_provider.dart';
import 'package:random_letters/myapp.dart';
import 'core/di/injection_container.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await configureDependencies();

  runApp(
    ChangeNotifierProvider(
      create: (_) => getIt<ChampionsProvider>(),
      child: const MyApp(),
    ),
  );
}
