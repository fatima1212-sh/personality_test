import 'package:flutter/material.dart';
import '../models/listquestions.dart';
import '../models/personality.dart';

class QuestionScreen extends StatelessWidget {
  final Question question;
  final void Function(Personality) onAnswer;

  const QuestionScreen({
    super.key,
    required this.question,
    required this.onAnswer,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Personality Test")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Text(question.text, style: TextStyle(fontSize: 22)),
            SizedBox(height: 20),
            ...question.answers.map((ans) {
              return Container(
                width: double.infinity,
                margin: const EdgeInsets.only(bottom: 10),
                child: ElevatedButton(
                  onPressed: () => onAnswer(ans.personality),
                  child: Text(ans.text),
                ),
              );
            }).toList(),
          ],
        ),
      ),
    );
  }
}
