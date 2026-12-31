import 'package:flutter/material.dart';
import 'screens/badges_screen.dart';
import 'screens/home_screen.dart';
import 'screens/museum_screen.dart';
import 'screens/quiz_screen.dart';
import 'state/game_state.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(const DinoDigApp());
}

class DinoDigApp extends StatefulWidget {
  const DinoDigApp({super.key});

  @override
  State<DinoDigApp> createState() => _DinoDigAppState();
}

class _DinoDigAppState extends State<DinoDigApp> {
  final GameState _gameState = GameState();
  int _currentIndex = 0;

  @override
  void dispose() {
    _gameState.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screens = [
      HomeScreen(gameState: _gameState),
      MuseumScreen(gameState: _gameState),
      QuizScreen(gameState: _gameState),
      BadgesScreen(gameState: _gameState),
    ];

    return MaterialApp(
      title: 'DinoDig',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: Scaffold(
        body: IndexedStack(
          index: _currentIndex,
          children: screens,
        ),
        bottomNavigationBar: NavigationBar(
          selectedIndex: _currentIndex,
          backgroundColor: AppColors.surface,
          indicatorColor: AppColors.dinoGreen.withValues(alpha: 0.16),
          onDestinationSelected: (index) {
            setState(() => _currentIndex = index);
          },
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.explore_outlined),
              selectedIcon:
                  Icon(Icons.explore_rounded, color: AppColors.dinoGreen),
              label: 'Dig',
            ),
            NavigationDestination(
              icon: Icon(Icons.museum_outlined),
              selectedIcon:
                  Icon(Icons.museum_rounded, color: AppColors.dinoGreen),
              label: 'Museum',
            ),
            NavigationDestination(
              icon: Icon(Icons.quiz_outlined),
              selectedIcon:
                  Icon(Icons.quiz_rounded, color: AppColors.dinoGreen),
              label: 'Quiz',
            ),
            NavigationDestination(
              icon: Icon(Icons.emoji_events_outlined),
              selectedIcon:
                  Icon(Icons.emoji_events_rounded, color: AppColors.dinoGreen),
              label: 'Badges',
            ),
          ],
        ),
      ),
    );
  }
}
