# Quiz

A Flutter quiz app with 20 facts that sound fake but are true.

- Pick an answer for each question and move with **Back** and **Next**. Nothing
  says right or wrong until you finish.
- At the end you see your score first, then **View results** shows every
  question, your answer, the correct answer and the fact behind it.

## Run it

```bash
flutter pub get
flutter run
```

## Test it

```bash
flutter test
```

## Project layout

```
lib/
  main.dart                  App entry point
  quiz.dart                  Switches between start, questions, score and results
  start_screen.dart          Start screen
  question_screen.dart       One question at a time with Back / Next
  answer_button.dart         A single answer option
  results_screen.dart        Score screen
  review_screen.dart         Full results with facts
  questions_summary/         The list of answered questions on the results screen
  data/questions.dart        The 20 questions (first answer is the correct one)
  models/                    QuizQuestion and QuestionResult
  theme/app_colors.dart      Black theme colours
  widgets/buttons.dart       Primary and secondary buttons
```
