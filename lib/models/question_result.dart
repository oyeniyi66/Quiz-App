class QuestionResult {
  const QuestionResult({
    required this.index,
    required this.question,
    required this.correctAnswer,
    required this.userAnswer,
    required this.fact,
  });

  final int index;
  final String question;
  final String correctAnswer;
  final String userAnswer;
  final String fact;

  bool get isCorrect => userAnswer == correctAnswer;
}
