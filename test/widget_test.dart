import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:quiz_app/answer_button.dart';
import 'package:quiz_app/data/questions.dart';
import 'package:quiz_app/quiz.dart';

void main() {
  setUpAll(() {
    // Tests can't reach the network, so don't try to download fonts.
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  testWidgets('answers stay hidden until the end, then score and review', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 2.5;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const Quiz());
    await tester.tap(find.text('Start Quiz'));
    await tester.pumpAndSettle();

    final total = questions.length;
    for (var i = 0; i < total; i++) {
      expect(find.text('Question ${i + 1}'), findsOneWidget);

      // Get the first question wrong and the rest right.
      final pick = i == 0 ? questions[i].answers[1] : questions[i].correctAnswer;
      await tester.tap(find.text(pick));
      await tester.pumpAndSettle();

      // No feedback during the quiz.
      expect(find.byIcon(Icons.check_circle_rounded), findsNothing);
      expect(find.byIcon(Icons.cancel_rounded), findsNothing);

      await tester.tap(find.text(i == total - 1 ? 'Finish' : 'Next'));
      await tester.pumpAndSettle();
    }

    // Score screen comes first.
    expect(find.text('YOUR SCORE'), findsOneWidget);
    expect(find.text('${total - 1}'), findsWidgets);

    await tester.tap(find.text('View results'));
    await tester.pumpAndSettle();

    expect(find.text('Your results'), findsOneWidget);
    expect(find.text('${total - 1} / $total'), findsOneWidget);
    expect(find.text('QUESTION 1'), findsOneWidget);
    expect(find.text(questions[0].fact), findsOneWidget);

    await tester.tap(find.text('Play again'));
    await tester.pumpAndSettle();
    expect(find.text('Question 1'), findsOneWidget);
  });

  testWidgets('taps on the question sliding out are ignored', (tester) async {
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 2.5;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const Quiz());
    await tester.tap(find.text('Start Quiz'));
    await tester.pumpAndSettle();

    await tester.tap(find.text(questions[0].answers[1]));
    await tester.pump();
    await tester.tap(find.text('Next'));
    await tester.pump(const Duration(milliseconds: 50));

    // Question 1 is still fading out; tap one of its answers.
    await tester.tap(find.text(questions[0].answers[2]), warnIfMissed: false);
    await tester.pumpAndSettle();

    // Go back: question 1 must still have the answer picked before.
    await tester.tap(find.text('Back'));
    await tester.pumpAndSettle();
    expect(find.text('Question 1'), findsOneWidget);
    final selected = tester
        .widgetList<AnswerButton>(find.byType(AnswerButton))
        .where((b) => b.selected)
        .single;
    expect(selected.answerText, questions[0].answers[1]);
  });

  testWidgets('Back returns to the previous question and keeps the answer', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 2.5;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const Quiz());
    await tester.tap(find.text('Start Quiz'));
    await tester.pumpAndSettle();

    await tester.tap(find.text(questions[0].answers[2]));
    await tester.pump();
    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();
    expect(find.text('Question 2'), findsOneWidget);

    await tester.tap(find.text('Back'));
    await tester.pumpAndSettle();
    expect(find.text('Question 1'), findsOneWidget);

    // The earlier pick is still selected, so Next works straight away.
    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();
    expect(find.text('Question 2'), findsOneWidget);
  });

  test('there are at least 20 questions, each with 4 unique answers', () {
    expect(questions.length, greaterThanOrEqualTo(20));
    for (final q in questions) {
      expect(q.answers.toSet().length, 4, reason: q.text);
      expect(q.fact, isNotEmpty);
    }
  });
}
