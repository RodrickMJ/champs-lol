//  presentation/organisms/champion_detail_content.dart
import 'package:flutter/material.dart';
import 'package:random_letters/core/theme/app_theme.dart';
import '../../domain/entities/champion.dart';
import '../atoms/champion_splash.dart';

class ChampionDetailContent extends StatelessWidget {
  final Champion champion;

  const ChampionDetailContent({super.key, required this.champion});

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    
    return Container(
      height: screenHeight * 0.75,
      decoration: BoxDecoration(
        color: AppTheme.backgroundColor,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(32)),
      ),
      child: Column(
        children: [
          // Handle para cerrar
          Container(
            margin: const EdgeInsets.only(top: 12, bottom: 8),
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  AppTheme.primaryColor.withOpacity(0.6),
                  AppTheme.secondaryColor.withOpacity(0.6),
                ],
              ),
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  // Imagen
                  AspectRatio(
                    aspectRatio: 16 / 9,
                    child: Stack(
                      children: [
                        Positioned.fill(
                          child: ShaderMask(
                            shaderCallback: (rect) {
                              return LinearGradient(
                                colors: [
                                  AppTheme.backgroundColor.withOpacity(0.9),
                                  Colors.transparent,
                                ],
                                begin: Alignment.bottomCenter,
                                end: Alignment.topCenter,
                              ).createShader(rect);
                            },
                            blendMode: BlendMode.darken,
                            child: Hero(
                              tag: champion.id,
                              child: ClipRRect(
                                borderRadius: const BorderRadius.vertical(
                                  top: Radius.circular(32),
                                ),
                                child: ChampionSplash(championId: champion.id),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  
                  // Información
                  Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Nombre con gradiente
                        ShaderMask(
                          shaderCallback: (bounds) => LinearGradient(
                            colors: [
                              AppTheme.primaryColor,
                              AppTheme.secondaryColor,
                            ],
                          ).createShader(bounds),
                          child: Text(
                            champion.name,
                            style: const TextStyle(
                              fontSize: 32,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ),
                        const SizedBox(height: 8),
                        
                        // Título
                        Text(
                          champion.title,
                          style: TextStyle(
                            fontSize: 18,
                            color: AppTheme.accentColor.withOpacity(0.9),
                            fontStyle: FontStyle.italic,
                          ),
                        ),
                        
                        const SizedBox(height: 24),
                        
                        // Divisor con gradiente
                        Container(
                          height: 2,
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                AppTheme.primaryColor.withOpacity(0.6),
                                AppTheme.secondaryColor.withOpacity(0.6),
                                AppTheme.accentColor.withOpacity(0.4),
                              ],
                            ),
                            borderRadius: BorderRadius.circular(2),
                          ),
                        ),
                        
                        const SizedBox(height: 24),
                        
                        // Descripción
                        Text(
                          champion.blurb,
                          style: const TextStyle(
                            fontSize: 15,
                            color: Colors.white70,
                            height: 1.6,
                          ),
                          textAlign: TextAlign.justify,
                        ),
                        
                        const SizedBox(height: 32),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}