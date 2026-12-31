import 'package:flutter/material.dart';
import '../data/dinosaur_data.dart';
import '../state/game_state.dart';
import '../theme/app_theme.dart';
import '../widgets/dino_painter.dart';

class QuizScreen extends StatefulWidget {
  final GameState gameState;

  const QuizScreen({super.key, required this.gameState});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  int _index = 0;
  int _score = 0;
  int? _selectedOption;
  bool _finished = false;

  void _selectAnswer(int optionIndex) {
    if (_selectedOption != null) return;
    final question = DinosaurData.quizQuestions[_index];
    setState(() {
      _selectedOption = optionIndex;
      if (optionIndex == question.correctIndex) {
        _score++;
      }
    });
  }

  void _nextQuestion() {
    if (_index + 1 < DinosaurData.quizQuestions.length) {
      setState(() {
        _index++;
        _selectedOption = null;
      });
    } else {
      widget.gameState
          .recordQuizResult(_score, DinosaurData.quizQuestions.length);
      setState(() => _finished = true);
    }
  }

  void _restart() {
    setState(() {
      _index = 0;
      _score = 0;
      _selectedOption = null;
      _finished = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_finished) {
      final total = DinosaurData.quizQuestions.length;
      final stars = _score * 10;
      return SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  Icons.emoji_events_rounded,
                  color: AppColors.sandyAmber,
                  size: 86,
                ),
                const SizedBox(height: 12),
                Text(
                  _score >= total - 1 ? 'Dino Genius!' : 'Great Job!',
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                const SizedBox(height: 8),
                Text(
                  'You answered $_score out of $total correctly!',
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: AppColors.mutedInk,
                  ),
                ),
                const SizedBox(height: 14),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
                  decoration: BoxDecoration(
                    color: AppColors.sandyAmber.withValues(alpha: 0.18),
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.star_rounded,
                          color: AppColors.deepAmber),
                      const SizedBox(width: 6),
                      Text(
                        '+$stars Explorer Stars Earned!',
                        style: const TextStyle(
                          fontWeight: FontWeight.w900,
                          color: AppColors.deepAmber,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                ElevatedButton.icon(
                  onPressed: _restart,
                  icon: const Icon(Icons.replay_rounded),
                  label: const Text('Play Again'),
                ),
              ],
            ),
          ),
        ),
      );
    }

    final question = DinosaurData.quizQuestions[_index];
    final dino = DinosaurData.byId(question.dinoId);
    final answered = _selectedOption != null;
    final isCorrect = _selectedOption == question.correctIndex;

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Dino Quiz',
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: AppColors.dinoGreen.withValues(alpha: 0.14),
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Text(
                    'Q${_index + 1}/${DinosaurData.quizQuestions.length}',
                    style: const TextStyle(
                      color: AppColors.dinoGreen,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: AppColors.surface,
                        borderRadius: BorderRadius.circular(26),
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.ink.withValues(alpha: 0.06),
                            blurRadius: 12,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Column(
                        children: [
                          DinoIllustration(
                            species: dino.species,
                            color: dino.accentColor,
                            size: 96,
                          ),
                          const SizedBox(height: 10),
                          Text(
                            question.question,
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w800,
                              color: AppColors.ink,
                              height: 1.3,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                    ...List.generate(question.options.length, (i) {
                      Color bg = AppColors.surface;
                      Color border = AppColors.ink.withValues(alpha: 0.08);
                      Color textColor = AppColors.ink;

                      if (answered) {
                        if (i == question.correctIndex) {
                          bg = AppColors.dinoGreen.withValues(alpha: 0.15);
                          border = AppColors.dinoGreen;
                          textColor = AppColors.dinoGreen;
                        } else if (i == _selectedOption) {
                          bg = AppColors.terracotta.withValues(alpha: 0.15);
                          border = AppColors.terracotta;
                          textColor = AppColors.terracotta;
                        }
                      }

                      return Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: Material(
                          color: bg,
                          borderRadius: BorderRadius.circular(18),
                          child: InkWell(
                            onTap: () => _selectAnswer(i),
                            borderRadius: BorderRadius.circular(18),
                            child: Container(
                              width: double.infinity,
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 18, vertical: 15),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(18),
                                border: Border.all(color: border, width: 2),
                              ),
                              child: Row(
                                children: [
                                  Expanded(
                                    child: Text(
                                      question.options[i],
                                      style: TextStyle(
                                        fontSize: 15.5,
                                        fontWeight: FontWeight.w700,
                                        color: textColor,
                                      ),
                                    ),
                                  ),
                                  if (answered && i == question.correctIndex)
                                    const Icon(Icons.check_circle_rounded,
                                        color: AppColors.dinoGreen),
                                  if (answered &&
                                      i == _selectedOption &&
                                      i != question.correctIndex)
                                    const Icon(Icons.cancel_rounded,
                                        color: AppColors.terracotta),
                                ],
                              ),
                            ),
                          ),
                        ),
                      );
                    }),
                    if (answered) ...[
                      const SizedBox(height: 6),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: (isCorrect
                                  ? AppColors.dinoGreen
                                  : AppColors.sandyAmber)
                              .withValues(alpha: 0.14),
                          borderRadius: BorderRadius.circular(18),
                        ),
                        child: Text(
                          question.explanation,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 13.5,
                            fontWeight: FontWeight.w600,
                            color: AppColors.ink,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
            if (answered) ...[
              const SizedBox(height: 12),
              ElevatedButton(
                onPressed: _nextQuestion,
                child: Text(
                  _index + 1 < DinosaurData.quizQuestions.length
                      ? 'Next Question'
                      : 'See My Score!',
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
