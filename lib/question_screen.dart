import 'package:flutter/material.dart';
import 'package:quiz_app/answer_button.dart';
import 'package:quiz_app/data/questions.dart';
import 'package:quiz_app/theme/app_colors.dart';
import 'package:quiz_app/widgets/buttons.dart';

/// Shows every question in turn. Nothing reveals whether an answer was right;
/// that only happens on the score and review screens at the end.
class QuestionsScreen extends StatefulWidget {
  const QuestionsScreen({super.key, required this.onFinish});

  final void Function(List<String> answers) onFinish;

  @override
  State<QuestionsScreen> createState() => _QuestionsScreenState();
}

class _QuestionsScreenState extends State<QuestionsScreen> {
  var _index = 0;
  var _forward = true;

  // One slot per question, so going back shows what you picked before.
  final List<String?> _answers = List.filled(questions.length, null);

  // Shuffled once per question, so the order stays the same when you go back.
  final List<List<String>> _options = [
    for (final q in questions) q.shuffledAnswers,
  ];

  bool get _isLast => _index == questions.length - 1;
  String? get _selected => _answers[_index];

  void _choose(String answer, {required int questionIndex}) {
    // The previous question stays on screen (and tappable) while it slides
    // out. Ignore taps on it so they don't count for the new question.
    if (questionIndex != _index) return;
    setState(() => _answers[_index] = answer);
  }

  void _next() {
    if (_selected == null) return;
    if (_isLast) {
      widget.onFinish(List.unmodifiable([for (final a in _answers) a!]));
      return;
    }
    setState(() {
      _forward = true;
      _index++;
    });
  }

  void _back() {
    if (_index == 0) return;
    setState(() {
      _forward = false;
      _index--;
    });
  }

  @override
  Widget build(BuildContext context) {
    final question = questions[_index];
    // Captured now, so buttons built for this question remember which one
    // they belong to after the screen moves on.
    final shownIndex = _index;
    final slideFrom = Offset(_forward ? 0.08 : -0.08, 0);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(24, 20, 24, 0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Text(
                    'Question ${_index + 1}',
                    style: const TextStyle(
                      color: AppColors.textPrimary,
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Text(
                    ' / ${questions.length}',
                    style: const TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 15,
                    ),
                  ),
                  const Spacer(),
                  _CategoryChip(label: question.category),
                ],
              ),
              const SizedBox(height: 12),
              _ProgressBar(value: (_index + 1) / questions.length),
            ],
          ),
        ),
        // The question, its answers and the Back/Next buttons sit together
        // in the middle of the screen, so Next is always right under the
        // answers.
        Expanded(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(24, 24, 24, 24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  AnimatedSwitcher(
                    duration: const Duration(milliseconds: 280),
                    layoutBuilder: (current, previous) => Stack(
                      alignment: Alignment.topCenter,
                      children: [...previous, ?current],
                    ),
                    transitionBuilder: (child, animation) => FadeTransition(
                      opacity: animation,
                      child: SlideTransition(
                        position: Tween(begin: slideFrom, end: Offset.zero)
                            .animate(animation),
                        child: child,
                      ),
                    ),
                    child: Column(
                      key: ValueKey(_index),
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Text(
                          question.text,
                          style: const TextStyle(
                            color: AppColors.textPrimary,
                            fontSize: 22,
                            height: 1.35,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 22),
                        for (final (i, answer) in _options[_index].indexed)
                          AnswerButton(
                            letter: String.fromCharCode(65 + i),
                            answerText: answer,
                            selected: answer == _selected,
                            onTap: () =>
                                _choose(questionIndex: shownIndex, answer),
                          ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 14),
                  Row(
                    children: [
                      Expanded(
                        child: SecondaryButton(
                          label: 'Back',
                          icon: Icons.arrow_back_rounded,
                          onPressed: _index == 0 ? null : _back,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: PrimaryButton(
                          label: _isLast ? 'Finish' : 'Next',
                          icon: _isLast
                              ? Icons.check_rounded
                              : Icons.arrow_forward_rounded,
                          onPressed: _selected == null ? null : _next,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _ProgressBar extends StatelessWidget {
  const _ProgressBar({required this.value});

  final double value;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 6,
      decoration: BoxDecoration(
        color: AppColors.cardHigh,
        borderRadius: BorderRadius.circular(6),
      ),
      child: TweenAnimationBuilder<double>(
        tween: Tween(end: value),
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
        builder: (context, v, _) => FractionallySizedBox(
          alignment: Alignment.centerLeft,
          widthFactor: v,
          child: Container(
            decoration: BoxDecoration(
              color: AppColors.primary,
              borderRadius: BorderRadius.circular(6),
            ),
          ),
        ),
      ),
    );
  }
}

class _CategoryChip extends StatelessWidget {
  const _CategoryChip({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.border),
      ),
      child: Text(
        label.toUpperCase(),
        style: const TextStyle(
          color: AppColors.textSecondary,
          fontSize: 11,
          fontWeight: FontWeight.w700,
          letterSpacing: 1.5,
        ),
      ),
    );
  }
}
