import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:quiz_app/data/questions.dart';
import 'package:quiz_app/question_screen.dart';
import 'package:quiz_app/results_screen.dart';
import 'package:quiz_app/review_screen.dart';
import 'package:quiz_app/start_screen.dart';
import 'package:quiz_app/theme/app_colors.dart';

enum QuizStage { start, questions, score, review }

class Quiz extends StatefulWidget {
  const Quiz({super.key});

  @override
  State<Quiz> createState() => _QuizState();
}

class _QuizState extends State<Quiz> {
  List<String> _selectedAnswers = [];
  var _stage = QuizStage.start;

  void _goTo(QuizStage stage) => setState(() => _stage = stage);

  void _startQuiz() {
    setState(() {
      _selectedAnswers = [];
      _stage = QuizStage.questions;
    });
  }

  void _finishQuiz(List<String> answers) {
    setState(() {
      _selectedAnswers = answers;
      _stage = QuizStage.score;
    });
  }

  @override
  Widget build(BuildContext context) {
    final Widget screen = switch (_stage) {
      QuizStage.start => StartScreen(onStart: _startQuiz),
      QuizStage.questions => QuestionsScreen(onFinish: _finishQuiz),
      QuizStage.score => ResultsScreen(
          chosenAnswers: _selectedAnswers,
          onViewResults: () => _goTo(QuizStage.review),
          onRestart: _startQuiz,
        ),
      QuizStage.review => ReviewScreen(
          chosenAnswers: _selectedAnswers,
          onBack: () => _goTo(QuizStage.score),
          onRestart: _startQuiz,
        ),
    };

    return MaterialApp(
      title: 'Quiz',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        scaffoldBackgroundColor: AppColors.background,
        fontFamily: GoogleFonts.poppins().fontFamily,
        colorScheme: const ColorScheme.dark(
          primary: AppColors.primary,
          onPrimary: AppColors.onPrimary,
          surface: AppColors.background,
        ),
      ),
      home: Scaffold(
        body: SafeArea(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 560),
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 350),
                switchInCurve: Curves.easeOut,
                switchOutCurve: Curves.easeIn,
                child: KeyedSubtree(key: ValueKey(_stage), child: screen),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Shared helper so the score and review screens agree on the result.
int countCorrect(List<String> answers) {
  var correct = 0;
  for (final (i, answer) in answers.indexed) {
    if (answer == questions[i].correctAnswer) correct++;
  }
  return correct;
}
