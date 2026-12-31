import 'package:flutter/material.dart';
import '../data/dinosaur_data.dart';
import '../models/dinosaur.dart';

class GameState extends ChangeNotifier {
  final Set<String> _discoveredIds = {};
  int _stars = 0;
  int _tilesExcavated = 0;
  int _bestQuizScore = 0;
  int _quizzesCompleted = 0;

  Set<String> get discoveredIds => Set.unmodifiable(_discoveredIds);
  int get stars => _stars;
  int get tilesExcavated => _tilesExcavated;
  int get bestQuizScore => _bestQuizScore;
  int get quizzesCompleted => _quizzesCompleted;
  int get discoveredCount => _discoveredIds.length;
  int get totalDinosaurs => DinosaurData.dinosaurs.length;

  bool isDiscovered(String dinoId) => _discoveredIds.contains(dinoId);

  String get explorerRank {
    if (_discoveredIds.length >= 6) return 'Master Paleontologist';
    if (_discoveredIds.length >= 4) return 'Senior Fossil Hunter';
    if (_discoveredIds.length >= 2) return 'Junior Digger';
    if (_discoveredIds.isNotEmpty) return 'Fossil Finder';
    return 'Rookie Explorer';
  }

  double get museumProgress =>
      totalDinosaurs == 0 ? 0 : _discoveredIds.length / totalDinosaurs;

  void recordTileExcavated({int starBonus = 1}) {
    _tilesExcavated++;
    _stars += starBonus;
    notifyListeners();
  }

  bool completeExcavation(String dinoId) {
    final isNew = _discoveredIds.add(dinoId);
    _stars += isNew ? 50 : 15;
    notifyListeners();
    return isNew;
  }

  void recordQuizResult(int score, int total) {
    _quizzesCompleted++;
    if (score > _bestQuizScore) {
      _bestQuizScore = score;
    }
    _stars += score * 10;
    notifyListeners();
  }

  List<ExplorerBadge> get badges => [
        ExplorerBadge(
          id: 'first_dig',
          title: 'First Discovery',
          description: 'Uncover your very first dinosaur fossil.',
          icon: Icons.emoji_events_rounded,
          color: const Color(0xFFF5A623),
          unlocked: _discoveredIds.isNotEmpty,
        ),
        ExplorerBadge(
          id: 'halfway',
          title: 'Dino Collector',
          description: 'Discover 3 dinosaurs for your museum.',
          icon: Icons.auto_awesome_rounded,
          color: const Color(0xFF29A9C4),
          unlocked: _discoveredIds.length >= 3,
        ),
        ExplorerBadge(
          id: 'master_museum',
          title: 'Full Museum',
          description: 'Discover all 6 prehistoric creatures!',
          icon: Icons.workspace_premium_rounded,
          color: const Color(0xFF7B5AC9),
          unlocked: _discoveredIds.length >= totalDinosaurs,
        ),
        ExplorerBadge(
          id: 'busy_digger',
          title: 'Busy Digger',
          description: 'Clear 25 layers of dirt, rock, or sand.',
          icon: Icons.construction_rounded,
          color: const Color(0xFFA06A3E),
          unlocked: _tilesExcavated >= 25,
        ),
        ExplorerBadge(
          id: 'quiz_whiz',
          title: 'Quiz Whiz',
          description: 'Score 5 or more in the Dino Quiz.',
          icon: Icons.school_rounded,
          color: const Color(0xFF2E9E6B),
          unlocked: _bestQuizScore >= 5,
        ),
        ExplorerBadge(
          id: 'star_hunter',
          title: 'Star Collector',
          description: 'Earn 150 explorer stars.',
          icon: Icons.star_rounded,
          color: const Color(0xFFE0644B),
          unlocked: _stars >= 150,
        ),
      ];
}
