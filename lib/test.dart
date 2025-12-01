import 'package:flutter/material.dart';
import 'data/questions.dart';
import 'models/personality.dart';
import 'screens/startscreen.dart';
import 'screens/Questionscreen.dart';
import 'screens/resultscreen.dart';

class PersonalityTestApp extends StatefulWidget {
  const PersonalityTestApp({super.key});

  @override
  State<PersonalityTestApp> createState() => _PersonalityTestAppState();
}

class _PersonalityTestAppState extends State<PersonalityTestApp> {
  int questionIndex = 0;

  final Map<Personality, int> scores = {
    Personality.feeler: 0,
    Personality.thinker: 0,
    Personality.planner: 0,
    Personality.adventurer: 0,
  };

  void startTest() {
    setState(() {
      questionIndex = 0;
      scores.updateAll((key, value) => 0);
    });
  }

  void chooseAnswer(Personality personality) {
    scores[personality] = scores[personality]! + 1;

    setState(() {
      if (questionIndex < questionsData.length - 1) {
        questionIndex++;
      } else {
        // Finished
      }
    });
  }

  Personality getResult() {
    return scores.entries
        .reduce(
          (a, b) => a.value > b.value ? a : b,
        )
        .key;
  }

  @override
  Widget build(BuildContext context) {
    Widget screen;

    if (questionIndex == -1) {
      screen = StartScreen(onStart: startTest);
    } else if (questionIndex < questionsData.length) {
      screen = QuestionScreen(
        question: questionsData[questionIndex],
        onAnswer: (p) {
          chooseAnswer(p);

          if (questionIndex == questionsData.length - 1) {
            setState(() {
              questionIndex = questionsData.length; // move to result
            });
          }
        },
      );
    } else {
      screen = ResultScreen(
        personality: getResult(),
        onRestart: () {
          setState(() {
            questionIndex = -1;
            scores.updateAll((key, value) => 0);
          });
        },
      );
    }

    return Scaffold(body: screen);
  }
}
