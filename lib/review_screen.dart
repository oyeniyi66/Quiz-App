import 'package:flutter/material.dart';
import 'package:quiz_app/data/questions.dart';
import 'package:quiz_app/models/question_result.dart';
import 'package:quiz_app/questions_summary/questions_summary.dart';
import 'package:quiz_app/quiz.dart';
import 'package:quiz_app/theme/app_colors.dart';
import 'package:quiz_app/widgets/buttons.dart';

/// The full summary: every question, what you picked, the right answer and
/// the fact behind it.
class ReviewScreen extends StatelessWidget {
  const ReviewScreen({
    super.key,
    required this.chosenAnswers,
    required this.onBack,
    required this.onRestart,
  });

  final List<String> chosenAnswers;
  final VoidCallback onBack;
  final VoidCallback onRestart;

  @override
  Widget build(BuildContext context) {
    final results = [
      for (final (i, answer) in chosenAnswers.indexed)
        QuestionResult(
          index: i,
          question: questions[i].text,
          correctAnswer: questions[i].correctAnswer,
          userAnswer: answer,
          fact: questions[i].fact,
        ),
    ];
    final correct = countCorrect(chosenAnswers);

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              IconButton(
                onPressed: onBack,
                tooltip: 'Back to score',
                icon: const Icon(Icons.arrow_back_rounded),
                color: AppColors.textPrimary,
              ),
              const SizedBox(width: 4),
              const Expanded(
                child: Text(
                  'Your results',
                  style: TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 22,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  '$correct / ${questions.length}',
                  style: const TextStyle(
                    color: AppColors.onPrimary,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Expanded(child: QuestionsSummary(results)),
          const SizedBox(height: 16),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: PrimaryButton(
              label: 'Play again',
              icon: Icons.refresh_rounded,
              onPressed: onRestart,
            ),
          ),
        ],
      ),
    );
  }
}
