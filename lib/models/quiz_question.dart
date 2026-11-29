class QuizQuestion {
  const QuizQuestion({
    required this.text,
    required this.answers,
    required this.category,
    required this.fact,
  });

  final String text;

  /// The first answer in the list is always the correct one.
  final List<String> answers;
  final String category;

  /// Shown after the player answers.
  final String fact;

  String get correctAnswer => answers.first;

  List<String> get shuffledAnswers => List.of(answers)..shuffle();
}
