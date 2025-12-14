// presentation/app/my_app.dart
import 'package:flutter/material.dart';
import 'package:random_letters/features/quotes/presentation/pages/champions_page.dart';
import 'package:random_letters/core/theme/app_theme.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Champs de League Of Legends',
      theme: AppTheme.dark(),
      home: const ChampionsPage(),
    );
  }
}