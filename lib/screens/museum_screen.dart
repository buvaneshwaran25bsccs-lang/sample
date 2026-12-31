import 'package:flutter/material.dart';
import '../data/dinosaur_data.dart';
import '../models/dinosaur.dart';
import '../state/game_state.dart';
import '../theme/app_theme.dart';
import '../widgets/dino_painter.dart';

class MuseumScreen extends StatelessWidget {
  final GameState gameState;

  const MuseumScreen({super.key, required this.gameState});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: gameState,
      builder: (context, _) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Fossil Museum',
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                const SizedBox(height: 4),
                Text(
                  '${gameState.discoveredCount} of ${gameState.totalDinosaurs} dinosaurs unlocked',
                  style: const TextStyle(
                    color: AppColors.mutedInk,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 12),
                ClipRRect(
                  borderRadius: BorderRadius.circular(999),
                  child: LinearProgressIndicator(
                    value: gameState.museumProgress,
                    minHeight: 10,
                    backgroundColor: AppColors.boneCream,
                    valueColor: const AlwaysStoppedAnimation<Color>(
                      AppColors.dinoGreen,
                    ),
                  ),
                ),
                const SizedBox(height: 18),
                Expanded(
                  child: GridView.builder(
                    padding: const EdgeInsets.only(bottom: 24),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      mainAxisSpacing: 14,
                      crossAxisSpacing: 14,
                      childAspectRatio: 0.86,
                    ),
                    itemCount: DinosaurData.dinosaurs.length,
                    itemBuilder: (context, index) {
                      final dino = DinosaurData.dinosaurs[index];
                      final unlocked = gameState.isDiscovered(dino.id);
                      return _MuseumCard(
                        dino: dino,
                        unlocked: unlocked,
                        onTap: unlocked
                            ? () => _showFieldGuide(context, dino)
                            : () {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(
                                      'Dig at ${dino.digSiteName} to unlock this dinosaur!',
                                    ),
                                    behavior: SnackBarBehavior.floating,
                                  ),
                                );
                              },
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _showFieldGuide(BuildContext context, Dinosaur dino) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.background,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
      ),
      builder: (ctx) => DraggableScrollableSheet(
        expand: false,
        initialChildSize: 0.78,
        minChildSize: 0.5,
        maxChildSize: 0.92,
        builder: (_, controller) => ListView(
          controller: controller,
          padding: const EdgeInsets.fromLTRB(22, 12, 22, 28),
          children: [
            Center(
              child: Container(
                width: 44,
                height: 5,
                decoration: BoxDecoration(
                  color: AppColors.ink.withValues(alpha: 0.16),
                  borderRadius: BorderRadius.circular(999),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Center(
              child: Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: dino.accentColor.withValues(alpha: 0.12),
                  shape: BoxShape.circle,
                ),
                child: DinoIllustration(
                  species: dino.species,
                  color: dino.accentColor,
                  size: 130,
                ),
              ),
            ),
            const SizedBox(height: 12),
            Text(
              dino.name,
              textAlign: TextAlign.center,
              style: Theme.of(ctx).textTheme.headlineMedium,
            ),
            Text(
              '"${dino.pronunciation}"  •  ${dino.meaning}',
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: AppColors.mutedInk,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 16),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              alignment: WrapAlignment.center,
              children: [
                _InfoChip(label: dino.dietLabel, color: dino.accentColor),
                _InfoChip(label: dino.location, color: AppColors.skyTeal),
                _InfoChip(label: dino.length, color: AppColors.dinoGreen),
                _InfoChip(label: dino.weight, color: AppColors.sandyAmber),
              ],
            ),
            const SizedBox(height: 18),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                children: [
                  const Icon(Icons.schedule_rounded,
                      color: AppColors.berryPurple),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'Lived during: ${dino.era}',
                      style: const TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 13.5,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Text(
              'Fun Facts',
              style: Theme.of(ctx).textTheme.titleLarge,
            ),
            const SizedBox(height: 8),
            ...dino.funFacts.map(
              (fact) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: AppColors.surface,
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Icon(
                        Icons.auto_awesome_rounded,
                        color: AppColors.sandyAmber,
                        size: 20,
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          fact,
                          style: const TextStyle(
                            fontSize: 14,
                            height: 1.35,
                            color: AppColors.ink,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MuseumCard extends StatelessWidget {
  final Dinosaur dino;
  final bool unlocked;
  final VoidCallback onTap;

  const _MuseumCard({
    required this.dino,
    required this.unlocked,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.surface,
      borderRadius: BorderRadius.circular(24),
      elevation: 2,
      shadowColor: AppColors.ink.withValues(alpha: 0.08),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(24),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            children: [
              Align(
                alignment: Alignment.topRight,
                child: Icon(
                  unlocked ? Icons.menu_book_rounded : Icons.lock_rounded,
                  size: 18,
                  color: unlocked ? dino.accentColor : AppColors.mutedInk,
                ),
              ),
              Expanded(
                child: Center(
                  child: DinoIllustration(
                    species: dino.species,
                    color: dino.accentColor,
                    isLocked: !unlocked,
                    size: 94,
                  ),
                ),
              ),
              Text(
                unlocked ? dino.name : '???',
                textAlign: TextAlign.center,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontWeight: FontWeight.w800,
                  fontSize: 14,
                  color: AppColors.ink,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                unlocked ? dino.dietLabel : dino.digSiteName,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 11.5,
                  fontWeight: FontWeight.w600,
                  color: unlocked ? dino.accentColor : AppColors.mutedInk,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _InfoChip extends StatelessWidget {
  final String label;
  final Color color;

  const _InfoChip({required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: color,
          fontWeight: FontWeight.w800,
          fontSize: 12,
        ),
      ),
    );
  }
}
