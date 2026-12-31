import 'package:flutter/material.dart';
import '../state/game_state.dart';
import '../theme/app_theme.dart';

class BadgesScreen extends StatelessWidget {
  final GameState gameState;

  const BadgesScreen({super.key, required this.gameState});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: gameState,
      builder: (context, _) {
        final badges = gameState.badges;
        final unlockedCount = badges.where((b) => b.unlocked).length;

        return SafeArea(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
            children: [
              Text(
                'Explorer Badges',
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              const SizedBox(height: 4),
              Text(
                '$unlockedCount of ${badges.length} badges earned • ${gameState.explorerRank}',
                style: const TextStyle(
                  color: AppColors.mutedInk,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: _MiniStatCard(
                      label: 'Stars',
                      value: '${gameState.stars}',
                      icon: Icons.star_rounded,
                      color: AppColors.sandyAmber,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _MiniStatCard(
                      label: 'Layers Dug',
                      value: '${gameState.tilesExcavated}',
                      icon: Icons.terrain_rounded,
                      color: AppColors.dirtMid,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _MiniStatCard(
                      label: 'Best Quiz',
                      value: '${gameState.bestQuizScore}/6',
                      icon: Icons.school_rounded,
                      color: AppColors.dinoGreen,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              ...badges.map(
                (badge) => Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: badge.unlocked
                          ? AppColors.surface
                          : AppColors.boneCream.withValues(alpha: 0.7),
                      borderRadius: BorderRadius.circular(22),
                      border: Border.all(
                        color: badge.unlocked
                            ? badge.color.withValues(alpha: 0.35)
                            : Colors.transparent,
                        width: 2,
                      ),
                      boxShadow: badge.unlocked
                          ? [
                              BoxShadow(
                                color: AppColors.ink.withValues(alpha: 0.05),
                                blurRadius: 8,
                                offset: const Offset(0, 3),
                              ),
                            ]
                          : null,
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 52,
                          height: 52,
                          decoration: BoxDecoration(
                            color: badge.unlocked
                                ? badge.color.withValues(alpha: 0.16)
                                : AppColors.ink.withValues(alpha: 0.08),
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            badge.unlocked ? badge.icon : Icons.lock_rounded,
                            color: badge.unlocked
                                ? badge.color
                                : AppColors.mutedInk,
                            size: 28,
                          ),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                badge.title,
                                style: TextStyle(
                                  fontWeight: FontWeight.w800,
                                  fontSize: 15.5,
                                  color: badge.unlocked
                                      ? AppColors.ink
                                      : AppColors.mutedInk,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                badge.description,
                                style: const TextStyle(
                                  fontSize: 12.5,
                                  color: AppColors.mutedInk,
                                ),
                              ),
                            ],
                          ),
                        ),
                        if (badge.unlocked)
                          Icon(
                            Icons.verified_rounded,
                            color: badge.color,
                          ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _MiniStatCard extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;
  final Color color;

  const _MiniStatCard({
    required this.label,
    required this.value,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 8),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: AppColors.ink.withValues(alpha: 0.05),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 24),
          const SizedBox(height: 4),
          Text(
            value,
            style: const TextStyle(
              fontWeight: FontWeight.w900,
              fontSize: 17,
              color: AppColors.ink,
            ),
          ),
          Text(
            label,
            style: const TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w700,
              color: AppColors.mutedInk,
            ),
          ),
        ],
      ),
    );
  }
}
